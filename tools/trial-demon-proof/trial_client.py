#!/usr/bin/env python3
"""test-client.py -- Programmatic Tibia 8.6 game-protocol client for the NPC dynamic test harness.

Drives a REAL Mateuzkl 1.8 (forgottenserver-downgrade-1.8-8.60) server over the
real protocol: login server -> char list -> game login -> say/walk/shop, with
NPC position tracking and speech capture.

Usage (API sketch):
    from test_client import GameClient
    c = GameClient("127.0.0.1", login_port=7181, game_port=7182)
    c.login("1", "1", "Testchar")          # raises TestClientError on failure
    c.say("/testnpc Billy")               # test talkaction (provided by harness)
    resp = c.say_and_wait("hi", from_name="Billy", timeout=2.0)  # str | None
    shop = c.open_shop()                  # {"buy": [...], "sell": [...]} | None
    c.shop_buy(item_id, amount=1)
    c.shop_close()
    c.say("bye")

CLI:
    python3 test-client.py --host 127.0.0.1 --login-port 7181 --game-port 7182 \
        --account 1 --password 1 --char Testchar [--pcap out.jsonl] [--key-pem key.pem]
    Runs a small smoke self-test (login + say + say_and_wait).

Opcode reference (all verified against this fork's src/protocolgame.cpp;
line numbers cited per opcode constant below):
    C->S 0x0A  game login (protocol ID byte; OS/version/RSA block)
    C->S 0x1E  ping reply (playerReceivePing)
    C->S 0x65/0x66/0x67/0x68  walk N/E/S/W (single tile step)
    C->S 0x96  say (TALKTYPE_SAY=1, text)
    C->S 0x7A  shop buy   (itemId u16, count/subType u8, amount u8, ignoreCap, inBackpacks)
    C->S 0x7B  shop sell  (itemId u16, count/subType u8, amount u8, ignoreEquipped)
    C->S 0x7C  shop close
    S->C 0x1F  login challenge (timestamp u32 + random u8; echoed back in 0x0A)
    S->C 0x0A  game login OK (player id)
    S->C 0x14  game disconnect message (error string)
    S->C 0x1E  ping (no payload)
    S->C 0x64  full map description (player pos + tiles)
    S->C 0x65/0x66/0x67/0x68  map strip after player move (18x1 / 1x14)
    S->C 0x69  tile update (pos + tile description)
    S->C 0x6A  add thing to tile (pos, stackpos, item-or-creature)
    S->C 0x6B  update tile thing (pos, stackpos, item-or-creature)
    S->C 0x6C  remove thing from tile (pos, stackpos)
    S->C 0x6D  move thing (oldPos, stackpos, newPos)
    S->C 0x78/0x79  inventory set/clear (slot + item)
    S->C 0x7A  shop window (buy list)
    S->C 0x7B  sale item list (sell list)
    S->C 0x7C  shop closed
    S->C 0x82  world light
    S->C 0x83  magic effect (pos + type u16)
    S->C 0x86  creature square
    S->C 0x8C  creature health
    S->C 0x8D  creature light
    S->C 0x8E  creature outfit
    S->C 0xA0  player stats
    S->C 0xA1  player skills
    S->C 0xA2  player icons
    S->C 0xAA  creature speech (name-filtered for assertions)
    S->C 0xB4  text message (server notices)
    S->C 0xB5  cancel walk (direction)
    S->C 0xD2  VIP entry

Stdlib only: socket, struct, subprocess (openssl RSA modulus), secrets, zlib,
time, json, os, sys, argparse.
"""

import argparse
import json
import os
import secrets
import socket
import struct
import subprocess
import sys
import time
import zlib
from collections import deque

# ---------------------------------------------------------------------------
# Configuration
# ---------------------------------------------------------------------------

DEFAULT_KEY_PEM = os.environ.get(
    "TFS_KEY_PEM",
    "/home/hatch/workspace/projects/tibia-server/mateuzkl-86/key.pem",
)
DEFAULT_ITEMS_OTB = os.environ.get(
    "TFS_ITEMS_OTB",
    "/home/hatch/workspace/projects/tibia-server/mateuzkl-86/data/items/items.otb",
)

CLIENT_OS = 1          # CLIENTOS_LINUX per enums.h:196
CLIENT_VERSION = 860   # CLIENT_VERSION_MIN == CLIENT_VERSION_MAX == 860 per definitions.h:12-13

# --- C->S opcodes (protocolgame.cpp recv switch) ---
C2S_GAME_LOGIN = 0x0A  # protocolgame.cpp:1106 (onRecvFirstMessage; protocol-ID byte skipped at connection.cpp:306)
C2S_WALK_NORTH = 0x65  # protocolgame.cpp:1540 (DIRECTION_NORTH)
C2S_WALK_EAST = 0x66   # protocolgame.cpp:1543 (DIRECTION_EAST)
C2S_WALK_SOUTH = 0x67  # protocolgame.cpp:1546 (DIRECTION_SOUTH)
C2S_WALK_WEST = 0x68   # protocolgame.cpp:1549 (DIRECTION_WEST)
C2S_SHOP_BUY = 0x7A    # protocolgame.cpp:1592 (parsePlayerPurchase)
C2S_SHOP_SELL = 0x7B   # protocolgame.cpp:1595 (parsePlayerSale)
C2S_SHOP_CLOSE = 0x7C  # protocolgame.cpp:1598 (playerCloseShop)
C2S_SAY = 0x96          # protocolgame.cpp:1675 (parseSay; player switch)
C2S_PING = 0x1E         # protocolgame.cpp:1513 (playerReceivePing)
C2S_LOGIN_SERVER = 0x01  # protocollogin.cpp:664 (onRecvFirstMessage protocol-ID byte)

