claim fix-8393
started: 2026-12-28T11:53Z
worker: 00-A
instructions: FIX.md + notes/new28.md section 8393
wip: wip/fix-8393 (none yet)
heartbeat: 2026-12-28T11:57:12Z
done so far:
- root cause: Sefaria types Maharsha(Chidushei Halachot on X)<->Tosafot on X rows 'commentary' (6,456 same-tractate) but both are dependants of X only;
  orientation then needs SefariaLinkDensityChaining (ratio lc(D,Tos)/lc(D,X) >= 0.8). It passes exactly in the 9 tractates (BB .96 BK .90 Ber .81 Git .89 Mak .84 Ket .99 Pes .800 Kid .81 Shev .97)
  and fails in the 19 (Shabbat 724/906=.799 ...) -> resolveDirectionalConnectionTypesForMeta step 5 -> OTHER.
- data: Sefaria export 2026-12-17_17-12-50085246524-1 (= v44 sefaria_tag), links_by_book.csv
next: sample 40 OTHER rows by text; decide base_text_corrections.tsv vs rule; same table for Rashash/Chokhmat Shlomo/Penei Yehoshua/Gilyon HaShas/Maharam Schiff
