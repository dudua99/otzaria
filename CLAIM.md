claim: fix-verify32b by worker 00-A at 2026-12-31T15:30Z
instructions: WORKER.md + notes/dec31.md section verify32 + FIX.md
wip: wip/fix-verify32b (none yet)
heartbeat: 2026-12-31T15:15:09Z
done so far:
- list: open issues, no open PR mentions, not WAIT-* in QUEUE, no crash/hang/a11y/linker/1.1.0/suggestion-only labels: 43; upper half = 22 (8333..8626), saved list in this file below
- earlier results read (prbody 8333a 8351 8353 8360 8367b 8371 8380 8401b 8429 width8544 lib8575 speed8560 8412 8373); merged on dev: 8333 (#8349), 8401 (#8438), 8403 (#8439), 8412 (#8461), 8429 (#8444)
- 8626 still happens: assets/Acronyms.json 'דס"ס' has only 'דספק ספיקא'; prefix fallback (0eb2eab43 #7668) runs only when no exact match, so ד+ס"ס 'סוף סוף' never shows
next: branch fix/acronym-dass-sof-sof-8626 (test first, add meaning), then write lists, prbody/verify32b-fix
issues: 8333 8351 8352 8353 8355 8366 8367 8370 8371 8377 8380 8401 8403 8412 8414 8429 8544 8558 8560 8575 8608 8626
