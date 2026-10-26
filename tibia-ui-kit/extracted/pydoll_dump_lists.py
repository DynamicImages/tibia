import asyncio, json
from pydoll.browser.chromium import Chrome
from pydoll.browser.options import ChromiumOptions
from pydoll.protocol.fingerprint.types import FingerprintConfig

async def main():
    opts = ChromiumOptions()
    opts.binary_location = "/opt/meta-chromium/chrome"
    for a in ["--no-sandbox", "--disable-dev-shm-usage", "--ignore-certificate-errors", "--proxy-server=127.0.0.1:18080"]:
        opts.add_argument(a)
    async with Chrome(options=opts, connection_port=9342) as browser:
        tab = await browser.start()
        await tab.apply_fingerprint(FingerprintConfig())
        await tab.go_to("https://sleqqus.com/tlg")
        await asyncio.sleep(8)
        res = await tab.execute_script(
            "(()=>{const s=document.querySelector('#outfit-lists');"
            "const o=document.querySelector('#mainWindow');"
            "return JSON.stringify({lists: s?s.textContent:'',"
            " mainText: o?o.textContent.slice(0,2000):'',"
            " colormap: document.querySelector('.colormap')?document.querySelector('.colormap').outerHTML.slice(0,500):''})})()",
            return_by_value=True)
        val = res
        while isinstance(val, dict) and "result" in val:
            val = val["result"]
            if isinstance(val, dict) and "value" in val: val = val["value"]
        data = json.loads(val) if isinstance(val, str) else val
        open("/home/hatch/workspace/your_files/tibia-ui-kit/extracted/tlg-outfit-lists.json","w").write(data["lists"])
        print("lists chars", len(data["lists"]))
        d = json.loads(data["lists"])
        for ver, groups in d.items():
            print("version", ver, "groups", list(groups.keys()))
            for g, lst in groups.items():
                print(" ", g, len(lst), lst[:3], "...", lst[-2:])
        print("mainText", data["mainText"][:500])

asyncio.run(main())
