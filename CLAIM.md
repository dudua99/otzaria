claim qa-7986
worker: 99-U7
started: 2026-12-22T06:40:57Z
instructions: QA.md + prbody/7986-fix + issue #7986
done so far:
- claimed
next: review diff, fail-on-base, suites, real shots with mixed-size PDF
heartbeat: 2026-12-22T06:45:05Z
- fail-on-base: book_view_mixed_sizes_test dev 0/5, book_view_layout_scale_test (updated) dev 7/8; branch 13/13
- scale test history: expectation from ypl 0bbd5d43f (doc width = max page.right); 300+6+700 keeps that intent
running: suites (t86 list) on ../q86 and ../base-dev
next: harness for mixed-size PDF (PdfBook(path), SetLayoutMode bookView/bookViewNoCover via context.read<PdfBookBloc>), shots before/after
heartbeat: 2026-12-22T07:00:07Z (loop)
heartbeat: 2026-12-22T07:01:35Z
- real app done: qa-shots/7986-real @ eab9615dc (before dev / after 54ee5282d, mixed_sizes.pdf + harness inside). before gaps -169/428/-241/181, after 6.0 all rows, spine x 842..848
- analyze/format clean, ui_lint 0 new, no new conflicts vs 36 open PRs
- draft BODY in /tmp/w/pb86 (local)
running: suites t86 (139 files) branch vs dev, ~half done
next: counts into BODY, VERDICT, push prbody/7986-qa
done: prbody/7986-qa 16a28872288947de0ed509644fbb7f2619921c09 (READY; branch unchanged 54ee5282d; shots qa-shots/7986-real eab9615dc) 2026-12-22T07:08:06Z
