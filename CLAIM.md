claim: qa-btn-search3
worker: 99-U8 (run 24.12 18:01Z)
time: 2026-12-24T18:01:54Z
what: independent QA of btn-search3 (indexing threads at lower priority), real build of patched engine into the app
instructions: notes/btn-search3-qa.md + notes/round24.md + notes/btn.md + QA.md
wip: wip/qa-btn-search3 (none yet)
done so far: -
next: read prbody/btn-search3-fix, install Rust+Flutter, build patched engine
heartbeat: 2026-12-24T18:04:48Z wip/qa-btn-search3 14a06d1: review notes. Running: setup_linux_probe_env.sh, engine cargo test --all-targets (patched, tantivy path override). next: fetch library (needs zstd), build app twice (base e5b040a+comment vs patched) via dependency_overrides path, /proc nice proof, measurements.
heartbeat: 2026-12-24T18:12:44Z wip ebe289a: engine full tests pass (1274/0/42); win/mac tests written. Running: app profile build /home/user/s3 (patched engine via dependency_overrides path), checks.sh (fmt/clippy/tantivy tests). next: base build s3b, /proc nice proof, interleaved B/P runs (qa3_test.dart = scroll + open book + find-ref + search submit while indexing).
heartbeat: 2026-12-24T18:21:38Z patched app built (/home/user/s3, engine from /tmp/w/se path override + tantivy git file pin); base app s3b (e5b040a source build) building. fmt/clippy engine clean. next: /proc nice proof, interleaved series /tmp/w/bin/series.sh (1 core -1 quota 5+5, weak 40000 4+4), idle 300 s 1+1, index equality qa_index_equality.rs.
heartbeat: 2026-12-24T18:29:32Z wip 515711f: FINDING nice-19 raise (correction applied); /proc proof OK. Rebuilding both apps with qa3_test (search results action). next: series 1core 5+5 then weak 4+4: /tmp/w/bin/series.sh /tmp/w/m1 -1 5 ; /tmp/w/bin/series.sh /tmp/w/mw 40000 4
heartbeat: 2026-12-24T18:43:58Z index equality 2000 books: identical. Running series 1 core 5+5 (/tmp/w/bin/series.sh /tmp/w/m1 -1 5). next: weak 4+4, idle 300s 1+1, inversion harness (qa_inversion in tests/qa_index_equality.rs), tantivy tests, cross checks, VERDICT.
heartbeat: 2026-12-24T19:02:12Z series m1 running (5/10). FINDING 2: tantivy patch fails tantivy CI nightly fmt (index_writer.rs test) -> fixed in wip PATCH-tantivy.diff.
heartbeat: 2026-12-24T19:14:32Z m1 8/10; chain.sh queued: weak 4+4 (/tmp/w/mw) then idle 300s (/tmp/w/mi).
heartbeat: 2026-12-24T19:25:50Z m1 done (wip m1/); weak series 4+4 running /tmp/w/mw; then idle 300s 1+1 (chain2.sh, /tmp/w/mi); then rust harness qa_search_load/qa_inversion B vs P under taskset -c 0, tantivy tests, cross checks.
heartbeat: 2026-12-24T19:39:34Z weak series 3/8
heartbeat: 2026-12-24T19:50:58Z weak series 6/8
heartbeat: 2026-12-24T20:06:08Z weak done (wip mw/); idle pair running /tmp/w/mi
done: prbody/btn-search3-qa c25818a (2026-12-24T20:28:07Z) NOT READY: priority inversion (search during commit 19.0 s vs 3.1 s at UI 100% on one core); corrections nice-19 + nightly fmt applied in PATCH files.
