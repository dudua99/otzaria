claim fix-7084z
started: 2026-12-22T18:00:07Z
worker: 99-U7
instructions: WORKER.md + FIX.md + notes/DIG22.md + notes/in/7084.md
wip: wip/fix-7084z (none yet)
next: read notes
heartbeat: 2026-12-22T18:02:07Z
findings: store WebView charset fix (fork 60ca69a63, custom_scheme_handler.h adds charset=contentEncoding) entered dev 8.12 07:40 via 327133dc3 (pin 72254edd, also in 37b9a7e8e); 0.9.98.3 pin 4b3ed733 has no charset code. otzaria.org blocked here -> store page cannot be loaded. Linux UI font = platform default (Typography material2021 linux) + fallback list, i.e. SYSTEM fonts (fontconfig); reading text uses bundled fonts.
next: real-app attempts on dev release build (/root/wt/dev, env /root/w/env.sh): xdotool type Hebrew into the search field under LANG=C.UTF-8 / C / he_IL.ISO-8859-8, log controller code units; fontconfig without Hebrew system fonts.
done: prbody/7084z-fix 612a0c3881019d6ae3320dc14d1294ff60369fde (2026-12-22T18:14:56Z)
