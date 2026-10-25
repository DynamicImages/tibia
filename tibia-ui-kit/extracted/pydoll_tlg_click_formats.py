import asyncio, json
from pydoll.browser.chromium import Chrome
from pydoll.browser.options import ChromiumOptions
from pydoll.protocol.fingerprint.types import FingerprintConfig

async def ev(tab, js):
    res = await tab.execute_script(js, return_by_value=True)
    val = res
    while isinstance(val, dict) and "result" in val:
        val = val["result"]
        if isinstance(val, dict) and "value" in val: val = val["value"]
    return val

async def main():
    opts = ChromiumOptions()
    opts.binary_location = "/opt/meta-chromium/chrome"
    for a in ["--no-sandbox", "--disable-dev-shm-usage", "--ignore-certificate-errors", "--proxy-server=127.0.0.1:18080"]:
        opts.add_argument(a)
    async with Chrome(options=opts, connection_port=9345) as browser:
        tab = await browser.start()
        await tab.apply_fingerprint(FingerprintConfig())
        await tab.go_to("https://sleqqus.com/tlg")
        await asyncio.sleep(8)
        out = {}
        out["default"] = await ev(tab, "(()=>{const i=document.querySelector('input.output-code');return i?i.value:''})()")
        # open format dropdown
        await ev(tab, "(()=>{const b=Array.from(document.querySelectorAll('button.tibia-select')).find(x=>x.textContent.trim()==='Direct');if(b)b.click();return b?b.textContent:'notfound'})()")
        await asyncio.sleep(2)
        menu = await ev(tab, "(()=>{return JSON.stringify(Array.from(document.querySelectorAll('*')).filter(e=>e.children.length===0&&['Image','Tibia','XML','SQL','Lua','Script','Direct'].includes(e.textContent.trim())).map(e=>({tag:e.tagName,cls:e.className,text:e.textContent.trim()})))})()")
        print("MENU:", menu)
        out["menu"] = menu
        # click each format option if menu items are clickable, else try by text in any element
        for fmt in ["Image","Tibia","XML","SQL","Lua","Script","Direct"]:
            await ev(tab, "(()=>{const b=Array.from(document.querySelectorAll('button.tibia-select')).find(x=>['Direct','"+fmt+"'].includes(x.textContent.trim()));if(b)b.click();return 'clicked'})()")
            await asyncio.sleep(1)
            # after opening, click the option element with exact text
            await ev(tab, "(()=>{const els=Array.from(document.querySelectorAll('*')).filter(e=>e.children.length===0&&e.textContent.trim()==='"+fmt+"');if(els.length)els[els.length-1].click();return els.length})()")
            await asyncio.sleep(1)
            v = await ev(tab, "(()=>{const i=document.querySelector('input.output-code');return i?i.value:''})()")
            print(fmt, "=>", v[:500])
            out[fmt] = v
        open("/home/hatch/workspace/your_files/tibia-ui-kit/extracted/tlg-format-outputs.json","w").write(json.dumps(out, indent=2))

asyncio.run(main())
