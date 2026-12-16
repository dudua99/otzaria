2026-12-16T13:50:09Z worker 00-D: fix 7323t (Ctrl+Shift+Tab from SA page-shape tab)
instructions: FIX.md + notes/7323t.md
wip: wip/7323t c35a96ca0
done so far:
- Flutter 3.50.1 in /opt/flutter, apt libgtk-3-dev (needed by super_native_extensions hook in flutter test)
- widget probe test/text_book/view/page_shape/probe_7323_test.dart (run with --dart-define=V=none|main|c0|c1|c2|dragc0|dragc1|dragc2|dragmain, one per process):
  PageShapeScreen with 3 commentators (left/right/bottom); Ctrl+Shift+Tab reaches FocusManager late handler (= KeyboardShortcuts path) in ALL 9 variants; primaryFocus=PageShapeContentFocus.
next: real Linux app build per notes/linuxshots/SHOTS.md + library v43, xdotool Ctrl+Tab / Ctrl+Shift+Tab x10 per variant