# --- S->C opcodes (protocolgame.cpp send functions) ---
S2C_CHALLENGE = 0x1F       # protocolgame.cpp:1329 (onConnect: timestamp + random)
S2C_GAME_LOGIN_OK = 0x0A   # protocolgame.cpp:4971 (login(): player id, beat, canReportBugs)
S2C_DISCONNECT = 0x14      # protocolgame.cpp:1348 (disconnectClient: error string)
S2C_PING = 0x1E            # protocolgame.cpp:4187 (sendPing: no payload)
S2C_FULL_MAP = 0x64        # protocolgame.cpp:4768 (sendMapDescription)
S2C_MAP_STRIP_N = 0x65     # protocolgame.cpp:5068 (sendMoveCreature: 18x1 strip)
S2C_MAP_STRIP_E = 0x66     # protocolgame.cpp:5077 (sendMoveCreature: 1x14 strip)
S2C_MAP_STRIP_S = 0x67     # protocolgame.cpp:5072 (sendMoveCreature: 18x1 strip)
S2C_MAP_STRIP_W = 0x68     # protocolgame.cpp:5080 (sendMoveCreature: 1x14 strip)
S2C_TILE_UPDATE = 0x69     # protocolgame.cpp:4913 (sendUpdateTile)
S2C_TILE_ADD = 0x6A        # protocolgame.cpp:4849 (sendAddTileItem) / :3078 (sendAddCreature)
S2C_TILE_CHANGE = 0x6B     # protocolgame.cpp:4867/4896 (sendUpdateTileItem/Creature)
S2C_TILE_REMOVE = 0x6C     # protocolgame.cpp:4881 (RemoveTileThing)
S2C_CREATURE_MOVE = 0x6D   # protocolgame.cpp:5054 (sendMoveCreature: oldPos, stackpos, newPos)
S2C_INV_SET = 0x78         # protocolgame.cpp:5168 (sendInventoryItem)
S2C_INV_CLEAR = 0x79       # protocolgame.cpp:5172 (sendInventoryItem, empty slot)
S2C_SHOP_WINDOW = 0x7A     # protocolgame.cpp:3814 (sendShop)
S2C_SALE_LIST = 0x7B       # protocolgame.cpp:3884 (sendSaleItemList)
S2C_SHOP_CLOSE = 0x7C      # protocolgame.cpp:3877 (sendCloseShop)
S2C_WORLD_LIGHT = 0x82     # protocolgame.cpp:3769 (AddWorldLight)
S2C_MAGIC_EFFECT = 0x83     # protocolgame.cpp:4309 (sendMagicEffect: pos + u16 type)
S2C_CREATURE_SQUARE = 0x86  # protocolgame.cpp:3331 (sendCreatureSquare: id u32, color u8)
S2C_CREATURE_HEALTH = 0x8C  # protocolgame.cpp:4318 (sendCreatureHealth)
S2C_CREATURE_LIGHT = 0x8D   # protocolgame.cpp:3391 (AddCreatureLight)
S2C_CREATURE_OUTFIT = 0x8E  # protocolgame.cpp:3055 (sendCreatureOutfit)
S2C_PLAYER_STATS = 0xA0    # protocolgame.cpp:6263 (sendStats)
S2C_PLAYER_SKILLS = 0xA1   # protocolgame.cpp:6337 (sendSkills)
S2C_PLAYER_ICONS = 0xA2    # protocolgame.cpp:3553 (sendIcons: u16, non-Astra)
S2C_CREATURE_SAY = 0xAA    # protocolgame.cpp:4051 (sendCreatureSay: stmtId, name, level, type, pos, text)
S2C_TEXT_MESSAGE = 0xB4    # protocolgame.cpp:3451 (sendTextMessage)
S2C_CANCEL_WALK = 0xB5     # protocolgame.cpp:4160 (sendCancelWalk: direction)
S2C_VIP = 0xD2
S2C_CONTAINER = 0x6E
C2S_ATTACK = 0xA1
C2S_USE = 0x82
C2S_LOOK = 0x8C             # protocolgame.cpp:5935 (sendVIP: guid u32, name, status u8)

# --- Login-server S->C (protocollogin.cpp) ---
L2C_ERROR = 0x0A       # protocollogin.cpp:393 (disconnectClient: error string)
L2C_MOTD = 0x14        # protocollogin.cpp:422
L2C_CHAR_LIST = 0x64   # protocollogin.cpp:524 (standard 8.60 list)

# --- Talk types (const.h:309+) ---
TALKTYPE_SAY = 1
TALKTYPE_MONSTER_SAY = 19
TALKTYPE_MONSTER_YELL = 20

# Map viewport (map.h:191-192)
VIEW_X = 8
VIEW_Y = 6

# Creature id space: NPCs live below the player id range (OTC Proto::PlayerStartId).
# Only used as a hint; name matching is authoritative.
PLAYER_ID_START = 0x10000000


class TestClientError(Exception):
    """Any failure of the test client (connection, login, protocol, timeout)."""


class LoginError(TestClientError):
    """The server rejected the login (bad credentials, character, challenge)."""


class _UnknownOpcode(Exception):
    """Internal: stop parsing the rest of this message (can't resync)."""


# ---------------------------------------------------------------------------
# Crypto (Adler-32 framing, raw RSA, XTEA) -- adapted from
# ops/verification/login_probe.py, extended with xtea_encrypt.
# ---------------------------------------------------------------------------

def read_rsa_modulus(key_pem=DEFAULT_KEY_PEM):
    """Read the RSA public modulus from the server's key.pem via openssl."""
    try:
        out = subprocess.run(
            ["openssl", "rsa", "-in", key_pem, "-modulus", "-noout"],
            capture_output=True, text=True, timeout=15,
        )
    except FileNotFoundError:
        raise TestClientError("openssl binary not found; cannot read RSA modulus")
    if out.returncode != 0 or "Modulus=" not in out.stdout:
        raise TestClientError(f"cannot read RSA modulus from {key_pem}: {out.stderr.strip()}")
    return int(out.stdout.strip().split("=", 1)[1], 16)


def rsa_encrypt_raw(plain: bytes, n: int, e: int = 65537) -> bytes:
    """Raw RSA (no padding), big-endian -- matches Protocol::RSA_decrypt."""
    if len(plain) != 128:
        raise TestClientError(f"RSA plaintext must be 128 bytes, got {len(plain)}")
    return pow(int.from_bytes(plain, "big"), e, n).to_bytes(128, "big")


