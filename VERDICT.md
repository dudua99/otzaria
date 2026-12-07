NOT READY — the main text comes out exactly as expected, but the fix leaves the '%' in the edition copy (`version_line`) of the same 119 lines, which adds 119 extra rows to the delta.

# 6805 stage C: two full local builds from the exact v41 inputs, then the delta (2026-12-07)

`producePatchAndVerify` v1 → v2: **✅ Patch apply verified: target hash matches new** (`268287f5…2d43`). patch.db 2,138,112 B → 152,469 B zstd. The direct SQL comparison of every table agrees with the patch row for row. Details and the full list of lines: `DELTA.md`.

## What matches the expectation
* **Exactly 119 lines of `בית יוסף`** change (local id 562, v41 id 3900): 116 חושן משפט + 3 אבן העזר. **261 '%' are removed.** In each line the new text equals the old text with `(?<=[\[(])%(?=[א-ת])` removed (119/119), and `charCount` drops by 1 per '%'.
* Line ids, lineIndex, heRef and `tocEntryId` are unchanged. `tocEntry`, `line_toc`, alt-TOCs, every `link*` table, `line_ref`, `line_dh`, `line_divine_name`, `line_note`, acronyms, categories and topics: 0 differences.
* The 5 unrelated `[%`/`(%` (שערי תורת בבל ×4, פסקי הרא"ש על מגילה `(%יהודה)`) are untouched.
* `book` 562 `contentHash` changes. That is expected (it hashes the book's text) and is the only `book` change.
* `sqlite_stat4` sample rows differ for the indexes of `link_coverage`/`link_range`, whose contents are identical. These are ANALYZE samples and are not shipped (the patch carries `stat1_snapshot`, and `sqlite_stat1` is identical). No data is involved.
* Unit tests on the patched tree: `SefariaStrayPercentMarkersTest` 5/5, `SefariaTurSeifMarkersTest` 9/9, `SefariaTurSeifMarkersReviewedMappingsTest` 1/1.

## Why NOT READY: `version_line` +119 rows that still carry the '%'
For the same 119 line ids, the edition rows 1101 `Tur Choshen Mishpat: Vilna, 1923` (116) and 1102 `Tur Even HaEzer, Vilna, 1923` (3) go from `content` NULL to a full copy of the **old** text, with all 261 '%'.
* Cause: `splitLineContent` stores an edition line as NULL only when it is byte-identical to the base line. In v1 all 18,580 Beit Yosef edition rows are NULL. The patch applies `SefariaStrayPercentMarkers` only in the main-text branch of `SefariaBookPayloadReader` (`if (lineKeyHashOverrides != null) … else unmarked`). The edition walk keeps the raw text, so these 119 rows stop matching and get stored in full.
* Effect: the '%' is still in the data. Any client that shows the editions (`BookVersionQueries.selectVersionLines`; both editions have `hasContent = 1`) displays it. The delta also ships 119 duplicate full lines (658,750 B, as much as the real fix in `line_content`), and the DB grows by the same.

## Proposed change (not built here; needs one more v1/v2 cycle to confirm)
Apply the same cleanup in the edition branch too, so the edition text stays identical to the base and `version_line` stays NULL:
```kotlin
} else {
    SefariaStrayPercentMarkers.apply(bookEnTitle, unmarked)
}
```
This is safe for line ids. The key is taken before the cleanup, and `lineKeyHashOverrides` is only consulted in the main walk. It is also safe for other books: `SefariaStrayPercentMarkers` returns the same instance unless the book is `Beit Yosef` and the line contains '%'. One more thing to check: whether `SefariaTurSeifMarkers` ever alters a Beit Yosef line, since in that case the edition differs anyway. In v1 none do, because all Beit Yosef edition rows are NULL. Expected delta after the change: `book` 1 (`contentHash`), `line` 119 (`charCount`), `line_content` 119, and nothing else.

## Build notes
v1 matches the published v41 `library_stats.json` on books (8270) and lines (7,934,869). LINKER links come from the GPU relink, which a local build does not run, so they are the same on both sides. The v2 allocator was seeded with v1's buildstate as it stood after v1's Sefaria phase. v1's rest phase and v2 ran concurrently on 4 vCPU / 15 GB plus swap. The local env workarounds are in `local_workarounds.diff`, identical for both builds.
