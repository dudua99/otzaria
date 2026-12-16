2026-12-16T18:23:28Z worker 00-B: fix 4394d5 per FIX.md + notes/4394d5.md (fast-forward on feat/commentary-marker-tiers-4394-b)
wip: wip/fix-4394d5 (none yet)
instructions: FIX.md + notes/4394d5.md + notes/4394d4.md
done so far: claim
next: fetch PR head, read mapping, write failing test from v42 data
2026-12-16T18:32:52Z heartbeat: v42 (v42-20261206004418) DB at /root/lib42; Flutter 3.50.1. Findings: hashed fallback gives YD חוו"ד חדושים=כרתי (idx28 S[]b), חוו"ד ביאורים=גר"א (idx30 S{}); Tur ב"י=דרכי משה=פרישה (idx28). Fix = explicit entries in kLinkAnchorCommentatorVariants.
next: global per-line collision scan (all base books), failing test, fix
2026-12-16T18:38:05Z heartbeat: wip/fix-4394d5 @ 33b5a2bca — test 867f723dc (fails on d0783cf44) + fix (explicit table entries). Global v42 scan: dev 7244 colliding lines, PR head 2552, fix 0.
next: related tests branch vs base, analyze, format, ui_lint, merge-tree vs open PRs, real shots YD 91:1 + 127:1 light/dark, BODY/VERDICT
heartbeat: 2026-12-16T19:03:21Z (loop) — running unit tests / real-app shots build (re-run: notes in CLAIM.md)
2026-12-16T19:12:24Z heartbeat: branch related suite (test/book_common test/widgets/smart_text test/text_book test/printing, -j 1): +5436 ~1 -0. Base (d0783cf44) still running. Real-app shots: BEFORE run started (/root/run_shots.sh before; test = prbody/4394d4-fix REPORT test adapted: yd_91 idx858, yd_127 idx1253, tur_oc_1 idx13, dark yd).
next: AFTER run (restore lib file from HEAD), qa-shots/4394d5-real, BODY/VERDICT
heartbeat: 2026-12-16T19:18:26Z (loop) — running unit tests / real-app shots build (re-run: notes in CLAIM.md)
2026-12-16T19:23:14Z done: prbody/4394d5-fix 7e99724eb406e01859dfe3072eb6a333d1b22e94 (branch feat/commentary-marker-tiers-4394-b @ 33b5a2bca, shots qa-shots/4394d5-real 7eafc28ed)