def _xtea_block(data8: bytes, key, decrypt: bool) -> bytes:
    v0 = int.from_bytes(data8[0:4], "little")
    v1 = int.from_bytes(data8[4:8], "little")
    delta = 0x9E3779B9
    if decrypt:
        s = (delta * 32) & 0xFFFFFFFF
        for _ in range(32):
            v1 = (v1 - (((v0 << 4 ^ v0 >> 5) + v0) ^ (s + key[(s >> 11) & 3]))) & 0xFFFFFFFF
            s = (s - delta) & 0xFFFFFFFF
            v0 = (v0 - (((v1 << 4 ^ v1 >> 5) + v1) ^ (s + key[s & 3]))) & 0xFFFFFFFF
    else:
        s = 0
        for _ in range(32):
            v0 = (v0 + (((v1 << 4 ^ v1 >> 5) + v1) ^ (s + key[s & 3]))) & 0xFFFFFFFF
            s = (s + delta) & 0xFFFFFFFF
            v1 = (v1 + (((v0 << 4 ^ v0 >> 5) + v0) ^ (s + key[(s >> 11) & 3]))) & 0xFFFFFFFF
    return v0.to_bytes(4, "little") + v1.to_bytes(4, "little")


def xtea_decrypt(data: bytes, key) -> bytes:
    out = bytearray()
    for i in range(0, len(data), 8):
        out += _xtea_block(data[i:i + 8], key, True)
    return bytes(out)


def xtea_encrypt(data: bytes, key) -> bytes:
    if len(data) % 8:
        raise TestClientError("xtea_encrypt input must be a multiple of 8 bytes")
    out = bytearray()
    for i in range(0, len(data), 8):
        out += _xtea_block(data[i:i + 8], key, False)
    return bytes(out)


def _tstr(s: str) -> bytes:
    b = s.encode("utf-8", errors="replace")
    return struct.pack("<H", len(b)) + b


# ---------------------------------------------------------------------------
# Packet reader
# ---------------------------------------------------------------------------

class Reader:
    __slots__ = ("buf", "pos")

    def __init__(self, buf: bytes, pos: int = 0):
        self.buf = buf
        self.pos = pos

    def remaining(self) -> int:
        return len(self.buf) - self.pos

    def _need(self, n: int):
        if self.pos + n > len(self.buf):
            raise TestClientError(
                f"packet truncated: need {n} bytes at offset {self.pos}, "
                f"{len(self.buf) - self.pos} remain")

    def u8(self) -> int:
        self._need(1)
        v = self.buf[self.pos]
        self.pos += 1
        return v

    def u16(self) -> int:
        self._need(2)
        v = struct.unpack_from("<H", self.buf, self.pos)[0]
        self.pos += 2
        return v

    def u32(self) -> int:
        self._need(4)
        v = struct.unpack_from("<I", self.buf, self.pos)[0]
        self.pos += 4
        return v

    def peek_u16(self) -> int:
        self._need(2)
        return struct.unpack_from("<H", self.buf, self.pos)[0]

    def skip(self, n: int):
        self._need(n)
        self.pos += n

    def string(self) -> str:
        n = self.u16()
        self._need(n)
        b = self.buf[self.pos:self.pos + n]
        self.pos += n
        return b.decode("utf-8", errors="replace")

    def position(self):
        return (self.u16(), self.u16(), self.u8())


# ---------------------------------------------------------------------------
# Item wire flags from items.otb
# ---------------------------------------------------------------------------
# An item on a tile is: u16 itemId [+ 1 byte count/subtype iff the item is
# stackable, a splash, or a fluid container] -- NetworkMessage::addItem
# (networkmessage.cpp:164). The extra flags (tier/astra/container-type) are
# all gated on isOTC/isAstraClient/isFonticakClient/useItemTierByte, none of
# which a plain 860 client negotiates (protocolgame.cpp:562-660), so they
# never appear on our wire.

_OTB_START = 0xFE
_OTB_END = 0xFF
_OTB_ESCAPE = 0xFD
_ITEM_ATTR_CLIENTID = 0x11   # itemloader.h:66
_FLAG_STACKABLE = 1 << 7     # itemloader.h:112
_GROUP_SPLASH = 11           # itemloader.h:23 (ITEM_GROUP_SPLASH)
_GROUP_FLUID = 12            # itemloader.h:24 (ITEM_GROUP_FLUID)


def load_item_extra_byte_ids(otb_path=DEFAULT_ITEMS_OTB):
    """Parse items.otb -> set of client item ids that carry a count/subtype byte on the wire."""
    try:
        with open(otb_path, "rb") as f:
            data = f.read()
    except OSError as ex:
        raise TestClientError(f"cannot open items.otb at {otb_path}: {ex}")

    # Escape-aware node scan. Layout (fileloader.cpp): 4-byte identifier,
    # then nodes: START type <props, escapes allowed> [children] END.
    n = len(data)
    pos = 4
    if pos >= n or data[pos] != _OTB_START:
        raise TestClientError(f"{otb_path}: bad OTB header")

    def read_byte():
        nonlocal pos
        if pos >= n:
            raise TestClientError(f"{otb_path}: truncated OTB")
        b = data[pos]
        pos += 1
        if b == _OTB_ESCAPE:
            if pos >= n:
                raise TestClientError(f"{otb_path}: truncated escape")
            b = data[pos]
            pos += 1
        return b

    # root node
    assert read_byte() == _OTB_START
    _root_type = read_byte()
    # root props: consume until unescaped START (child) or END
    while True:
        if pos >= n:
            raise TestClientError(f"{otb_path}: truncated root props")
        b = data[pos]
        if b == _OTB_ESCAPE:
            pos += 2
            continue
        if b in (_OTB_START, _OTB_END):
            break
        pos += 1

    ids = set()

    def parse_child():
        # called with data[pos] == START
        assert data[pos] == _OTB_START
        pos_local = pos + 1
        group = data[pos_local]
        pos_local += 1
        # collect props bytes (escape-aware) until unescaped START/END
        props = bytearray()
        p = pos_local
        while True:
            if p >= n:
                raise TestClientError(f"{otb_path}: truncated item props")
            b = data[p]
            if b == _OTB_ESCAPE:
                props.append(data[p + 1])
                p += 2
                continue
            if b in (_OTB_START, _OTB_END):
                break
            props.append(b)
            p += 1
        # flags u32 LE, then attr records: attr u8, datalen u16, data
        extra = False
        client_id = None
        if len(props) >= 4:
            flags = struct.unpack_from("<I", props, 0)[0]
            if flags & _FLAG_STACKABLE:
                extra = True
            if group in (_GROUP_SPLASH, _GROUP_FLUID):
                extra = True
            q = 4
            while q + 3 <= len(props):
                attr = props[q]
                datalen = struct.unpack_from("<H", props, q + 1)[0]
                q += 3
                if attr == _ITEM_ATTR_CLIENTID and datalen == 2 and q + 2 <= len(props):
                    client_id = struct.unpack_from("<H", props, q)[0]
                q += datalen
        if client_id is not None and extra:
            ids.add(client_id)
        return p  # position of the unescaped START/END terminating props

    # iterate root children; children have no sub-children in items.otb
    while True:
        # skip to next unescaped START or END at depth 1
        while pos < n and data[pos] not in (_OTB_START, _OTB_END):
            if data[pos] == _OTB_ESCAPE:
                pos += 1
            pos += 1
        if pos >= n:
            break
        if data[pos] == _OTB_END:
            break
        pos = parse_child()  # at START/END terminating props
        if data[pos] == _OTB_START:
            # nested child: skip it entirely (not expected in items.otb)
            depth = 0
            while pos < n:
                b = data[pos]
                if b == _OTB_ESCAPE:
                    pos += 2
                    continue
                if b == _OTB_START:
                    depth += 1
                elif b == _OTB_END:
                    depth -= 1
                    if depth == 0:
                        pos += 1
                        break
                pos += 1
        else:  # _OTB_END: leaf item node ends
            pos += 1
    return ids


