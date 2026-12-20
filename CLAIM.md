claim: fix-7883
time: 2026-12-20T14:11:47Z
worker: 99-U8
instructions: FIX.md + notes/7883.md
next: reproduce disabled pinned plugin in nav rail / new-tab / tool catalog
heartbeat: 2026-12-20T14:16:59Z
done so far: audited nav rail (pluginsPinnedToNavRail filters enabled since 2df41a0be), tool catalog, new-tab owner SQL (enabled=1), startup contributions, declarative host, background host, text reader — all filter enabled on dev and on tag 0.9.98.3.
next: write a bloc-level repro test (pinned + new-tab + startup) disable -> check, + fresh bloc (restart)
done: prbody/7883-fix 6c0d533e4 (NOT READY, not reproducible; test on wip/fix-7883 78dff2114)
