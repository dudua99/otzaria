claim: qa-ots12
time: 2026-12-23T11:30:46Z
worker: 99-U1
what: independent QA of prbody/ots12-fix (opentype_shaper#12 patch)
instructions: WORKER.md + QA.md + notes/ots23.md (general + ots12)
next: apply patch on opentype_shaper main e51083ca7, review, tests, measurements
done so far:
- patch applies on main e51083c; logic reviewed OK
- FOUND: patch imports package:flutter/foundation in lib -> 'dart run tool/lifecycle_probe.dart' (README) no longer compiles (dart:ui). Reworked: top-level retainedScratchBytes() hidden from barrel export
next: format/analyze/test with font, probe run, write prbody/ots12-qa
heartbeat: 2026-12-23T11:32:18Z
