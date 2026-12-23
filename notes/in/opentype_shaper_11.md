# opentype_shaper#11 Post-merge QA: reject missing font outlines and truncated hmtx tables
by palmoni5 2026-11-08T23:42:09Z

## Finding
The current `subsetFontForPdf` validation (after merged #7) checks for *one* missing `glyf`/`loca` table, but permits both to be absent even when there is no `CFF ` or `CFF2` table. A synthetic sfnt containing only minimum-length `head` (54), `hhea` (36), `hmtx` (4), and `maxp` (6) passes the current guards and is serialized into a font with no outlines, rather than producing the documented `FormatException`.

A separate missing validation: for TrueType, `hhea.numberOfHMetrics` (offset 34), `maxp.numGlyphs` (offset 4), and `hmtx.length` must be consistent. `_zeroDroppedMetrics` currently stops when `hmtx` ends, so a truncated table can be emitted into a PDF. Example: `numGlyphs=4`, `numberOfHMetrics=4`, `hmtx.length=4`, empty `glyf` and 5 zero short `loca` offsets.

These are **coverage gaps predating #7**, not evidence of a regression in its bounded-range rewrite. The independent differential model matched the old and new valid-font paths in 640/640 cases over 160 TrueType fonts.

## Acceptance
- Reject missing outline formats unless a valid TrueType `glyf`/`loca` pair or supported CFF/CFF2 data is present.
- Validate TrueType hmtx required length: `numberOfHMetrics*4 + (numGlyphs-numberOfHMetrics)*2`, including sensible bounds `1 <= numberOfHMetrics <= numGlyphs`.
- Add focused malformed-font tests asserting **FormatException** (not a generic exception) with no external font.
- Retain legitimate CFF/CFF2 handling, valid subset output, composite closure, checksums, and the current CI matrix.
- No merge without maintainer approval.

Origin: retrospective QA of merged #7; do not re-implement the already merged subsetting optimization.
