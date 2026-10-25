import asyncio, json
from pydoll.browser.chromium import Chrome
from pydoll.browser.options import ChromiumOptions
from pydoll.protocol.fingerprint.types import FingerprintConfig

async def main():
    opts = ChromiumOptions()
    opts.binary_location = "/opt/meta-chromium/chrome"
    for a in ["--no-sandbox", "--disable-dev-shm-usage", "--ignore-certificate-errors", "--proxy-server=127.0.0.1:18080"]:
        opts.add_argument(a)
    async with Chrome(options=opts, connection_port=9344) as browser:
        tab = await browser.start()
        await tab.apply_fingerprint(FingerprintConfig())
        await tab.go_to("https://sleqqus.com/tlg")
        await asyncio.sleep(8)
        js = """(()=>{function info(el){return {tag:el.tagName,cls:el.className,text:(el.textContent||'').slice(0,120)}}
        const els=Array.from(document.querySelectorAll('*')).filter(e=>['Direct','Image','Tibia','XML','SQL','Lua','Script'].includes((e.textContent||'').trim())&&e.children.length===0);
        const dd=Array.from(document.querySelectorAll('[class*=dropdown],[class*=select]')).map(info);
        const main=document.querySelector('#mainWindow');
        const tags=main?Array.from(main.querySelectorAll('*')).map(e=>e.tagName+'.'+(e.className||'')).slice(0,120):[];
        return JSON.stringify({directEls:els.map(info),dropdowns:dd,mainTags:tags})})()"""
        res = await tab.execute_script(js, return_by_value=True)
        val = res
        while isinstance(val, dict) and "result" in val:
            val = val["result"]
            if isinstance(val, dict) and "value" in val: val = val["value"]
        print(val)
        open("/home/hatch/workspace/your_files/tibia-ui-kit/extracted/tlg-dropdown.json","w").write(val if isinstance(val,str) else json.dumps(val))

asyncio.run(main())
