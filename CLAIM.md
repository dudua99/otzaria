claim lib7854
time: 2026-12-20T14:42:04Z
worker: 99-U9
instructions: WORKER.md + notes/lib7854.md (prepare only)
wip: wip/lib7854 (not yet)
next: get v44 library, count mixed chumash headings
heartbeat: 2026-12-20T14:45:43Z
done so far:
- v44 seforim.db (v44-20261218123905, source_commit 3850004d, sefaria_tag 2026-12-17_17-12-50085246524-1) scanned: mixed chumash level-1 headings in exactly 3 books 3263, 3401, 3414 (all Sefaria); 95 books level-1 plain, 3 level-1 "ספר X"
next: find where Sefaria schema heTitles become tocEntry in SeforimLibrary/generator/sefariasqlite; check Sefaria export for these 3 books; prepare patch
heartbeat: 2026-12-20T14:53:55Z
- source: Sefaria schema node heTitles (export 2026-12-17_17-12-50085246524-1, schemas/Divrei_David_on_Rashi.json etc.): Genesis 'בראשית', Exodus 'ספר שמות', ...
- fix (local /tmp/sl branch fix/chumash-heading-consistency-7854 on SeforimLibrary 3850004d): SefariaChumashNodeTitles.renames + hook in SefariaBookPayloadReader.processNode (level 1, heading only, heRef unchanged) + SefariaChumashNodeTitlesTest
- build note: JDK25 temurin from github releases; dl.google.com blocked → gradle init script redirect to maven.google.com
next: run tests (fail before/pass after), push wip patch, write BODY/VERDICT
heartbeat: 2026-12-20T15:05:55Z
wip: wip/lib7854 9d85b9d (SeforimLibrary-7854.patch = commit 972d97e7 on SL 3850004d; real-before/after.txt)
- tests: SefariaChumashNodeTitlesTest 3/3 + SefariaBookPayloadReaderTest 6/6 pass; without the hook 1 fails. Real export: only 8 <h2> heading lines change (3 books), line counts + heRefs identical. Whole export: rule touches exactly these 3 schemas of 6674.
- running: full :sefariasqlite:jvmTest (log /tmp/sl-full.log; local-only build tweak: android plugin/compose stubs removed because dl.google.com blocked)
next: full suite result, then BODY.md/VERDICT.md → prbody/lib7854-fix
done: prbody/lib7854-fix 7822de6 (2026-12-20T15:11:25Z)
