claim: qa-wincaret30
worker: 00-D
time: 2026-12-31T08:39:03Z
what: independent QA per QA.md of prbody/wincaret30-fix, branch feat/windows-system-caret-3012 @ 72a4d8303
instructions: QA.md + notes/pal30.md section qa3012b + prbody/wincaret30-fix
wip: wip/qa-wincaret30 (none yet)
done so far: -
next: setup flutter, read diff, tests base/branch
heartbeat: 2026-12-31T08:47:30Z (00-D)
wip: wip/qa-wincaret30 dd852f941 (also pushed to feat/windows-system-caret-3012)
done so far:
- finding 1: IME composition. Dart sent during composing (runner refuses, Move returns false) and remembered it; after the commit the caret did not move in Dart -> nothing sent, while the engine destroyed the caret (DestroyImeWindow) -> magnifier lost until next key. test 2c2aaa5e1 fails on 72a4d8303, fix dd852f941 (skip + do not remember while composing). 12/12.
next: fail-on-base check of the test file on dev, related tests branch vs dev, merge-tree vs dev + open PRs, QA.md item 8 answers, BODY/VERDICT
done: prbody/wincaret30-qa 1b6e44101 (READY, feat/windows-system-caret-3012 @ dd852f941) 2026-12-31T08:54:30Z (00-D)
