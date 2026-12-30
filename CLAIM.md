claim: qa-linkroute8507 (worker U10, routine 99-U10)
time: 2026-12-30T21:04:48Z
instructions: QA.md + notes/pal30.md sections qa3012b, linkroute8507, linkroute8507 numbers
heartbeat: 2026-12-30T21:17:40Z
done so far:
- rule (1) checked in SeforimLibrary ecc36f15: none of the 13 types is written by our code (otzariasqlite skips sefaria<->sefaria; fromString only).
- numbers vs SefariaExport 2026-12-17 (v44 input), script ~/an/cmp.py (not saved): per pair/type, ours <=2.6% under wide rule.
next: website patch apply+vitest, app tests branch vs base, write prbody/linkroute8507-qa
done: prbody/linkroute8507-qa 0a5a25a (2026-12-30T21:28:40Z)
