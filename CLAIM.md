claim: qa-8051q
time: 2026-12-23T14:48:12Z
worker: 99-U9
what: independent QA of 8051f (#8051 focus in search/find-ref dialog)
instructions: QA.md + notes/8051q.md
wip: none yet
next: read notes/8051q.md, prbody/8051f-fix
heartbeat: 2026-12-23T14:52:10Z
done so far:
- branch fix/search-dialog-focus-8051 @ 16f1d9b97 checked out as qa-8051; new test 4/4 on branch; on dev the 2 Flutter-side tests fail (hook stripped), hook test does not compile on dev
- per-window FocusRepository (Expando per AppWindowKeys) -> no cross-window blocking; GetFocus is thread-local -> reclaim cannot steal from other apps
next: real-path widget test (FindRefDialog over a reader: Esc / open result returns focus to the book), suites test/core test/find_ref test/search test/tabs test/plugins/services branch vs base
heartbeat: 2026-12-23T14:59:36Z suites running (/tmp/w/run2.sh branch+base); probe with real dialog route OK; analyze/format/ui_lint clean; merge-tree clean
heartbeat: 2026-12-23T15:13:44Z suites ~4800/7800
done: prbody/8051q-qa 43f177e423d143fa8134cfaf62b41f27465bcb60 (READY, no new commits on fix/search-dialog-focus-8051) 2026-12-23T15:20:08Z
