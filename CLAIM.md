claim fix-re8307s
time: 2026-12-29T10:51:10Z
worker: 99-U7
what: real shots before/after for fix/pdf-back-touch-targets-re8307 @ 5ce5ea96a (issue #8234), per REAL SHOTS NEEDED in prbody/re8307-qa BODY.md + notes/linuxshots/SHOTS.md
instructions: FIX.md step 8 + notes/new29b.md (Shots rows) + notes/linuxshots/SHOTS.md

progress 2026-12-29T10:53:01Z:
- BEFORE = upstream/dev 8a2758fb2; AFTER = local cherry-pick of 2f553ff46..5ce5ea96a (10 commits) onto it, clean.
- harness = shots_8234_test.dart from prbody/8234-shots (bar, arrow menu, split, narrow 264).
- env: tool/perf_probe/setup_linux_probe_env.sh + fetch_real_library.sh from perf/action-probe-btn (library v44), Flutter 3.50.1.
next: build BEFORE, run harness (normal + NARROW SHOT_W=264), then AFTER; push qa-shots/re8307s-real, prbody/re8307s-fix
heartbeat 2026-12-29T11:11:14Z: BEFORE (dev 8a2758fb2) wide run done (keep_before, clean: no indexing toast in the 2nd run). Running BEFORE narrow (NARROW=true SHOT_W=264). next: AFTER build (/root/work/after) wide + narrow, then push.
done: prbody/re8307s-fix b11c31f74c9ff0e355735bca0918a9151c108489 (2026-12-29T11:24:14Z)
