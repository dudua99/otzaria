# fix(pdf): reject fonts without outlines and truncated hmtx

Base: Otzaria/opentype_shaper main `e51083c` (0.3.4). Patch: `0001-fix-pdf-reject-fonts-without-outlines-and-truncated-.patch` (one commit, `git am`).

## What was wrong
- `subsetFontForPdf` threw only when exactly one of `glyf`/`loca` was missing. A font with neither of them and no `CFF `/`CFF2` passed and was written out with no outlines.
- For TrueType, `hhea.numberOfHMetrics`, `maxp.numGlyphs` and the `hmtx` length were never compared. `_zeroDroppedMetrics` stopped where `hmtx` ended, so a truncated `hmtx` was embedded as it was.

## What changed
- `lib/src/font_subset.dart`: after the existing `glyf`/`loca` pair check, a font with no `glyf` and no `CFF `/`CFF2` throws `FormatException('The font has no glyph outlines.')`.
- New `_checkMetrics`, called in the TrueType branch before `_subsetGlyf`. It requires `1 <= numberOfHMetrics <= numGlyphs` and `hmtx.length >= numberOfHMetrics*4 + (numGlyphs-numberOfHMetrics)*2`. A longer `hmtx` (padding) is still accepted. CFF fonts are not affected, as the issue asks.
- `test/font_subset_malformed_test.dart`: the two synthetic fonts from the issue (no outlines; `numGlyphs=4`, `numberOfHMetrics=4`, `hmtx` 4 bytes, empty `glyf`, 5 zero short `loca` offsets) expect `FormatException`. New tests also cover a metric count of 0 and of numGlyphs+1, an `hmtx` one byte short with mixed long and short metrics, the exact and padded lengths (accepted), and a CFF font with no `glyf`/`loca` (still accepted). Two older tests (truncated composite, descending loca) had `numberOfHMetrics = 0`. They now set valid metrics, so they still fail at the check they were written for and not at the new one.

## Checked
- The new tests fail on `e51083c` (3 failing: no outlines, metric count, truncated hmtx) and pass with the patch.
- `dart format lib test` (no changes), `dart analyze` (no issues), and `OPENTYPE_SHAPER_TEST_FONT=<NotoSerifHebrew variable ttf> flutter test` on Flutter 3.50.1 stable: 79 passed, 1 skipped, 0 failed.
- Byte-identical output: every font Otzaria ships (15 files under `fonts/` of Otzaria/otzaria dev, including the OTVilna CFF `.otf` files), plus 109 system fonts of an Ubuntu image. Each was run through `subsetFontForPdf` before and after the patch with three glyph sets (none, every third id below 400, all ids). Hashes were the same for all 123 fonts except `NotoColorEmoji.ttf`.
- `NotoColorEmoji.ttf` is a bitmap font (CBDT/CBLC, no `glyf`, no CFF). Before the patch the subsetter dropped the bitmap tables and returned a font with no glyph data at all. Now it throws `FormatException`, which is exactly the case the issue describes.
- Otzaria (`lib/printing/shaped_text/pdf_shaped_font.dart`, `_embeddedFont`) catches `FormatException` from `subsetFontForPdf` and embeds the full font file instead. So a font that is now rejected still gives a PDF. It is the full, unsubset file (larger), not a failed export. Otzaria depends on `opentype_shaper: ^0.3.4`.

## Not checked
- No real-world font with a slightly wrong `numberOfHMetrics`/`hmtx` was found among the fonts above. If one shows up, it now falls back to embedding the whole file instead of a subset.
- Rust code is not touched (no cargo run). No PDF viewer test of the emoji fallback.
- No version or CHANGELOG change: the CHANGELOG lines are written in the release commits.

Fixes #11
