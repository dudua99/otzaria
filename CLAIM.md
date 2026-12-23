claim: fix-8035d
time: 2026-12-23T14:26:47Z
worker: 99-U9
what: #8035 dragging the only tab of the main window drags the window (palmoni5 decision)
instructions: FIX.md + notes/new2312c.md section 8035d
wip: wip/fix-8035d
next: read strip/title bar drag code
---
2026-12-23T14:32:05Z progress
wip: wip/fix-8035d 1f4440e9f
done so far:
- test 9565b4068 (custom_title_bar_test group #8035: 1 fails on dev, 3 guard tests), fix 1f4440e9f (onPanStart on the lone tab of the primary window -> startDragging on first onPanUpdate)
next: real Linux check (build linux, drag the lone tab with xdotool), vertical column decision, related tests, merge-tree with feat/tab-drop-new-window-7119
---
2026-12-23T14:47:51Z done: prbody/8035d-fix c63fa4be7c94db4c165db26edd35e21a3930c5b6 (READY, branch feat/single-tab-drags-window-8035 @ d85375c05, shots qa-shots/8035-real 0c849d9bf)
