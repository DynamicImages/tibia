"""Pydoll headed-under-Xvfb extraction for TLG + Recolor.
DevTools equivalent via CDP evaluate: script/link URLs, DOM skeleton,
computed styles for body/window/button, canvas/img list.
Analysis only: saves URLs/structure/styles, NOT verbatim JS/CSS bodies.
"""
import asyncio, json, sys
from pydoll.browser.chromium import Chrome
from pydoll.browser.options import ChromiumOptions
from pydoll.protocol.fingerprint.types import FingerprintConfig

JS = r"""(() => {
  const q = s => document.querySelector(s);
  const cs = el => { if(!el) return null; const c = getComputedStyle(el);
    return {bg: c.backgroundImage + ' ' + c.backgroundColor, color: c.color,
            font: c.fontFamily + ' ' + c.fontSize, border: c.border}; };
  const walk = (el, d=0) => { if(!el || !el.tagName || d>3) return '';
    let s = ' '.repeat(d*2) + el.tagName.toLowerCase()
      + (el.id ? '#'+el.id : '')
      + (el.className && typeof el.className==='string' && el.className ? '.'+el.className.trim().split(/\s+/).slice(0,4).join('.') : '') + '\n';
    for (const ch of el.children) s += walk(ch, d+1); return s; };
  return JSON.stringify({
    title: document.title, url: location.href,
    scripts: [...document.scripts].map(s=>s.src).filter(Boolean),
    stylesheets: [...document.querySelectorAll('link[rel=stylesheet]')].map(l=>l.href),
    resources_js_css: performance.getEntriesByType('resource').map(r=>r.name)
      .filter(n=>/\.js(\?|$)/.test(n) || /\.css(\?|$)/.test(n)),
    body: cs(document.body),
    windowEl: cs(q('.tibia-window') || q('[class*=window]')),
    button: cs(q('button')),
    canvases: [...document.querySelectorAll('canvas')].map(c=>({id:c.id,w:c.width,h:c.height})),
    images: [...document.querySelectorAll('img')].map(i=>i.currentSrc||i.src).slice(0,25),
    dom: walk(document.body).slice(0,6000),
  }, null, 2);
})()"""

async def run(url, out):
    opts = ChromiumOptions()
    opts.binary_location = "/opt/meta-chromium/chrome"
    for a in ["--no-sandbox", "--disable-dev-shm-usage", "--ignore-certificate-errors",
              "--proxy-server=127.0.0.1:18080"]:
        opts.add_argument(a)
    # headed is default; do NOT set headless (headless is a bot signal per TOOLS.md)
    async with Chrome(options=opts, connection_port=9341) as browser:
        tab = await browser.start()
        await tab.apply_fingerprint(FingerprintConfig())
        await tab.go_to(url)
        await asyncio.sleep(8)
        res = await tab.execute_script(JS, return_by_value=True)
        # pydoll returns value in different shapes; normalise
        val = res
        if isinstance(res, dict):
            val = res.get("result", {}).get("value", res)
            if isinstance(val, dict):
                val = val.get("value", val)
        text = val if isinstance(val, str) else json.dumps(val, indent=2)
        open(out, "w").write(text)
        print(f"--- {url} -> {out} ({len(text)} chars) ---")
        print(text[:2500])

async def main():
    await run("https://sleqqus.com/tlg", "/home/hatch/workspace/your_files/tibia-ui-kit/extracted/pydoll-tlg.json")
    await run("https://bestiaryarena.com/recolor", "/home/hatch/workspace/your_files/tibia-ui-kit/extracted/pydoll-recolor.json")

asyncio.run(main())