# ---------------------------------------------------------------------------
# Game client
# ---------------------------------------------------------------------------

class GameClient:
    def __init__(self, host="127.0.0.1", login_port=7181, game_port=7182,
                 key_pem=None, items_otb=None, pcap=None, timeout=10.0):
        self.host = host
        self.login_port = login_port
        self.game_port = game_port
        self.key_pem = key_pem or DEFAULT_KEY_PEM
        self.timeout = timeout
        self.pcap_path = pcap
        self._pcap_fh = None

        self._n = None          # RSA modulus (lazy)
        self._sock = None       # game socket
        self._xtea = None       # game session XTEA key

        self.player_id = None
        self.player_name = None
        self.player_pos = None          # (x, y, z)
        self._last_player_move = None   # (oldPos, newPos) of last 0x6D player move
        self.npc_pos = {}               # name -> (x, y, z)
        self.creatures = {}             # creatureId -> {"name":..., "pos":...}
        self.speech = deque(maxlen=500) # (name, type, text)
        self.texts = deque(maxlen=200)  # (msgClass, text) from 0xB4
        self.containers = {}
        self.health = None
        self.max_health = None
        self.mana = None
        self.health_log = []
        self.creature_hp = {}
        self.icons = None
        self.shop = None                # {"buy": [...], "sell": [...]} after open_shop
        self._shop_seen = set()         # which shop packets arrived ("buy"/"sell")
        self.logged_in = False

        self._item_extra = None
        self._items_otb = items_otb or DEFAULT_ITEMS_OTB

    # -- pcap -----------------------------------------------------------
    def _pcap(self, direction, opcode, data: bytes):
        if self.pcap_path and self._pcap_fh is None:
            self._pcap_fh = open(self.pcap_path, "a")
        if self._pcap_fh:
            self._pcap_fh.write(json.dumps({
                "t": round(time.time(), 3), "dir": direction,
                "opcode": f"0x{opcode:02x}", "hex": data.hex(),
            }) + "\n")

    # -- item flags ------------------------------------------------------
    def _item_has_extra(self, item_id: int) -> bool:
        if self._item_extra is None:
            try:
                self._item_extra = load_item_extra_byte_ids(self._items_otb)
            except TestClientError as ex:
                # Best effort: without the table we cannot skip tile items
                # reliably; map parsing degrades to creature packets only.
                print(f"[test-client] WARNING: {ex}; tile parsing disabled", file=sys.stderr)
                self._item_extra = set()
        return item_id in self._item_extra

    # -- low-level socket --------------------------------------------------
    @staticmethod
    def _recvn(sock, n, timeout):
        sock.settimeout(timeout)
        buf = b""
        while len(buf) < n:
            chunk = sock.recv(n - len(buf))
            if not chunk:
                raise TestClientError("connection closed by server")
            buf += chunk
        return buf

    def _send_first(self, body: bytes):
        """Unencrypted first-packet framing: [len u16][adler u32][body]."""
        wire = struct.pack("<H", 4 + len(body)) + struct.pack("<I", zlib.adler32(body) & 0xFFFFFFFF) + body
        self._pcap("c2s", body[0], body)
        self._sock.sendall(wire)

    def _send_enc(self, body: bytes):
        """XTEA session framing: [len][adler][xtea([innerLen u16][body] + pad)]."""
        inner = struct.pack("<H", len(body)) + body
        inner += b"\x00" * ((8 - len(inner) % 8) % 8)
        enc = xtea_encrypt(inner, self._xtea)
        wire = struct.pack("<H", 4 + len(enc)) + struct.pack("<I", zlib.adler32(enc) & 0xFFFFFFFF) + enc
        self._pcap("c2s", body[0], body)
        self._sock.sendall(wire)

    def _recv_frame(self, sock, timeout):
        """Read one wire frame; returns payload bytes (after checksum field)."""
        rlen = struct.unpack("<H", self._recvn(sock, 2, timeout))[0]
        if rlen < 4 or rlen > 65535:
            raise TestClientError(f"bad frame length {rlen}")
        raw = self._recvn(sock, rlen, timeout)
        recv_chk = struct.unpack("<I", raw[:4])[0]
        payload = raw[4:]
        if (zlib.adler32(payload) & 0xFFFFFFFF) != recv_chk:
            raise TestClientError("frame checksum mismatch")
        return payload

    def _recv_game_message(self, timeout):
        """Read one S->C message, XTEA-decrypt, return raw packet bytes."""
        payload = self._recv_frame(self._sock, timeout)
        if len(payload) % 8 != 0:
            raise TestClientError(f"encrypted payload length {len(payload)} not a multiple of 8")
        dec = xtea_decrypt(payload, self._xtea)
        inner_len = struct.unpack("<H", dec[:2])[0]
        return dec[2:2 + inner_len]

    # -- login -------------------------------------------------------------
    def _rsa_n(self):
        if self._n is None:
            self._n = read_rsa_modulus(self.key_pem)
        return self._n

    def login(self, account, password, char_name):
        """Full login: login server -> char list -> game server -> game login."""
        self.player_name = char_name
        game_host, game_port = self._login_server(account, password, char_name)
        self._game_login(account, password, char_name, game_host, game_port)

    def _login_server(self, account, password, char_name):
        try:
            sock = socket.create_connection((self.host, self.login_port), timeout=self.timeout)
        except OSError as ex:
            raise TestClientError(
                f"login server unreachable at {self.host}:{self.login_port}: {ex.strerror or ex}")
        self._sock = sock
        try:
            xtea_key = [secrets.randbits(32) for _ in range(4)]
            plain = b"\x00" + b"".join(struct.pack("<I", k) for k in xtea_key)
            plain += _tstr(account) + _tstr(password)
            plain = plain.ljust(128, b"\x00")
            enc = rsa_encrypt_raw(plain, self._rsa_n())
            body = (bytes([C2S_LOGIN_SERVER]) + struct.pack("<HH", CLIENT_OS, CLIENT_VERSION)
                    + bytes(12) + enc)
            self._send_first(body)

            payload = self._recv_frame(sock, self.timeout)
            dec = xtea_decrypt(payload, xtea_key)
            inner_len = struct.unpack("<H", dec[:2])[0]
            r = Reader(dec[2:2 + inner_len])

            chars = []
            while r.remaining() > 0:
                op = r.u8()
                if op == L2C_ERROR:          # protocollogin.cpp:393
                    raise LoginError(f"login rejected: {r.string()}")
                elif op == L2C_MOTD:         # protocollogin.cpp:422
                    r.string()
                elif op == L2C_CHAR_LIST:    # protocollogin.cpp:524 (standard 8.60 list)
                    count = r.u8()
                    for _ in range(count):
                        name = r.string()
                        world = r.string()
                        ip = r.u32()
                        port = r.u16()
                        chars.append((name, world, ip, port))
                    # premium days u16 follows (protocollogin.cpp:536)
                    if r.remaining() >= 2:
                        r.skip(2)
                else:
                    raise TestClientError(f"unexpected login-server opcode 0x{op:02x}")
        finally:
            try:
                sock.close()
            except OSError:
                pass
            self._sock = None

        for (name, _world, ip, port) in chars:
            if name == char_name:
                game_host = self.host if ip == 0 else ".".join(
                    str((ip >> (8 * i)) & 0xFF) for i in range(4))
                return game_host, port
        raise LoginError(f"character {char_name!r} not on account (chars: {[c[0] for c in chars]})")

    def _game_login(self, account, password, char_name, game_host, game_port):
        try:
            sock = socket.create_connection((game_host, game_port), timeout=self.timeout)
        except OSError as ex:
            raise TestClientError(
                f"game server unreachable at {game_host}:{game_port}: {ex.strerror or ex}")
        self._sock = sock
        try:
            # 1. Server greeting: 0x1F challenge (unencrypted). protocolgame.cpp:1319-1342
            payload = self._recv_frame(sock, self.timeout)
            r = Reader(payload)
            inner_len = r.u16()
            op = r.u8()
            if op != S2C_CHALLENGE or inner_len != 6:
                raise TestClientError(f"expected 0x1F challenge, got opcode 0x{op:02x}")
            challenge_ts = r.u32()
            challenge_rand = r.u8()

            # 2. Game login packet. protocolgame.cpp:1080 (onRecvFirstMessage):
            #    [0x0A][OS u16][version u16][RSA(00,xtea,gamemaster,account,char,password,ts,rand)]
            self._xtea = [secrets.randbits(32) for _ in range(4)]
            plain = (b"\x00" + b"".join(struct.pack("<I", k) for k in self._xtea)
                     + b"\x00"  # gamemaster flag (protocolgame.cpp:1102 skips 1 byte)
                     + _tstr(account) + _tstr(char_name) + _tstr(password)
                     + struct.pack("<I", challenge_ts) + bytes([challenge_rand]))
            plain = plain.ljust(128, b"\x00")
            enc = rsa_encrypt_raw(plain, self._rsa_n())
            body = bytes([C2S_GAME_LOGIN]) + struct.pack("<HH", CLIENT_OS, CLIENT_VERSION) + enc
            self._send_first(body)

            # 3. Pump until 0x0A (login OK) or 0x14 (disconnect message).
            deadline = time.time() + self.timeout
            while time.time() < deadline:
                self._pump_one(deadline)
                if self.logged_in:
                    break
            if not self.logged_in:
                raise TestClientError("game login timed out waiting for 0x0A (no response from server)")

            # 4. The 0x64 full map description follows the 0x0A in the same
            #    login() burst (protocolgame.cpp:4971+). Wait for player pos.
            deadline = time.time() + self.timeout
            while time.time() < deadline and self.player_pos is None:
                self._pump_one(deadline)
            if self.player_pos is None:
                raise TestClientError("logged in but never received the 0x64 map description")
        except TestClientError:
            try:
                sock.close()
            except OSError:
                pass
            self._sock = None
            raise

    # -- pump & dispatch ------------------------------------------------------
    def _pump_one(self, deadline):
        """Read and dispatch exactly one S->C message. Returns False on EOF."""
        timeout = max(0.05, deadline - time.time())
        try:
            msg = self._recv_game_message(timeout)
        except socket.timeout:
            return True  # no data yet; not fatal
        r = Reader(msg)
        while r.remaining() > 0:
            start = r.pos
            op = r.u8()
            try:
                self._dispatch(op, r)
            except _UnknownOpcode:
                break  # can't resync; abandon rest of message
            except LoginError:
                raise  # e.g. 0x14 disconnect message -- must reach the caller
            except TestClientError:
                # A single malformed packet must not kill the session; skip it.
                break
            self._pcap("s2c", op, msg[start:r.pos])
        return True

    def pump(self, duration=0.5):
        """Process incoming packets for `duration` seconds (background traffic)."""
        deadline = time.time() + duration
        while time.time() < deadline:
            self._pump_one(deadline)

    # -- packet parsing ---------------------------------------------------------
    def _parse_item(self, r: Reader):
        item_id = r.u16()
        if self._item_has_extra(item_id):
            r.skip(1)
        return item_id

    def _parse_outfit(self, r: Reader):
        # AddOutfit, protocolgame.cpp:6359. For our client (version 860, not
        # OTC) the trailing lookMount u16 is always present (6359: `isOTC ||
        # getVersion() != 861`). Returns (lookType, lookTypeEx); one is 0.
        look_type = r.u16()
        look_type_ex = 0
        if look_type != 0:
            r.skip(5)  # head, body, legs, feet, addons
        else:
            look_type_ex = r.u16()
        r.skip(2)  # lookMount
        return look_type, look_type_ex

    def _parse_creature(self, r: Reader):
        """Parse AddCreature (protocolgame.cpp:6146). Returns (name|None, creatureId)."""
        marker = r.u16()
        name = None
        if marker == 0x61:  # unknown creature
            r.skip(4)  # removedKnown id
            cid = r.u32()
            raw_name = r.string()
            # Monsters may carry a " [level]" suffix (protocolgame.cpp:6155)
            name = raw_name.split(" [")[0]
        elif marker == 0x62:  # known creature
            cid = r.u32()
        else:
            raise TestClientError(f"bad creature marker 0x{marker:04x}")
        r.skip(1)  # health percent
        r.skip(1)  # direction
        look_type, look_type_ex = self._parse_outfit(r)
        r.skip(2)  # light level, color
        r.skip(2)  # step speed
        r.skip(1)  # skull
        r.skip(1)  # party shield
        if marker == 0x61:
            r.skip(1)  # guild emblem (unknown creatures only)
        r.skip(1)  # unpass / canWalkthroughEx (protocolgame.cpp:6247)
        return name, cid, look_type, look_type_ex

    def _parse_thing(self, r: Reader):
        """Parse one tile thing. Returns ("creature", name|None, id, lookType, lookTypeEx) or ("item", id)."""
        tid = r.peek_u16()
        if tid in (0x61, 0x62):
            name, cid, look_type, look_type_ex = self._parse_creature(r)
            return ("creature", name, cid, look_type, look_type_ex)
        return ("item", self._parse_item(r))

    def _parse_tile(self, r: Reader, tile_pos, on_creature):
        """Parse one tile's things; returns next skip count (OTClient setTileDescription)."""
        for _ in range(256):
            if r.remaining() < 2:
                return 0
            if r.peek_u16() >= 0xFF00:
                return r.u16() & 0xFF
            kind = self._parse_thing(r)
            if kind[0] == "creature":
                _, name, cid, look_type, look_type_ex = kind
                self.creatures[cid] = {"name": name, "pos": tile_pos, "looktype": look_type, "looktypeex": look_type_ex}
                if name and on_creature:
                    on_creature(name, tile_pos)
        return 0

    def _parse_map_description(self, r: Reader, x0, y0, z0, w, h, on_creature=None):
        """Mirror of OTClient setMapDescription + server GetMapDescription
        (protocolgame.cpp:2161). z-order matches the server exactly."""
        if z0 > 7:
            floors = range(z0 - 2, min(15, z0 + 2) + 1)
        else:
            floors = range(7, -1, -1)
        skip = 0
        for nz in floors:
            offset = z0 - nz
            for nx in range(w):
                for ny in range(h):
                    if skip == 0:
                        tile_pos = (x0 + nx + offset, y0 + ny + offset, nz)
                        skip = self._parse_tile(r, tile_pos, on_creature)
                    else:
                        skip -= 1

    def _track_creature(self, name, tile_pos):
        self.npc_pos[name] = tile_pos

    def _dispatch(self, op: int, r: Reader):
        if op == S2C_GAME_LOGIN_OK:            # protocolgame.cpp:4971
            self.player_id = r.u32()
            r.skip(2 + 1)  # beat duration, canReportBugs
            self.logged_in = True

        elif op == S2C_DISCONNECT:              # protocolgame.cpp:1348
            raise LoginError(f"game server disconnected us: {r.string()}")

        elif op == S2C_PING:                    # protocolgame.cpp:4187 (no payload)
            # Answer pings: the server sends one every 5s (Player::sendPing)
            # and kicks after noPongKickTime (60s min in PZ); the connection
            # also dies after 30s of client silence (CONNECTION_READ_TIMEOUT).
            self._send_enc(bytes([C2S_PING]))

        elif op == S2C_FULL_MAP:                # protocolgame.cpp:4768
            x, y, z = r.position()
            self.player_pos = (x, y, z)
            self._parse_map_description(r, x - VIEW_X, y - VIEW_Y, z, 18, 14,
                                        on_creature=self._track_creature)

        elif op in (S2C_MAP_STRIP_N, S2C_MAP_STRIP_S, S2C_MAP_STRIP_E, S2C_MAP_STRIP_W):
            # Player-move map strips. The 0x6D already updated player_pos; strip
            # origins mirror sendMoveCreature exactly (protocolgame.cpp:5104-5137).
            if self._last_player_move is None:
                raise _UnknownOpcode()
            old, new = self._last_player_move
            ox, oy, oz = old
            nx, ny, nz = new
            if op == S2C_MAP_STRIP_N:      # oldPos.y > newPos.y
                self._parse_map_description(r, ox - VIEW_X, ny - VIEW_Y, nz, 18, 1,
                                            on_creature=self._track_creature)
            elif op == S2C_MAP_STRIP_S:    # oldPos.y < newPos.y
                self._parse_map_description(r, ox - VIEW_X, ny + VIEW_Y + 1, nz, 18, 1,
                                            on_creature=self._track_creature)
            elif op == S2C_MAP_STRIP_E:    # oldPos.x < newPos.x
                self._parse_map_description(r, nx + VIEW_X + 1, ny - VIEW_Y, nz, 1, 14,
                                            on_creature=self._track_creature)
            else:                          # oldPos.x > newPos.x
                self._parse_map_description(r, nx - VIEW_X, ny - VIEW_Y, nz, 1, 14,
                                            on_creature=self._track_creature)

        elif op == S2C_TILE_UPDATE:              # protocolgame.cpp:4913
            pos = r.position()
            self._parse_tile(r, pos, on_creature=self._track_creature)

        elif op in (S2C_TILE_ADD, S2C_TILE_CHANGE):  # protocolgame.cpp:4849 / :4867
            pos = r.position()
            r.skip(1)  # stackpos
            kind = self._parse_thing(r)
            if kind[0] == "creature":
                _, name, cid, look_type, look_type_ex = kind
                self.creatures[cid] = {"name": name, "pos": pos, "looktype": look_type, "looktypeex": look_type_ex}
                if name:
                    self._track_creature(name, pos)

        elif op == S2C_TILE_REMOVE:              # protocolgame.cpp:4881
            pos = r.position()
            r.skip(1)  # stackpos
            # Can't tell creature from item removals; npc_pos stays until a
            # respawn or a 0x6D move proves otherwise (documented limitation).

        elif op == S2C_CREATURE_MOVE:            # protocolgame.cpp:5054
            old = r.position()
            r.skip(1)  # stackpos
            new = r.position()
            if self.player_pos is not None and old == self.player_pos:
                self.player_pos = new
                self._last_player_move = (old, new)
            for name, p in self.npc_pos.items():
                if p == old:
                    self.npc_pos[name] = new

        elif op == S2C_INV_SET:                  # protocolgame.cpp:5168
            r.skip(1)  # slot
            self._parse_item(r)

        elif op == S2C_INV_CLEAR:                # protocolgame.cpp:5172
            r.skip(1)  # slot

        elif op == S2C_SHOP_WINDOW:              # protocolgame.cpp:3811 (non-Astra)
            count = r.u8()
            items = []
            for _ in range(count):
                item_id = r.u16()
                sub_type = r.u8()
                name = r.string()
                weight = r.u32()
                buy_price = r.u32()
                sell_price = r.u32()
                items.append({"itemId": item_id, "subType": sub_type, "name": name,
                              "weight": weight, "buyPrice": buy_price,
                              "sellPrice": sell_price})
            if self.shop is None:
                self.shop = {"buy": [], "sell": []}
            self.shop["buy"] = items
            self._shop_seen.add("buy")

        elif op == S2C_SALE_LIST:                # protocolgame.cpp:3881 (non-OTC)
            r.skip(4)  # player money u32
            count = r.u8()
            items = []
            for _ in range(count):
                item_id = r.u16()
                amount = r.u8()
                items.append({"itemId": item_id, "amount": amount})
            if self.shop is None:
                self.shop = {"buy": [], "sell": []}
            self.shop["sell"] = items
            self._shop_seen.add("sell")

        elif op == S2C_SHOP_CLOSE:               # protocolgame.cpp:3877
            self.shop = None
            self._shop_seen = set()

        elif op == S2C_WORLD_LIGHT:              # protocolgame.cpp:3769
            r.skip(2)

        elif op == S2C_MAGIC_EFFECT:             # protocolgame.cpp:4297
            r.skip(5 + 2)  # pos + type u16

        elif op == S2C_CREATURE_SQUARE:           # protocolgame.cpp:3324
            r.skip(4 + 1)  # creature id + color

        elif op == S2C_CREATURE_HEALTH:          # protocolgame.cpp:4315
            cid = r.u32(); pct = r.u8(); self.creature_hp[cid] = pct

        elif op == S2C_CREATURE_LIGHT:          # protocolgame.cpp:3389
            r.skip(4 + 2)

        elif op == S2C_CREATURE_OUTFIT:         # protocolgame.cpp:3049
            r.skip(4)
            self._parse_outfit(r)

        elif op == S2C_PLAYER_STATS:            # protocolgame.cpp:6263 (non-Astra)
            hp = r.u32(); maxhp = r.u32(); r.skip(4 + 4)
            r.skip(2 + 1)
            mana = r.u32(); r.u32()
            r.skip(1 + 1 + 1 + 2)
            self.health = hp; self.max_health = maxhp; self.mana = mana
            self.health_log.append((time.time(), hp))

        elif op == S2C_PLAYER_SKILLS:           # protocolgame.cpp:6337 (non-OTC: 7 x u8,u8)
            r.skip(7 * 2)

        elif op == S2C_PLAYER_ICONS:            # protocolgame.cpp:3550 (non-Astra u16)
            self.icons = r.u16()

        elif op == S2C_CREATURE_SAY:            # protocolgame.cpp:4051
            r.skip(4)  # statement id
            name = r.string()
            r.skip(2)  # speaker level
            talk_type = r.u8()
            if talk_type in (13, 17):  # channel R1/R2 -> sendToChannel (protocolgame.cpp:4083)
                r.skip(2)  # channel id
            else:
                r.skip(5)  # position (sendCreatureSay; private player->player
                           # messages use sendPrivateMessage without pos, but those
                           # never occur in NPC tests -- no other players)
            text = r.string()
            # Strip monster " [level]" suffix for name matching (protocolgame.cpp:6155)
            self.speech.append((name.split(" [")[0], talk_type, text))

        elif op == S2C_TEXT_MESSAGE:            # protocolgame.cpp:3451
            mclass = r.u8()
            self.texts.append((mclass, r.string()))

        elif op == S2C_CANCEL_WALK:             # protocolgame.cpp:4160
            r.skip(1)  # direction

        elif op == S2C_CONTAINER:               # protocolgame.cpp:3717
            cid = r.u8()
            self._parse_item(r)
            cname = r.string()
            capacity = r.u8()
            r.skip(1)
            count = r.u8()
            items = [self._parse_item(r) for _ in range(count)]
            self.containers[cid] = {"name": cname, "capacity": capacity, "items": items}

        elif op == S2C_VIP:                     # protocolgame.cpp:5932
            r.skip(4)  # guid
            r.string()  # name
            r.skip(1)  # status

        else:
            raise _UnknownOpcode()

    # -- actions ---------------------------------------------------------------
    def _require_login(self):
        if not self.logged_in or self._sock is None:
            raise TestClientError("not logged in")

    def say(self, text: str):
        """Send a say packet. protocolgame.cpp:1675 (parseSay: type u8, text)."""
        self._require_login()
        body = bytes([C2S_SAY, TALKTYPE_SAY]) + _tstr(text)
        self._send_enc(body)

    def say_and_wait(self, text: str, from_name: str, timeout: float = 2.0):
        """Say `text`, return the first speech from `from_name` within `timeout`.

        Returns the NPC's text (str) or None on timeout. Never raises on
        timeout. Other creatures' speech and server chatter are ignored.
        """
        self._require_login()
        # Drain stale speech from this NPC so we only match fresh replies.
        self.speech = deque(((n, t, s) for (n, t, s) in self.speech if n != from_name),
                            maxlen=500)
        self.say(text)
        deadline = time.time() + timeout
        while time.time() < deadline:
            self._pump_one(deadline)
            for (name, _ttype, speech_text) in self.speech:
                if name == from_name:
                    # consume it
                    self.speech = deque(((n, t, s) for (n, t, s) in self.speech
                                        if not (n == from_name and s == speech_text)),
                                        maxlen=500)
                    return speech_text
        return None

    _WALK_OPS = {"north": C2S_WALK_NORTH, "east": C2S_WALK_EAST,
                 "south": C2S_WALK_SOUTH, "west": C2S_WALK_WEST}

    def walk(self, direction: str):
        """Single-tile step. C->S 0x65..0x68 carry no payload (protocolgame.cpp:1540-1549)."""
        self._require_login()
        try:
            op = self._WALK_OPS[direction.lower()]
        except KeyError:
            raise TestClientError(f"bad direction {direction!r}; use north/east/south/west")
        self._send_enc(bytes([op]))
        # Let the echoed move + map strips update player_pos.
        self.pump(0.4)

    def walk_to(self, x: int, y: int, max_steps: int = 20):
        """Greedy walk toward (x, y) on the same floor. Returns True if arrived."""
        self._require_login()
        for _ in range(max_steps):
            if self.player_pos is None:
                return False
            px, py, _pz = self.player_pos
            dx, dy = x - px, y - py
            if dx == 0 and dy == 0:
                return True
            if abs(dx) >= abs(dy):
                self.walk("east" if dx > 0 else "west")
            else:
                self.walk("south" if dy > 0 else "north")
        return False

    def npc_position(self, name: str):
        """Last known (x, y, z) of the NPC, or None."""
        return self.npc_pos.get(name)

    def open_shop(self, keyword: str = "trade", timeout: float = 5.0):
        """Say the trade keyword; wait for 0x7A + 0x7B.

        Returns {"buy": [ {itemId, subType, name, weight, buyPrice, sellPrice} ],
                   "sell": [ {itemId, amount} ]} or None on timeout.
        """
        self._require_login()
        self.shop = None
        self._shop_seen = set()
        self.say(keyword)
        deadline = time.time() + timeout
        while time.time() < deadline:
            self._pump_one(deadline)
            if self._shop_seen == {"buy", "sell"}:
                return self.shop
        return None

    def shop_buy(self, item_id: int, amount: int = 1):
        """Buy `amount` of item. C->S 0x7A: id u16, count u8, amount u8,
        ignoreCap, inBackpacks (protocolgame.cpp:2882)."""
        self._require_login()
        if not (1 <= amount <= 255):
            raise TestClientError("amount must be 1..255 (u8 on the wire)")
        body = bytes([C2S_SHOP_BUY]) + struct.pack("<H", item_id) \
            + bytes([1, amount, 0, 0])  # inBackpacks=0: direct to inventory
        self._send_enc(body)
        self.pump(0.3)

    def shop_sell(self, item_id: int, amount: int = 1):
        """Sell `amount` of item. C->S 0x7B (protocolgame.cpp:2892)."""
        self._require_login()
        if not (1 <= amount <= 255):
            raise TestClientError("amount must be 1..255 (u8 on the wire)")
        body = bytes([C2S_SHOP_SELL]) + struct.pack("<H", item_id) \
            + bytes([1, amount, 0])
        self._send_enc(body)
        self.pump(0.3)

    def shop_close(self):
        """Close the shop window. C->S 0x7C (protocolgame.cpp:1598)."""
        self._require_login()
        self._send_enc(bytes([C2S_SHOP_CLOSE]))
        self.pump(0.3)

    def attack(self, creature_id):
        self._require_login()
        self._send_enc(bytes([C2S_ATTACK]) + struct.pack("<I", creature_id))
        self.pump(0.3)

    def use_at(self, pos, sprite_id, stackpos):
        self._require_login()
        x, y, z = pos
        body = bytes([C2S_USE]) + struct.pack("<HHB", x, y, z) + struct.pack("<H", sprite_id) + bytes([stackpos, 0])
        self._send_enc(body)
        self.pump(0.5)

    def look_at(self, pos, sprite_id, stackpos):
        self._require_login()
        x, y, z = pos
        body = bytes([C2S_LOOK]) + struct.pack("<HHB", x, y, z) + struct.pack("<H", sprite_id) + bytes([stackpos])
        self._send_enc(body)
        self.pump(0.5)

    def close(self):
        try:
            if self._sock:
                self._sock.close()
        except OSError:
            pass
        self._sock = None
        self.logged_in = False
        if self._pcap_fh:
            self._pcap_fh.close()
            self._pcap_fh = None


def main(argv=None):
    ap = argparse.ArgumentParser(description="NPC test-harness protocol client smoke test")
    ap.add_argument("--host", default="127.0.0.1")
    ap.add_argument("--login-port", type=int, default=7181)
    ap.add_argument("--game-port", type=int, default=7182)
    ap.add_argument("--account", default="1")
    ap.add_argument("--password", default="1")
    ap.add_argument("--char", default="Testchar")
    ap.add_argument("--key-pem", default=None)
    ap.add_argument("--pcap", default=None, help="JSONL packet log path")
    args = ap.parse_args(argv)

    c = GameClient(args.host, login_port=args.login_port, game_port=args.game_port,
                   key_pem=args.key_pem, pcap=args.pcap)
    try:
        c.login(args.account, args.password, args.char)
    except TestClientError as ex:
        print(f"LOGIN FAILED: {ex}")
        return 1
    print(f"logged in as {args.char} at {c.player_pos}")
    c.say("/testnpc Billy")
    resp = c.say_and_wait("hi", from_name="Billy", timeout=3.0)
    print(f"Billy says: {resp!r}")
    c.say("bye")
    c.close()
    return 0 if resp else 2


if __name__ == "__main__":
    sys.exit(main())
