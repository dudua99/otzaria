claim fix-7716
2026-12-17T22:27:38Z UTC worker 00-C: fix issue #7716 per FIX.md + notes/7716.md -> prbody/7716-fix
instructions: FIX.md + notes/7716.md
done so far:
- 2026-12-17T22:35:18Z: store = Otzaria/otzaria-plugins-store index.html reload(): apiFetch(API) via network.fetchStream, JSON.parse(body). otzaria.org blocked from cloud (cannot fetch catalog).
- local experiment (PluginNetworkFetchService vs raw socket server): Content-Length short -> ClientException; chunked w/o terminator -> ClientException; close-delimited cut mid-char -> 'FormatException: Unfinished UTF-8 octet sequence'; close-delimited/terminated cut at boundary -> OK truncated body. => reported errors only possible with a short response from server/proxy. Verdict direction: NOT READY SERVER.
next: write BODY/VERDICT (+ optional store patch) and push prbody/7716-fix
2026-12-17T22:37:28Z done: prbody/7716-fix 36df6270d674af2d382f95f634eef58f2168225d (NOT READY: SERVER; store patch prepared)
