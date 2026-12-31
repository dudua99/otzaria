claim: fix-ttl8633
time: 2026-12-31T18:08:44Z
worker: 00-C
what: #8633 tab title on introductions in daf view (FIX.md + notes/dec31.md section ttl8633)
instructions: FIX.md + notes/dec31.md section ttl8633 (+ rules for the five issues of 31.12 18:15Z)
wip: wip/fix-ttl8633 fef5a18e1
done so far:
- root cause: TalmudDafIndexMap.labelForPage (80495f631) = "<toc heading> · <page stem>"; in Mikraot Gedolot the stem (יז, כ) reads as a verse; intro pages (א-טז) have no lines of the book -> bare stem
- library v45 at ~/lib45/seforim.db (download v45-20261229144852 parts 000/001, zstd)
next: real shots: BEFORE (dev 7c7efc06c) then AFTER (9a8949eb7), harness integration_test/shots_8633_test.dart (local), then prbody/ttl8633-fix
heartbeat: 2026-12-31T18:14:56Z
- test 26611f32f, fix 9a8949eb7 on branch fix/daf-title-introductions-8633 (wip/fix-ttl8633)
- real v45 check: Bereshit 804 pages + Shemot 735 pages, titleForPages bad=0 (scratch test kept in wip NOTES)
heartbeat: 2026-12-31T18:20:24Z
- tests branch 791/8/0 vs dev 786/8/0; analyze/format/ui_lint clean; merge-tree vs 77 open PRs: no new conflict
heartbeat: 2026-12-31T18:28:09Z (building linux app for shots)
- BEFORE shots done (dev: verse 2 -> 'פרק א · כ'; intro page טז keeps 'פרק א · יז' = title not sent for pages without book lines -> second fix commit fef5a18e1)
heartbeat: 2026-12-31T18:37:28Z (AFTER shots running)
done: prbody/ttl8633-fix 156be8f2b (branch fix/daf-title-introductions-8633 @ fef5a18e1, shots qa-shots/8633-real cf154d3e3, report prbody/ttl8633-shots) 2026-12-31T18:45:14Z
