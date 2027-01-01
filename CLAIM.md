claim: 2027-01-01T00:26:58Z by worker 00-C
unit: rep8626 (#8626 missing words at start of Rabbenu Tam, #8662 missing books)
instructions: WORKER.md + FIX.md + notes/jan01.md section rep8626
heartbeat: 2027-01-01T00:30:06Z
finding 8626: not a display bug. assets/Acronyms.json key דס"ס (baseline, not in decisions.csv) has one meaning "דספק ספיקא"; "דסוף סוף" exists under דסו"ס and ס"ס. findAcronymMatches returns the exact key only; prefix split (0eb2eab43, #7668) runs only when nothing matches. 11,850 of 22,099 keys are prefix+another key -> showing both = maintainer decision. data add needs a human-approved row (merge.py).
next: check #8662 books in library v45 DB (/root/lib45/seforim.db), then prbody/rep8626-fix NOT READY
done: prbody/rep8626-fix c5928b8c3 (2027-01-01T00:33:22Z) NOT READY: 8626 data (Acronyms.json), 8662 toldot-gedolei-yisrael works
