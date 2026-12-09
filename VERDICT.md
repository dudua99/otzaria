NOT READY
DUPLICATE of #6604 (covered by 6604g) for example (b); NEEDS REPORT for example (a): the exact place in "חברותא על גיטין" (daf, and the first words of the skipped paragraph or the visible line) from report 6e584439.

Checked in library v42 (v42-20261206004418). The download matched the release manifest: archive sha256 bb7d91b3…, part-000 7491237e…, part-001 2f044e6c…. No app change, no branch, no PR.
(b) Berakhot 40b, between "ומן היין" and "ורבי יוחנן":
- In "חברותא על ברכות" (bookId 6794), line 3816 (id 5197264) "…חוץ מן הפת ומן היין," links to "ברכות, מ:, ב" (Gemara line 1878).
- Line 3817 (id 9924603) "שאם בירך עליהם ברכת שהכל לא יצא. משום שהפת והיין חשובים הם (1)." has no link, no link_coverage and no link_range.
- Line 3818 (id 5197266) "ורבי יוחנן אמר…" also links to "ברכות, מ:, ב".
- So this is a run of one unlinked line between two lines linked to the same Gemara line, the "sandwich" from #6604. Running the 6604g logic (measure-6604g.py, restricted to the book) classifies run [3817] as `extended`, so the patch in prbody/6604g-fix gives it the link (link_range from 3816). Nothing more is needed in the app or the library.
(a) Gittin, "a whole paragraph with no mention of the Gemara": the report does not say where, so I cannot point to the line.
- In "חברותא על גיטין" v42, 6604g covers 576 runs (748 lines).
- 1064 runs (1285 content lines) stay unlinked because their neighbours link to different Gemara lines. If the reporter's paragraph is one of these, 6604g does not cover it, and that is a different case (a paragraph that opens a new passage).
- 2 runs are at the edges of the book.
The skip comes from the data: the pane shows only linked lines. The app behaves correctly.
Files: ctx.py (prints the lines around a place, with links, coverage and range), m2.py (measure-6604g.py restricted to Berakhot and Gittin).
Recommendation: close (b) as a duplicate of #6604. For (a), get the exact place from the report and run `python3 ctx.py 'חברותא על גיטין' <from> <to>` on it.
