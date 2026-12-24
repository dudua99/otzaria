claim: fix-btn-reader
time: 2026-12-24T09:31:09Z
worker: 99-U8
what: btn-reader perf unit (notes/btn.md + notes/btn-areas.md section btn-reader + notes/round24.md)
instructions: WORKER.md, notes/round24.md, notes/btn.md, notes/btn-areas.md
wip: wip/fix-btn-reader (not yet)
done so far: -
next: setup probe + read code

update 2026-12-24T09:35:31Z:
done so far: probe env + library v44 + flutter 3.50.1 ready in container; scenario integration_test/action_probe/reader_test.dart (local, will be pushed to wip)
next: baseline run normal --count-builds (open text book / font bigger / nikud toggle / next chapter), then find waste by widget type
running: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/reader_test.dart --cpu normal --runs 2 --count-builds --out base-normal.tsv
heartbeat: 2026-12-24T09:50:32Z (loop)
