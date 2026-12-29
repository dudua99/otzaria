claim fix-perf29-reg
UTC: 2026-12-29T13:32:01Z
worker: U10
instructions: notes/round29.md (perf29 rules + perf29-reg) + notes/round24.md + notes/btn.md 7-12
plan: start with find-ref letter-by-letter (30 real queries, v44, real worker): 0.9.98.3+809 (f6921637a) vs upstream/dev; count lookups/statements per letter
wip: wip/fix-perf29-reg c628709 (perf29-reg/FINDINGS.md)
done so far:
- find-ref letter by letter, v44, real worker: no regression since 27.12 (e34af2750 8.75-9.2s vs dev 8.55s, 398 prefixes); open #8385+#8437 8.26s
- release 0.9.98.3 does not compile with Flutter 3.50.1 (needs its patched SDK)
next: see perf29-reg/FINDINGS.md "next" (SDK of 0.9.98.3 or baseline e34af2750; Linux profile scenarios)
interrupted: run time limit of worker U10 (2026-12-29T13:42:12Z); take over freely
resumed: 2026-12-29T13:42:18Z same worker, continuing (ignore interrupted above)
heartbeat: 2026-12-29T13:59:17Z bisect find-ref typing: rel 5.45s, Dec2 cb75f8faa 7.09, Dec11 8.18, Dec16 8.10, dev 8.55 (sum of medians, 398 prefixes)
heartbeat: 2026-12-29T14:18:49Z Oct18 66297e22f 4.81s; #6471 862228e35 +16% (7.26->8.43, 2 runs each)
wip: wip/fix-perf29-reg 42c3147 (perf29-reg/FINDINGS.md: table, scripts, raw TSVs)
done so far:
- find-ref typing: release 0.9.98.3 5.45s -> dev 8.55s (+57%), creep Nov-Dec; #6471 +16% repeatable; SDK upgrade 0; since 27.12 none
next: FINDINGS.md "next" 1-3 (per-stage counters to find the grown stage; other scenarios not started)
interrupted: 2026-12-29T14:33:37Z worker U10 run time limit; take over freely
