claim: fix-8412s
time: 2026-12-29T11:18:05Z
worker: 99-U1
what: REAL SHOTS before/after for feat/select-opened-segment-8412 @ f7ae3a180, update prbody/8412-qa BODY
instructions: notes/new29b.md (Shots rows) + notes/linuxshots/SHOTS.md
next: read prbody/8412-qa BODY REAL SHOTS NEEDED, build linux app

## progress 2026-12-29T11:20:18Z
instructions: notes/new29b.md Shots rows + notes/linuxshots/SHOTS.md; env via tool/perf_probe/setup_linux_probe_env.sh + fetch_real_library.sh (branch perf/action-probe-btn)
done so far: env setup ok; library v44 downloading; AFTER = local cherry-pick 31a4c3d88 f7ae3a180 on dev 8a2758fb2 -> 3b533191c (clean)
harness: integration_test/shots_8412_test.dart (local; to be saved in prbody/8412s-fix)
next: build linux, run before/after, push qa-shots/8412-real, prbody/8412s-fix

## progress 2026-12-29T12:20:04Z
done so far: before/after captured (index 41 of ברכות; line 40 has Rashi only as REFERENCE so pane empty there - data, not bug). AFTER selectedIndex=47/46, BEFORE null. re-running both with pane logging.
next: push qa-shots/8412-real + prbody/8412s-fix
done: prbody/8412s-fix dba0e9745 (2026-12-29T12:24:31Z)
