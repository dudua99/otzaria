claim: btn-reader3 perf
time: 2026-12-24T12:49:10Z
worker: 99-U8
instructions: notes/btn-reader3.md + notes/round24.md + notes/btn.md (sec 0, 11) + notes/btn-reader2.md
wip: wip/fix-btn-reader3 (none yet)
done so far: -
next: read notes, set up flutter + harness
heartbeat: 2026-12-24T12:54:52Z
wip: wip/fix-btn-reader3 86fe205fe (r3-local/: scroll scenario reader3_scroll_test.dart + instr.patch = local r3Counters in combined_book_screen.dart)
done so far:
- env: setup_linux_probe_env OK, flutter 3.50.1 in /opt/flutter, real library v44 + index fetched, app worktree on perf/reader-late-passes-btn-reader2 + probe files copied untracked
next: build+run instrumented scroll probe (normal, 1 launch) to measure waste: run_action_probe.sh --scenario integration_test/action_probe/reader3_scroll_test.dart --cpu normal --runs 1 --count-builds
heartbeat: 2026-12-24T13:09:54Z (loop)
