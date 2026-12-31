claim: fix-ttl8633
time: 2026-12-31T18:08:44Z
worker: 00-C
what: #8633 tab title on introductions in daf view (FIX.md + notes/dec31.md section ttl8633)
instructions: FIX.md + notes/dec31.md section ttl8633 (+ rules for the five issues of 31.12 18:15Z)
wip: wip/fix-ttl8633 9a8949eb7
done so far:
- root cause: TalmudDafIndexMap.labelForPage (80495f631) = "<toc heading> · <page stem>"; in Mikraot Gedolot the stem (יז, כ) reads as a verse; intro pages (א-טז) have no lines of the book -> bare stem
- library v45 at ~/lib45/seforim.db (download v45-20261229144852 parts 000/001, zstd)
next: related tests branch vs base (test/tzurat_hadaf + text_tab_fixed_page_mode + plugin_bridge_reader_fixed_page), analyze/format/ui_lint, merge-tree, real shots
heartbeat: 2026-12-31T18:14:56Z
- test 26611f32f, fix 9a8949eb7 on branch fix/daf-title-introductions-8633 (wip/fix-ttl8633)
- real v45 check: Bereshit 804 pages + Shemot 735 pages, titleForPages bad=0 (scratch test kept in wip NOTES)
heartbeat: 2026-12-31T18:20:24Z
