#!/usr/bin/env python3
"""Web server for the Tibia 8.6 browser client.

Serves the OTCR WASM client, injects 8.6 assets into the virtual FS,
and bridges WebSocket game connections to the local TFS server.

- HTTP  :8080  (client files, assets)
- WS /ws-login -> 127.0.0.1:7171 (login)
- WS /ws-game  -> 127.0.0.1:7172 (game)
"""

import base64
import hashlib
import mimetypes
import os
import socket
import struct
import threading
import urllib.parse

BASE = os.path.dirname(os.path.abspath(__file__))
WEBROOT = "/home/hatch/workspace/tibia-server/otclient-web/build-web/bin"
ASSETS = os.path.join(BASE, "assets", "860")

LOGIN_TARGET = ("127.0.0.1", 7171)
GAME_TARGET = ("127.0.0.1", 7172)

# --- WebSocket helpers (minimal, binary frames only) ---

WS_MAGIC = "258EAFA5-E914-47DA-95CA-C5AB0DC85B11"

class _PrependConn:
    """Socket wrapper that serves pending bytes first, then the real socket."""
    def __init__(self, sock, pending):
        self._sock = sock
        self._pending = pending

    def recv(self, n):
        if self._pending:
            out = self._pending[:n]
            self._pending = self._pending[n:]
            return out
        return self._sock.recv(n)

    def sendall(self, data):
        return self._sock.sendall(data)

    def close(self):
        return self._sock.close()

def ws_handshake(conn, key):
    accept = base64.b64encode(
        hashlib.sha1((key + WS_MAGIC).encode()).digest()
    ).decode()
    resp = (
        "HTTP/1.1 101 Switching Protocols\r\n"
        "Upgrade: websocket\r\n"
        "Connection: Upgrade\r\n"
        f"Sec-WebSocket-Accept: {accept}\r\n"
        "Sec-WebSocket-Protocol: binary\r\n"
        "\r\n"
    )
    conn.sendall(resp.encode())

def ws_recv(conn):
    """Read one WS frame, return (opcode, payload). Returns (None, None) on close."""
    hdr = b""
    while len(hdr) < 2:
        chunk = conn.recv(2 - len(hdr))
        if not chunk:
            return None, None
        hdr += chunk
    b1, b2 = hdr[0], hdr[1]
    opcode = b1 & 0x0F
    masked = (b2 & 0x80) != 0
    length = b2 & 0x7F
    if length == 126:
        length = struct.unpack(">H", _recvall(conn, 2))[0]
    elif length == 127:
        length = struct.unpack(">Q", _recvall(conn, 8))[0]
    mask = _recvall(conn, 4) if masked else None
    payload = _recvall(conn, length) if length else b""
    if masked and payload:
        payload = bytes(b ^ mask[i % 4] for i, b in enumerate(payload))
    return opcode, payload

def _recvall(conn, n):
    buf = b""
    while len(buf) < n:
        chunk = conn.recv(n - len(buf))
        if not chunk:
            raise ConnectionError("closed")
        buf += chunk
    return buf

def ws_send(conn, payload):
    """Send a binary frame (unmasked, server side)."""
    hdr = bytes([0x82])
    n = len(payload)
    if n < 126:
        hdr += bytes([n])
    elif n < 65536:
        hdr += bytes([126]) + struct.pack(">H", n)
    else:
        hdr += bytes([127]) + struct.pack(">Q", n)
    conn.sendall(hdr + payload)

def bridge_ws_to_tcp(ws_conn, target):
    """Bidirectional bridge between a WebSocket and a TCP socket."""
    tcp = socket.create_connection(target, timeout=10)
    tcp.setblocking(True)
    stop = threading.Event()

    def ws_to_tcp():
        try:
            while not stop.is_set():
                opcode, payload = ws_recv(ws_conn)
                if opcode is None or opcode == 0x8:  # close
                    break
                if opcode == 0x9:  # ping -> pong
                    ws_conn.sendall(bytes([0x8A, 0x00]))
                    continue
                if opcode == 0x2 and payload:  # binary
                    tcp.sendall(payload)
        except Exception:
            pass
        finally:
            stop.set()

    def tcp_to_ws():
        try:
            while not stop.is_set():
                data = tcp.recv(65536)
                if not data:
                    break
                ws_send(ws_conn, data)
        except Exception:
            pass
        finally:
            stop.set()

    t1 = threading.Thread(target=ws_to_tcp, daemon=True)
    t2 = threading.Thread(target=tcp_to_ws, daemon=True)
    t1.start()
    t2.start()
    t1.join()
    t2.join()
    try:
        tcp.close()
    except Exception:
        pass
    try:
        ws_conn.close()
    except Exception:
        pass

