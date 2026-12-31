claim qa-pdf8565
claimed: 2026-12-31T19:06:38Z by worker 00-E
will do: independent QA per QA.md of prbody/pdf8565-fix2, branch fix/personal-pdf-same-name-8565 @ 5a59050bf
instructions: QA.md + notes/dec31.md section pdf8565
next: read verdict/body/diff
heartbeat: 2026-12-31T19:08:45Z
- 11 new tests fail on dev, pass on branch (checked)
- review: versions.csv path separate; official PDFs = talmud-pdf only (allowed off-shelf); hebrewbooks = display copy; fromJson keeps id/categoryId/categoryPath
running: flutter test -j 1 on 225 files (test files with getCompanion*/PdfBook( ) branch: /tmp/pdf_branch.log; then base
next: merge-tree vs PR heads, own scenarios, verdict
heartbeat: 2026-12-31T19:25:34Z (branch suite at ~2040, 2 helper files w/o main fail to load = not tests)
