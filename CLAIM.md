2026-12-16T13:54:02Z worker 00-D: fix 7323t
instructions: FIX.md + notes/7323t.md
wip: wip/7323t (probe widget test)
done so far:
- widget probe: Ctrl+Shift+Tab reaches late handler in all 9 page-shape variants (framework level, no swallowing)
- real Linux env: Flutter 3.50.1 /opt/flutter, WPE SDK /opt/wpe-sdk (+lunar icu72/avif15/dav1d6 + libjpeg.so.62 built from ubuntu orig tarball), library v43 seforim.db in /root/.local/share/otzaria/books
- integration probe (local only) integration_test/probe_7323_test.dart + xdotool driver /root/probe/driver.sh (cmd_N/ack_N handshake)
RUNNING: xvfb :99 + openbox; flutter test integration_test/probe_7323_test.dart -d linux --dart-define=SHOTS_DIR=/root/probe/run1 (first build long)
next: read MATRIX in /root/probe/run1/log.txt -> fail => root cause; pass => NOT READY with matrix