# --- Injected client bootstrap ---

INJECT_JS = """
<script>
// Patch WebSocket: route game ports to our bridge paths.
(function() {
  // Show connection help until the game starts.
  var help = document.createElement('div');
  help.id = 'tibia-help';
  help.style.cssText = 'position:fixed;top:10px;right:10px;z-index:9999;background:rgba(0,0,0,0.85);color:#fff;padding:12px 16px;border-radius:8px;font-family:sans-serif;font-size:14px;max-width:300px;';
  help.innerHTML = '<b>How to connect:</b><br>1. Add server: host <code>tibia</code> port <code>7171</code><br>2. Account: <code>1</code> / Password: <code>1</code><br>3. Pick <b>Patch</b> and play!';
  document.body.appendChild(help);
  // Hide help when the game canvas gets focus (user is in).
  document.getElementById('canvas').addEventListener('click', function() {
    var h = document.getElementById('tibia-help');
    if (h) h.style.display = 'none';
  });
})();
</script>
<script>
// Patch WebSocket: route game ports to our bridge paths.
(function() {
  var OrigWS = window.WebSocket;
  window.WebSocket = function(url, protocols) {
    try {
      if (typeof url === 'string') {
        if (url.indexOf(':7171/') !== -1 || url.indexOf(':7171') !== -1) {
          url = (location.protocol === 'https:' ? 'wss://' : 'ws://') + location.host + '/ws-login';
        } else if (url.indexOf(':7172/') !== -1 || url.indexOf(':7172') !== -1) {
          url = (location.protocol === 'https:' ? 'wss://' : 'ws://') + location.host + '/ws-game';
        }
      }
    } catch (e) {}
    return protocols ? new OrigWS(url, protocols) : new OrigWS(url);
  };
  window.WebSocket.prototype = OrigWS.prototype;
  window.WebSocket.CONNECTING = OrigWS.CONNECTING;
  window.WebSocket.OPEN = OrigWS.OPEN;
  window.WebSocket.CLOSING = OrigWS.CLOSING;
  window.WebSocket.CLOSED = OrigWS.CLOSED;
})();

// Preload 8.6 assets into the Emscripten FS before the client boots.
(function() {
  var origPreRun = (typeof Module !== 'undefined' && Module.preRun) || [];
  if (!Array.isArray(origPreRun)) origPreRun = [origPreRun];
  function loadAssets() {
    try { FS.mkdir('/data/things/860'); } catch (e) {}
    addRunDependency('tibia860');
    // NOTE: Tibia.spr (414MB) disabled — causes browser OOM. Client boots without it.
    var files = ['Tibia.dat', 'Tibia.otfi'];
    var loaded = 0;
    files.forEach(function(name) {
      fetch('assets/860/' + name).then(function(r) {
        if (!r.ok) throw new Error(name + ' HTTP ' + r.status);
        return r.arrayBuffer();
      }).then(function(buf) {
        FS.writeFile('/data/things/860/' + name, new Uint8Array(buf));
        if (++loaded === files.length) removeRunDependency('tibia860');
      }).catch(function(e) {
        console.error('asset load failed:', name, e);
        if (++loaded === files.length) removeRunDependency('tibia860');
      });
    });
  }
  // ASSET LOADER: Load 8.6 dat/otfi (spr disabled for OOM).
  origPreRun.push(loadAssets);
  if (typeof Module === 'undefined') window.Module = {};
  Module.preRun = origPreRun;
})();
</script>
"""

def build_index():
    with open(os.path.join(WEBROOT, "otclient.html"), "r") as f:
        html = f.read()
    # Inject before the otclient.js script tag (handle both 4.1 and otclient-web formats).
    markers = [
        '<script async type="text/javascript" src="otclient.js"></script>',
        '<script async src=otclient.js>',
    ]
    for marker in markers:
        if marker in html:
            html = html.replace(marker, INJECT_JS + marker)
            break
    else:
        html = html.replace("</head>", INJECT_JS + "</head>")
    return html.encode()

INDEX_HTML = None  # built lazily

# --- HTTP server ---

