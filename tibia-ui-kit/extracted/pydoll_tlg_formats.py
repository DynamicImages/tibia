import asyncio, json
from pydoll.browser.chromium import Chrome
from pydoll.browser.options import ChromiumOptions
from pydoll.protocol.fingerprint.types import FingerprintConfig

async def main():
    opts = ChromiumOptions()
    opts.binary_location = "/opt/meta-chromium/chrome"
    for a in ["--no-sandbox", "--disable-dev-shm-usage", "--ignore-certificate-errors", "--proxy-server=127.0.0.1:18080"]:
        opts.add_argument(a)
    async with Chrome(options=opts, connection_port=9343) as browser:
        tab = await browser.start()
        await tab.apply_fingerprint(FingerprintConfig())
        await tab.go_to("https://sleqqus.com/tlg")
        await asyncio.sleep(8)
        js = """(()=>{const out={};
        out.selects=Array.from(document.querySelectorAll('select')).map(s=>({id:s.id,cls:s.className,value:s.value,options:Array.from(s.options).map(o=>o.text)}));
        out.inputs=Array.from(document.querySelectorAll('input')).map(i=>({id:i.id,type:i.type,value:(i.value||'').slice(0,300),readonly:i.readOnly,placeholder:i.placeholder})).filter(i=>i.value||i.id);
        out.mainText=document.querySelector('#mainWindow')?document.querySelector('#mainWindow').textContent.slice(0,1500):'';
        return JSON.stringify(out)})()"""
        res = await tab.execute_script(js, return_by_value=True)
        val = res
        while isinstance(val, dict) and "result" in val:
            val = val["result"]
            if isinstance(val, dict) and "value" in val: val = val["value"]
        print(val[:4000])
        open("/home/hatch/workspace/your_files/tibia-ui-kit/extracted/tlg-formats.json","w").write(val if isinstance(val,str) else json.dumps(val))

asyncio.run(main())
