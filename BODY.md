## Free native scratch after an oversized shaping run

`ShaperFont` grew its native `_textBuffer` / `_outBuffer` to twice the largest run ever shaped and kept them until `dispose()`, outside `cacheByteCapacity`. One long run (a paragraph shaped at once) therefore pinned about 100 bytes per UTF-16 unit for the life of the font.

### What changed
- `_shapeUncached` runs the unchanged shaping body (now `_shapeIntoScratch`) inside `try`/`finally _releaseLargeScratch()`.
- `_releaseLargeScratch()` frees a buffer only when it grew past what a 4096-unit run needs (text > 8192 units, output > 16384 records; at most ~410 KB stays). 4096 is the same length past which the native side (#8) stops reusing its `UnicodeBuffer`.
- Short words keep reusing one buffer: two integer comparisons, no new allocation. `NeedsCapacity` retry and error paths are inside the `finally`, so a failing large run also frees what it grew. `dispose()` is unchanged and stays idempotent.
- For the test, a top-level `retainedScratchBytes(ShaperFont)` in `lib/src/shaper_font.dart`, hidden from the package library (`export ... hide retainedScratchBytes`), so the public API does not grow and `lib/` still has no flutter import (`dart run tool/lifecycle_probe.dart` keeps working).

No ABI, Rust, version or CI change.

### Tests
`test/shaper_font_scratch_test.dart`, for `cacheByteCapacity` 0 and 8 MB:
- large run → short run → large run: scratch stays ≤ 409,600 bytes and the results match;
- short words keep one buffer; a 4096-unit run keeps its buffer for the next one;
- a large run that fails (attached font after its owner was released) still frees its scratch;
- `dispose()` twice after a large run.

Before the fix (helper only) 4 of these fail with 10,500,000 / 5,000,000 bytes retained; with the fix all pass.
`dart format --set-exit-if-changed lib test hook tool`, `dart analyze` and `flutter test` (84 passed with `OPENTYPE_SHAPER_TEST_FONT=NotoSerifHebrew[wdth,wght].ttf`, 42 + 43 skipped without it) are clean. `dart run tool/lifecycle_probe.dart <font>` runs.

### Measurements (Linux x64 container, Flutter 3.50.4, NotoSerifHebrew variable font)
Native bytes in use (`mallinfo2`: uordblks + hblkhd), after a large run and one short word, relative to before:

| run | cache | before fix | after fix |
|---|---|---|---|
| 105,000 units | 0 | +10.4 MB | +0.1 MB |
| 105,000 units | 8 MB | +10.4 MB | +0.1 MB |
| 1,050,000 units | 0 | +102 MB | ~0 |
| 1,050,000 units | 8 MB | +102 MB | ~0 |

Latency (median of 5 repetitions):
- 50,000 short pointed Hebrew words, cache off: 2.57 µs/word before and after; cache 8 MB: 11.7–11.9 vs 11.8–12.2 µs/word (noise).
- 105,000-unit run: 19.5–20.0 ms → 20.3–20.7 ms; 1,050,000-unit run: ~241 ms → ~244–255 ms (the buffers are allocated again for every large run).

RSS: with a 1,050,000-unit run and cache off, RSS grew by +39 MB before and +6.7 MB after the fix. For 105,000-unit runs, RSS did not drop on glibc. Those buffers (~10 MB) are below glibc's dynamic mmap threshold, so `free` returns them to the heap and not to the OS: they can be reused by other allocations but are still counted in RSS, and `calloc` touches all of the pages. Runs above 32 MB of scratch are mmapped and do go back to the OS. The RSS numbers also include the Dart heap, so they are noisy.

### Not checked
- Windows, macOS and Android allocators.
- A real Otzaria PDF export (only synthetic Hebrew text was used).
- Switching the scratch buffers from `calloc` to `malloc`, which would avoid touching pages that are not written. It was left out to keep the change small.

Fixes #12
