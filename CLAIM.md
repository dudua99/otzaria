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
heartbeat: 2026-12-24T00:22:46Z
wip: wip/fix-7955t 5a8064282 (test f5e56b750 + fix 5a8064282 on top of 756118f1e)
done so far:
- rule: single source line, else single shallowest TOC entry; 178-query v44 compare vs dev 4badfe05e: 30 changed, 0 lost, all 10 reporter cases first
- cap: grows by number of NEW verified rows (addedResults); Expando replaced by caller adding located rows before truncated completions (dev empty case: באר שבע ע / חלקת מחוקק ע / זמרת הארץ ל)
next: merge with current upstream/dev? (branch base 4badfe05e; dev now ff49c79f1) compare vs dev+#8068+#8106; 90 test files -j1 branch vs base; analyze/format/ui_lint; merge-tree; BODY/VERDICT
heartbeat: 2026-12-24T00:38:47Z (loop: 90-file suites branch+base running)
done: prbody/7955t-fix c6330fc (READY; fix/find-ref-numeral-location-7955 @ 79278c781) 2026-12-24T00:43:22Z
