claim fix-lib8094
2026-12-23T15:53:20Z worker 99-U8: per notes/lib8094.md -> prbody/lib8094-fix
instructions: FIX.md + notes/lib8094.md
wip: wip/fix-lib8094 (none yet)
next: read notes, inspect library data
2026-12-23T15:58:24Z progress:
- v44: Onkelos (5 books) already has Parasha level-1 aliyot; dev code (loadInlineSectionMarksForTesting) injects 84/77/70/70/77 aliyot in Onkelos = already works on dev+v44. "מקרא" = the Chumash (fixed on dev #7144, reporter on 0.9.98).
- found data bug: Chumash דברים / וזאת הברכה has only ראשון+שביעי (also v42). Cause: Sefaria Deuteronomy.json refs 1-6 use en dash (33:8–12); citationRangeStart splits only on "-" -> chapter fallback 33:1 already used -> skipped. Only 6 refs in the whole Sefaria export (6674 schemas) have an en dash.
- SL branch fix/alt-toc-en-dash-aliyot-8094 in /home/user/sl (local), test SefariaAltTocEnDashRangeTest; gradle running (JDK25 /home/user/jdk25, mirror init script)
next: fail-before/pass-after, patch, BODY/VERDICT
2026-12-23T16:07:57Z heartbeat: SL test 7051d9c fails on base (only ראשון,שביעי), fix e1fe987 passes; full :sefariasqlite:jvmTest running (/home/user/runsl.sh /home/user/slbranch.log ...), base next.
2026-12-23T16:17:00Z done: prbody/lib8094-fix 8ec62d6 (READY LIBRARY patch, SL test e1bf655 + fix c0d8a00 vs 58f3b91)
