claim fix-7777 — worker 00-C
2026-12-18T10:03:59Z claimed: research 7777 per notes/7777.md (measure 0.9.98.3 vs upstream/dev on long-line book; bisect+fix only if regression proven) -> prbody/7777-fix
instructions: WORKER.md + FIX.md + notes/7777.md + notes/linuxshots/SHOTS.md
wip: wip/fix-7777 (not yet)
done so far: claimed
next: Linux build env per SHOTS.md, measurement harness
2026-12-18T10:06:28Z progress:
done so far: env setup running (apt, WPE SDK + lunar libs + libjpeg62, Flutter 3.50.1 at /opt/flutter, Flutter 3.47.7 at /opt/f347 for tag 0.9.98.3+809 = f6921637a, library v41 download). Harness: local integration test perf_7777_test.dart (opens משכנות יעקב / שבת with and without globalResult searchText, FrameTiming stats for open+scroll) — same file builds on tag and dev; will be saved in prbody.
facts: reporter build 37b9a7e8e4ee; tag 0.9.98.3+809 pubspec version is also 0.9.98+99803; tag needs Flutter 3.47.7, readableDbSchemaVersion 7 (dev 8) -> v41 schema7 used for both.
next: flutter drive --profile -d linux on tag and on upstream/dev, compare; bisect only if dev clearly slower
heartbeat: 2026-12-18T10:28:21Z (loop)
heartbeat: 2026-12-18T10:43:26Z (loop)
