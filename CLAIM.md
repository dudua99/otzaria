claim: fix-btn-readerB2
time: 2026-12-24T20:59:40Z
worker: 99-U1
instructions: WORKER.md + notes/btn-readerB2.md + notes/round24.md + notes/btn.md section 0
next: copy prbody/btn-readerB-fix ledgers, read text_book_screen.dart from 1600
heartbeat: 2026-12-24T21:00:48Z
wip: wip/fix-btn-readerB2 (scenario wipfiles/readerb2_test.dart; ledgers copied from prbody/btn-readerB-fix)
env: /root/w4 = upstream/dev 52d0fafb1 + merge of #8205 (local), probe from perf/action-probe-btn 86f7a0766 (uncommitted)
done so far:
- scenario: commentators submenu, links submenu, display panel open, display panel punctuation (book settled first)
next: weak --count-builds 1 launch (running: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/readerb2_test.dart --cpu weak --runs 1 --warm 2 --count-builds --out rb2-weak-1.tsv); read text_book_screen.dart from 1600
