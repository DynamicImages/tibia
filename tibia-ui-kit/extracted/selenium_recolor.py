import json, os, time
# Scrub proxy env vars first — Firefox honors them, and the sandbox's
# hatch-egress-proxy is unreachable from this VM.
for k in list(os.environ):
    if k.lower() in ("http_proxy", "https_proxy", "all_proxy", "no_proxy"):
        del os.environ[k]

from selenium import webdriver
from selenium.webdriver.firefox.options import Options
from selenium.webdriver.firefox.service import Service
from selenium.webdriver.support.ui import WebDriverWait

opts = Options()
opts.binary_location = "/home/hatch/workspace/local/firefox/firefox/firefox"
opts.headless = True
opts.page_load_strategy = "none"
# Explicit relay prefs (Firefox honors proxy settings, unlike Chromium here)
opts.set_preference("network.proxy.type", 1)
opts.set_preference("network.proxy.http", "127.0.0.1")
opts.set_preference("network.proxy.http_port", 18080)
opts.set_preference("network.proxy.ssl", "127.0.0.1")
opts.set_preference("network.proxy.ssl_port", 18080)
opts.set_preference("network.proxy.share_proxy_settings", True)
opts.set_preference("network.proxy.no_proxies_on", "localhost,127.0.0.1")

svc = Service("/home/hatch/workspace/local/bin/geckodriver")
driver = webdriver.Firefox(options=opts, service=svc)
try:
    driver.set_page_load_timeout(90)
    t0 = time.time()
    driver.get("https://bestiaryarena.com/recolor")
    # Wait for a real page, not about:blank's empty body
    WebDriverWait(driver, 90).until(
        lambda d: d.current_url != "about:blank" and len(d.execute_script("return document.body.innerHTML") or "") > 100)
    # Next.js hydration: wait for canvases, then settle
    try:
        WebDriverWait(driver, 90).until(
            lambda d: len(d.execute_script("return document.querySelectorAll('canvas')") or []) >= 1)
        canvas_wait = "found"
    except Exception as e:
        canvas_wait = f"timeout: {e}"
    time.sleep(5)
    # Extra settle: wait until script count stabilises
    counts = []
    for _ in range(3):
        counts.append(driver.execute_script("return document.querySelectorAll('script').length"))
        time.sleep(2)
    out = {
        "url": driver.current_url,
        "title": driver.title,
        "load_seconds": round(time.time() - t0, 1),
        "canvas_wait": canvas_wait,
        "script_count_series": counts,
        "body_class": driver.execute_script("return document.body.className"),
        "canvases": driver.execute_script(
            "return Array.from(document.querySelectorAll('canvas')).map(function(c){return {w:c.width,h:c.height}})"),
        "next_chunks": driver.execute_script(
            "return performance.getEntriesByType('resource').map(function(r){return r.name}).filter(function(u){return u.indexOf('_next/static')>=0})"),
        "all_scripts": driver.execute_script(
            "return Array.from(document.querySelectorAll('script')).map(function(s){return s.src}).filter(Boolean)"),
        "all_links": driver.execute_script(
            "return Array.from(document.querySelectorAll('link')).map(function(s){return s.href}).filter(Boolean)"),
        "main_text": (driver.execute_script("return document.body.innerText") or "")[:3000],
        "next_data_keys": driver.execute_script(
            "return (window.__NEXT_DATA__ ? Object.keys(window.__NEXT_DATA__) : null)"),
        "page_source_chars": len(driver.page_source),
    }
    open("/home/hatch/workspace/your_files/tibia-ui-kit/extracted/selenium-recolor.json", "w").write(json.dumps(out, indent=2))
    print("URL:", out["url"])
    print("TITLE:", out["title"])
    print("LOAD_S:", out["load_seconds"], "CANVAS_WAIT:", out["canvas_wait"])
    print("CANVASES:", out["canvases"])
    print("NEXT_CHUNKS:", len(out["next_chunks"]))
    for u in out["next_chunks"][:20]:
        print("  ", u)
    print("SCRIPTS:", len(out["all_scripts"]))
    print("MAIN_TEXT_HEAD:", out["main_text"][:800])
    print("PAGE_SOURCE_CHARS:", out["page_source_chars"])
finally:
    driver.quit()
