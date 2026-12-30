claim: qa-sem5994
started: 2026-12-30T11:56:31Z
worker: 99-U7
instructions: QA.md + notes/pal30.md section sem5994 + prbody/sem5994-fix
wip: none yet
next: read prbody/sem5994-fix, review branch, own scenarios
heartbeat: 2026-12-30T11:58:54Z
wip: wip/qa-sem5994 (test/text_book/view/alt_toc_qa_test.dart, 4 own scenarios)
done so far:
- diff reviewed; own tests on branch: far child of far root (400x3), 5x far back/forth, arrow-down 120 past built rows, 1 root x 1000 kids: all pass (1 root x 1000 kids still builds 1001 tiles = remaining case, not a regression)
next: flutter test -j 2 test/text_book on branch and on ../base (dev bcaafd11b + new tests copied), then analyze/format, merge-tree vs dev
heartbeat: 2026-12-30T12:12:31Z branch suite test/text_book -j 2: +4193 ~1 -0 (incl. 4 QA tests); base running (/opt/run/qa_base.log); analyze/format clean; merge-tree clean vs dev 9d6985205e and PRs 8046/8156
done: prbody/sem5994-qa 59d0bab (2026-12-30T12:30:46Z)
done(update): prbody/sem5994-qa d0e77f4 extra checks of the queue line (2026-12-30T12:34:54Z)
