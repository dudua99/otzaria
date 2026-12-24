# size-growth — the installed library is 468 MB (10.5%) bigger than the same version downloaded fresh (owner, 24.12)

notes/size.md is binding, above all QUALITY FIRST. Also: no heavy work in the background on weak computers, no new settings.

## Measured by the coordinator (24.12, two installed copies of v44 that got there by weekly patches, read-only)
- installed: 4,909,400,064 B = 299,646 pages of 16384, 2,169 of them free. Fresh v44 download: 4,441,571,328 B = 271,092 pages.
- Same version, same rows. The difference sits INSIDE the pages of the indexes: leaves of the touched indexes are 15–24% empty (page splits of random inserts), against about 0–4% in the fresh file. Overflow/free pages are only a small part.
- Growth in MB, installed minus fresh: idx_link_source_targetorder +27.9, idx_line_book_index +25.8, idx_link_type_source_line +24.1, line_ref +23.3, idx_link_type_target_line +20.9, idx_linetoc_toc +19.1, line +18.7, idx_link_target_line +18.2, idx_link_target_book +17.4, link +16.4, idx_link_source_book +16.2, sqlite_autoindex_link_anchor_1 +13.2, line_content +11.6, line_dh +10.1, …
- otzaria_library_updater @90067a37 has no VACUUM/REINDEX/compaction at all (grep in lib/), so it can only grow. The number of patches these copies went through is not known.
- Page walker that needs no dbstat and reads only interior pages (6 s): scripts/size-growth-walk.py here (arguments: the DB; it wants v44.txt = prbody/size-db-fix:dbstat-v44.txt beside it).

## Questions, in this order (numbers on the full files only)
1. How much does ONE weekly patch add? Fresh full v43 (or the oldest full release that still exists) → apply the published patches with the updater's own code → pages per b-tree after each one, against the fresh file of the same version. Extrapolate honestly: does it level off (a random b-tree settles near 69% full) or keep growing?
2. Root cause. How the patch is applied: order of the rows (by the primary key of the table, by the order of the patch, random?), delete + insert against update, `INSERT OR REPLACE`. Which rows really change each week: are there tables where most changed rows are the same content under a new id (link.id, tocEntry.id, line.id)? If so the patch itself is bigger than it has to be → also a download saving. SeforimLibrary PatchDbProducer.kt, the updater's apply code.
3. The cheapest fix AT THE SOURCE that keeps the file tight without extra work for the user, e.g. sorted application, fewer rewritten rows. Measure: pages after, time of the whole apply on one core, journal size, peak memory.
4. Only what 3 cannot do: a compaction step. Compare
   - `REINDEX` of the few worst indexes inside the same transaction/step of the update (the file does not shrink, but the freed pages feed the next patches, so it stops growing);
   - `VACUUM INTO` a new file + atomic swap (needs 4.4 GB free, writes 4.4 GB). Price on `weak` (one core at 40%, HDD about 100 MB/s): minutes, MB written.
   When: only as part of an update that is already running and only above a threshold (e.g. > 8% empty). NEVER as a hidden job at startup or while somebody reads. A step that makes the weekly update noticeably longer on a weak computer is rejected; say how long each option takes.
5. Same question for the two other data sets, numbers only: (a) the search index after several weekly updates against a fresh one (deleted documents, unmerged segments); (b) the vectors after deltas (deleted codes that stay in the lists, superseded files that are not removed). And: are there leftovers that nobody deletes – old archives, parts, `.bak`, temp DBs, an old index folder after an engine change, superseded vector files or models? List every file the app can leave behind with the code line that should delete it.
6. Is a tight file also faster? The reader's queries (commentary list, TOC, a page of lines) cold and warm on installed-like against fresh.

## Safety
- The content must be identical: hash per table before/after, and the updater's own logical hash must accept the compacted file so that the NEXT patch still applies. Prove it by applying the next patch on top.
- A cut in the middle (process killed, disk full, antivirus lock on Windows) must leave a working library.
- Other programs read the same file while the app is open (Zayit, Kitvei HaKodesh).
- No PR, no comments, no workflow runs in Otzaria repositories. The weekly pipeline's order and time belong to another session: only patches of content/apply code.
Result: prbody/size-growth-fix with VERDICT.md, tables, scripts; patches for otzaria_library_updater / SeforimLibrary as PATCH-<repo>.diff with base SHA + Hebrew BODY; a decision that needs a maintainer → QUESTION.md (Hebrew, one short question).
Save as you go: push every measurement as soon as you have it.

## OWNER'S DECISION 24.12 16:15: implement it, do not stop at numbers
"Section 1 together with the two steps of the library can save about 650 MB on disk without touching the content: implement." So the result of this unit is working code, ready for PRs, not a scout report:
- the fix at the source (3) if it holds the file tight, AND a way for the copies that are already swollen to shrink (4), under all the rules above (inside an update that is running anyway, over a threshold, enough free space checked first, safe to cut in the middle, never in the background, no noticeable wait added on a weak computer; if a full compaction is too long for a weak computer say so with numbers and give the REINDEX variant).
- The other two steps are not yours: SeforimLibrary#322 (three duplicate indexes) is open; `WITHOUT ROWID` for link_anchor, link_range, link_coverage, line_alt_toc is being written by the coordinator as a separate SeforimLibrary PR. It rebuilds four tables once on the user's device → plan the compaction so that one run covers the pages which that rebuild and #322 free.
- Which repositories: otzaria_library_updater (apply/compaction), SeforimLibrary (patch producer), the app only if the progress screen needs a phase.
