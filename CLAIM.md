claim qa-key8555 by worker 00-D at 2026-12-31T08:36:47Z
what: independent QA per QA.md of prbody/key8555-fix (branch fix/plugin-typing-shortcuts-8555 @ 1663860d5)
instructions: QA.md + notes/pal30.md section new30e
wip: wip/qa-key8555 (none yet)
done so far:
next: setup, read fix, fail-on-base, review, related tests branch vs dev
done: fail-on-base: new test file on dev lib 40 pass / 3 fail; branch 43/43 (needs libgtk-3-dev for native assets)
next: real Chromium harness: iframe, shadow DOM, repeat, Hebrew layout; related suites branch vs dev
heartbeat: 2026-12-31T08:45:23Z
done: real Chromium (Playwright, CDP trusted keys, incl. Hebrew layout key 'ד' code KeyS, autoRepeat): dev fires new-search/close-tab/restore on s/w/Shift+T in input/textarea/contenteditable/search/number/open shadow; branch none; all other 120 rows identical (Ctrl/F11/Ctrl+Tab still forward; closed shadow + iframe unchanged)
next: related suites running: flutter test -j 1 $(cat /home/user/files.txt) in /home/user/otzaria (qa) and /home/user/base (dev)
heartbeat: 2026-12-31T08:46:50Z
done: prbody/key8555-qa b08e2580e (READY, no extra commits; branch fix/plugin-typing-shortcuts-8555 @ 1663860d5)
heartbeat: 2026-12-31T08:51:57Z
