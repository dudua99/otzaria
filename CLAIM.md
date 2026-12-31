claim: fix-verify32b by worker 00-A at 2026-12-31T15:30Z
instructions: WORKER.md + notes/dec31.md section verify32 + FIX.md
wip: wip/fix-verify32b (none yet)
heartbeat: 2026-12-31T15:27:19Z
done so far:
- list: open issues, no open PR mentions, not WAIT-* in QUEUE, no crash/hang/a11y/linker/1.1.0/suggestion-only labels: 43; upper half = 22 (8333..8626), saved list in this file below
- earlier results read (prbody 8333a 8351 8353 8360 8367b 8371 8380 8401b 8429 width8544 lib8575 speed8560 8412 8373); merged on dev: 8333 (#8349), 8401 (#8438), 8403 (#8439), 8412 (#8461), 8429 (#8444)
- 8626 still happens: assets/Acronyms.json 'דס"ס' has only 'דספק ספיקא'; prefix fallback (0eb2eab43 #7668) runs only when no exact match, so ד+ס"ס 'סוף סוף' never shows
next: run tests of merged fixes (8333 8401 8403 8412 8429) on dev, write lists, push prbody/verify32b-fix (no branch: 8626 data needs a human reviewer in decisions.csv)
issues: 8333 8351 8352 8353 8355 8366 8367 8370 8371 8377 8380 8401 8403 8412 8414 8429 8544 8558 8560 8575 8608 8626
- dev 7c7efc06c reruns: 8353 matrix (wip/fix-8353) same: 0 handles after doubletap+drag / pen drag; 8371 roundtrip (wip/fix-8371) same: merge import 0 settings; 8351 FACTCHECK (prbody/8351-fix) same: pinch over commentary -> UpdateFontSize of main text; 8544 probes (wip/fix-width8544) 16/16, no jump; 8626 probe: findAcronymMatches('דס"ס') = only 'דספק ספיקא'
done: prbody/verify32b-fix 7e5c2e8 (2026-12-31T15:29:49Z)