class Handler:
    def __init__(self, conn, addr):
        self.conn = conn
        self.addr = addr

    def _read_http_request(self):
        """Read HTTP request line + headers using raw socket (no buffering,
        so no bytes are lost before a WebSocket handoff)."""
        buf = b""
        while b"\r\n\r\n" not in buf:
            chunk = self.conn.recv(4096)
            if not chunk:
                return None, {}
            buf += chunk
            if len(buf) > 65536:
                return None, {}
        head, self._pending = buf.split(b"\r\n\r\n", 1)
        lines = head.decode("iso-8859-1").split("\r\n")
        request_line = lines[0].strip()
        headers = {}
        for line in lines[1:]:
            if ":" in line:
                k, v = line.split(":", 1)
                headers[k.strip().lower()] = v.strip()
        return request_line, headers

    def handle(self):
        try:
            request_line, headers = self._read_http_request()
            if not request_line:
                return
            method, path, _ = request_line.split(" ", 2)
            path = urllib.parse.unquote(path.split("?", 1)[0])

            # WebSocket upgrade?
            if headers.get("upgrade", "").lower() == "websocket":
                key = headers.get("sec-websocket-key", "")
                if path == "/ws-login":
                    ws_handshake(self.conn, key)
                    # If the buffered read captured WS frame bytes, prepend them.
                    conn = self.conn
                    if getattr(self, "_pending", b""):
                        conn = _PrependConn(self.conn, self._pending)
                    bridge_ws_to_tcp(conn, LOGIN_TARGET)
                elif path == "/ws-game":
                    ws_handshake(self.conn, key)
                    conn = self.conn
                    if getattr(self, "_pending", b""):
                        conn = _PrependConn(self.conn, self._pending)
                    bridge_ws_to_tcp(conn, GAME_TARGET)
                else:
                    self.send(404, b"not found", "text/plain")
                return

            # Static routes (wrap raw socket in file objects for convenience)
            self.rfile = self.conn.makefile("rb")
            self.wfile = self.conn.makefile("wb")

            # Static routes
            if path == "/" or path == "/index.html":
                global INDEX_HTML
                if INDEX_HTML is None:
                    INDEX_HTML = build_index()
                self.send(200, INDEX_HTML, "text/html")
            elif path == "/otclient.js":
                self.send_file(os.path.join(WEBROOT, "otclient.js"), "application/javascript")
            elif path == "/otclient.wasm":
                self.send_file(os.path.join(WEBROOT, "otclient.wasm"), "application/wasm")
            elif path == "/otclient.data":
                self.send_file(os.path.join(WEBROOT, "otclient.data"), "application/octet-stream")
            elif path.startswith("/assets/860/"):
                name = os.path.basename(path)
                if name in ("Tibia.dat", "Tibia.spr", "Tibia.otfi"):
                    self.send_file(os.path.join(ASSETS, name), "application/octet-stream")
                else:
                    self.send(404, b"not found", "text/plain")
            else:
                self.send(404, b"not found", "text/plain")
        except Exception as e:
            print("handler error:", e)
        finally:
            try:
                self.conn.close()
            except Exception:
                pass

    def send(self, code, body, ctype):
        hdrs = [
            f"HTTP/1.1 {code} OK",
            f"Content-Type: {ctype}",
            f"Content-Length: {len(body)}",
            "Cross-Origin-Opener-Policy: same-origin",
            "Cross-Origin-Embedder-Policy: require-corp",
            "Cache-Control: no-store",
            "Connection: close",
            "",
            "",
        ]
        self.wfile.write("\r\n".join(hdrs).encode() + body)
        self.wfile.flush()

    def send_file(self, fspath, ctype):
        # Serve pre-compressed .gz if the client accepts gzip.
        gz_path = fspath + ".gz"
        use_gzip = os.path.exists(gz_path)
        send_path = gz_path if use_gzip else fspath
        size = os.path.getsize(send_path)
        hdrs = [
            "HTTP/1.1 200 OK",
            f"Content-Type: {ctype}",
            f"Content-Length: {size}",
            "Cross-Origin-Opener-Policy: same-origin",
            "Cross-Origin-Embedder-Policy: require-corp",
            "Cache-Control: no-store",
            "Connection: close",
        ]
        if use_gzip:
            hdrs.append("Content-Encoding: gzip")
        hdrs.extend(["", ""])
        self.wfile.write("\r\n".join(hdrs).encode())
        self.wfile.flush()
        with open(send_path, "rb") as f:
            while True:
                chunk = f.read(1048576)
                if not chunk:
                    break
                self.wfile.write(chunk)
        self.wfile.flush()

def main():
    srv = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind(("127.0.0.1", 8080))
    srv.listen(64)
    print("webclient server on 127.0.0.1:8080", flush=True)
    while True:
        conn, addr = srv.accept()
        t = threading.Thread(target=Handler(conn, addr).handle, daemon=True)
        t.start()

if __name__ == "__main__":
    main()
