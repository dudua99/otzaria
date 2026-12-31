claim: speed8560
time: 2026-12-31T08:06:42Z
worker: 00-D
instructions: notes/pal30.md section new30g (+ FIX.md)
plan: measure search speed new engine on large library first

heartbeat: 2026-12-31T08:12:57Z
wip: wip/fix-speed8560 f5cffb2
done so far:
- probe on synthetic seforim library works (see NOTES.md on wip); 2000x100: first result 6-10 ms, counts 12-30 ms
- running: 15500 books x 300 lines (re-run: see NOTES.md)
next: big numbers, then user documents (personal books) and Dart-side split

heartbeat: 2026-12-31T08:20:04Z
- 15500x300 library only: first 9-16 ms, counts <=507 ms, Dart part <=20 ms (wip run-15500x300.txt)
- running: 15500x100 + 7319 user docs x 10 pages (P_USER=7319 P_PAGES=10)
next: user-doc numbers, segments, then report

heartbeat: 2026-12-31T08:28:11Z
- with 7319 user PDF docs: first 50-180 ms, counts up to 756 ms, UI stalls 24-82 ms; suspect UserHeadings._load (documents() of all docs per chunk, heading walk one FFI call per heading)
- running: 2000x100 + 3938 PDF + 3200 text books with headings, instrumented (wip instrumentation.patch)
next: quantify heading walk, then decide fix (candidate: UserHeadings)

heartbeat: 2026-12-31T08:35:03Z
- segments not the cause (24 vs 1 same); first page of searches hitting user PDFs waits 55-95 ms on userLineTexts (bookmarks) behind running search
next: idle vs busy userLineTexts check (running), then TABLE.tsv + BODY/VERDICT

done: prbody/speed8560-fix c69692d35 (NOT READY measurement; wip/fix-speed8560 @ 097bc03)
