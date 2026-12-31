claim: 2026-12-31T15:13:04Z worker 00-C
will do: speed32a perf (PDF) per notes/dec31.md speed31+speed32, notes/round29.md perf29
instructions: WORKER.md + notes/dec31.md speed31/speed32 + notes/round29.md perf29
wip: wip/fix-speed32a (none yet)
done so far: claimed
next: read rules, look at open PRs touching lib/pdf_book, set up flutter
heartbeat: 2026-12-31T15:14:05Z
wip: /home/user/m32 = upstream/dev 7c7efc06c + probe tooling from perf/action-probe-btn f1509e686 + measure31 quiet patch (not pushed yet)
done so far: open PRs touching lib/pdf_book: 8606 8584 8583 8577 8391 8337 8156 8072 8046 7528 6220 3036 (mostly pdf_book_screen.dart). setup_linux_probe_env.sh running
next: build profile, scenario with 300/1000 page PDFs (synthetic data)
heartbeat: 2026-12-31T15:19:07Z
wip: wip/fix-speed32a 022bf1f9f (tools only: probe f1509e686 + quiet patch + measure/make_pdf32.py + integration_test/action_probe/pdf32_test.dart + measure/pdfrx_count_hook.patch applied to pub-cache pdfrx_engine 0.10.9)
running: build profile + runs: source /opt/otzaria-probe-env.sh; python3 -I measure/make_pdf32.py 300|1000 /tmp/sc/pN.pdf; tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/pdf32_test.dart --cpu normal --data synthetic --runs 3 --out /tmp/w/ap/dev-normal.tsv

takeover: 2026-12-31T16:53:31Z from 7396a4a7c by worker 00-A (stale, no heartbeat 75+ min)
instructions: notes/round29.md perf29 + notes/dec31.md speed31/speed32
next: read history and continue
