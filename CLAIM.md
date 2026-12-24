claim: 2026-12-24T00:03:59Z worker 99-U1
work: 7955t per FIX.md + notes/7955t.md
wip: wip/fix-7955t (none yet)
instructions: FIX.md + notes/7955t.md
next: read notes, reproduce
heartbeat: 2026-12-24T00:09:15Z
done so far:
- branch fix/find-ref-numeral-location-7955 @756118f1e checked out; v44 DB downloaded (sha256 verified vs build_provenance.json)
- harness: copy of test/find_ref/find_ref_toc_batch_real_db_benchmark_test.dart setup, findRefs per query -> jsonl (not committed)
plan: rule = per book keep verified only if the shallowest matching TOC level has exactly 1 entry (source lines: exactly 1); cap shift by #verified instead of _relevanceCut split; drop Expando (skip verified when dev result empty)
next: dev vs round2 comparison on 178 queries running; implement rule
