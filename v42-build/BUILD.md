# lib6805v2 — what the fix changes in the DB (v42 inputs)

Inputs: the exact v42 release inputs from `build_provenance.json` of `v42-20261206004418`, all sha256-verified:
Sefaria export `2026-12-03_21-57-47190368917-1` (archive 5c25f3a8…0ab85, release_metadata f8eb2efd…1297),
otzaria-library `library-links-47200015684-1-e6ac6040496f` (`otzaria_latest.zip` e06d8480…ac78),
ForDB `fordb-sha256-dc785f0a…d9b8`. Allocator seeded with the v42 `seforim.db.buildstate.zst` (e0d7e1ce…d01a) on both sides.

Trees: **v1** = SeforimLibrary main `082beb37` (no fix). **v2** = `082beb37` + my local 2-commit version of the fix; its production code is byte-identical to `fix-6805-v2.patch` except a comment (verified with `git diff`), so this verifies fix-6805-v2.patch. Both + `local_workarounds.diff` (env only: no Android targets, compose-runtime stub, Maven mirror; identical on both sides). JDK Oracle 25.0.5.1.

## Run
1. `:sefariasqlite:generateSefariaSqlite` for v1 and v2 (`v42-build/run.sh`, 19 / 17 min, both rc=0).
2. `:generator-common:splitLineContent` on a copy of each result — the release step that moves line text to `line_content` and stores an edition line as NULL when it equals the main line. This is exactly where the first patch went wrong.
3. Every table compared v1 → v2 (`v42-build/cmpdb.py`, PK join, all columns) → `v42-build/split_cmp.log`. Beit Yosef checked line by line against the published v42 DB → `v42-build/verify.log`.

## Result
| table | v1 → v2 |
|---|---|
| `line` | 119 rows, only `charCount` (−1 per '%'), all bookId 3900 `בית יוסף` |
| `line_content` | the same 119 rows: new text == old text with `(?<=[\[(])%(?=[א-ת])` removed (119/119), 261 '%' removed |
| `version_line` | **0 new rows, 0 rows with content**. Every Beit Yosef edition row stays NULL (inherits the main text) on both sides: 18,580 rows, 0 stored in full. Only `charCount` of the 119 matching edition rows drops with the main line (it now equals the main line's `charCount` in all 18,580 rows) |
| NULL edition rows overall | 710,803 = 710,803 |
| everything else | identical, except id-order noise below |

* Line ids: identical v1/v2, and identical to v42 (book id 3900 = v42's). v1's Beit Yosef text equals the published v42 text in every one of its 38,714 lines, so the build reproduces the release.
* The 5 other `[%`/`(%` in the library (שערי תורת בבל, פסקי הרא"ש על מגילה) are untouched (other books are not in the diff).
* **Noise, not from the fix:** `link` 380 rows / `link_suppressed_side` 2+2 rows differ only in which NEW id (13889877–13890802, above the seed) each link got. The 926 links in that id range are the same multiset on both sides, and the two suppressed sides belong to the same two links. They are Mishnah commentaries (בועז, ברטנורא, הון עשיר …) allocated in a different order by two concurrent runs; no Beit Yosef row is involved. (The stage C run of the first patch had no such noise because v2 was seeded from v1's state.)

## Comparison with the first patch (prbody/6805-library-delta, v41)
The first patch cleaned only the main walk, so 119 edition rows stopped matching and were stored in full **with** the '%' (+658,750 B in the delta, and the '%' still visible in the editions). With the second commit the edition walk is cleaned too: those 119 rows stay NULL.

## Not re-run here
The rest phase (`generateSeforimDb -x …Sefaria`, ~3 h per tree) and `producePatchAndVerify`. They do not touch Beit Yosef's text: in stage C the full-build delta was exactly the Sefaria-phase diff + the split effect + `book.contentHash`. Expected v42→fixed delta: `book` 1 row (`contentHash` of 3900), `line` 119 (`charCount`), `line_content` 119, `version_line` 119 (`charCount` only, content stays NULL). Nothing else.
