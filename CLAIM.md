claimed: 2026-12-31T19:17:58Z by worker 00-A
will do: fix #8643 per FIX.md + notes/dec31.md section sync8643 (+ rules 18:15Z / 19:20Z)
instructions: FIX.md + notes/dec31.md sync8643
wip: (none yet)
next: read issue, get library v45 Peri Megadim + SA, reproduce
heartbeat: 2026-12-31T19:20:44Z
wip: wip/fix-sync8643 (measure.py)
done so far: v45 at ~/lib45 (pre-release v45-20261229144852 schema8, sha ok). Data: SA->MZ SUPER_COMMENTARY prov2 3188 links, SA->AA 6316; Taz->MZ / MA->AA COMMENTARY prov2. measure.py: MZ lead: dev right seif 1060/3183, via SA 2784 (399 no AA on that seif); AA lead: dev 1060/6316, via SA 4374 (1942 none). 0fd1190d9 chose headings because older library had no SA links.
plan: PMG pair -> base links with alternates (Taz/MA + SA), fallback siman only, stay if companion already in that siman
next: failing test, fix in companion_books.dart + companion_book_sync.dart
heartbeat: 2026-12-31T19:25:53Z
wip: wip/fix-sync8643-code @ 2129e05cb (test 68a06bb03 + fix)
done so far: failing test (Expected 8 Actual 3 on dev); fix: pair -> _kCompanionsWithAlternateBaseLinks, syncsByHeadings only Torat HaBayit, fallsBackToSiman + sameSimanLine(simanOnly); companion tests 80/0; real-DB sibling check v45: 3748 ok, 1 diff (SA 1215 -> MZ 2579 stored as COMMENTARY, valid)
next: related tests branch vs dev, flutter analyze, ui_lint, merge-tree, prbody
done: prbody/sync8643-fix ebf6271 (READY, fix/companion-peri-megadim-8643 @ 2129e05cb)
