claim: fix-pdfext8505 2026-12-30T01:18:47Z
instructions: WORKER.md + FIX.md + notes/new29d.md section pdfext8505 + notes/in/8505.md
plan: scout menus of PDF books; if <=60 lines implement 'open in default reader' (desktop, real file only, not protected, respects external-link block) with tests
progress 2026-12-30T01:29:01Z
branch: feat/open-pdf-system-reader-8505 ba7fa086c (test 3c043379f + feature). wip/fix-pdfext8505 has an older draft (label renamed since: 'פתיחה בקורא PDF של המחשב' to avoid a catalog conflict with #8157 and to match 'פתיחה ברקע').
merge-tree: no new conflict with the 77 open PRs (3036 avoided by adding the entry at the menuBuilder call site).
running: flutter test -j 1 test/library/view test/pdf_book test/settings/l10n on branch (/tmp/f) and base (/tmp/base)
next: compare counts, write prbody/pdfext8505-fix (shots: real app needed? menu entry = visual -> REAL SHOTS NEEDED note)
heartbeat 2026-12-30T01:48:29Z: shots done qa-shots/8505-real 0d864247b; ui_lint/format clean; tests still running (branch ~1100, base ~1070)
done: prbody/pdfext8505-fix 6cdf63ae81e7629caaf66dbbe2dd5c0dd20bcc3d 2026-12-30T02:02:10Z
