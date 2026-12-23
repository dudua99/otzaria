# opentype_shaper#12 Post-merge QA: bound retained Dart FFI scratch after oversized shaping runs
by palmoni5 2026-11-08T23:42:11Z

## Finding
Rust #8 correctly bypasses retained thread-local `UnicodeBuffer` for input longer than 4096 UTF-16 units. However, the Dart `ShaperFont` class also owns `_textBuffer` and `_outBuffer`; both grow in `_ensureTextCapacity` / `_ensureOutCapacity` and are retained until `dispose()`. The byte-limited LRU introduced by merged #10 explicitly excludes these native allocations.

For a single one-million-unit uncached run, the **capacity formulas alone** imply `_textBuffer` 2,000,000 Uint16 (4,000,000 bytes) plus `_outBuffer` 4,000,000 six-field Int32 records (96,000,000 bytes): about **95.4 MiB retained per ShaperFont** independent of `cacheByteCapacity`, even if the large run is not stored in the LRU. This is an analytical capacity estimate, **not an RSS benchmark**. It predates #8/#10, and does not negate their respective improvements.

## Acceptance
- Reclaim or bypass large one-off Dart FFI scratch allocations, without changing ABI or hot-path buffer reuse for normal short words.
- Preserve `NeedsCapacity` retries, error handling and `dispose()` idempotence.
- Test a large-run → short-run → large-run sequence with `cacheByteCapacity=0` and positive limit, plus Linux RSS/allocator telemetry where practical.
- Measure before/after shaping latency and peak/steady RSS for representative Hebrew PDF export workloads, including cache-miss workloads.
- Avoid duplicate implementation of merged #8/#10 and require explicit approval for any merge.

Origin: retrospective QA of merged #8 and compatibility with #10.
