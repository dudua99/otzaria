claim: 2026-12-29T05:36Z worker 00-D
instructions: FIX.md + notes/new29.md (section 8425 + 8426, bio29)
wip: wip/fix-bio29 67d139c39
done so far:
- data counted in release v0.6.1 biographies-app.json.gz (7748 sources): wikidata no title 3095 (URL shown), wikipedia title 3107 (279 = person name), toldot_tannaim 1026, segron no title 518 (URL), app_report 2
- test test/tools/biography_sources_label_test.dart: 2 fail on dev (d9dda9cdb)
- fix 67d139c39: creditName resolved in codec, card label = credit name (+ ': title' when the same credit repeats)
next: related tests branch vs base, ui_lint, merge-tree vs open PRs, real-app shots, prbody
heartbeat: 2026-12-29T05:42:48Z
done: prbody/bio29-fix c46fa4b33 (branch fix/biography-source-label-bio29 @ 67d139c39, shots qa-shots/bio29-real @ bbebfd800) 2026-12-29T05:55:17Z
