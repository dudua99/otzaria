claim: fix-re8564
time: 2026-12-30T21:04Z
worker: U1 (99-U1)
what: re8564 — PR #8564 rework (Windows contrast themes: selected-row text pairs). Following FIX.md + notes/pal30.md section re8564.
wip: wip/fix-re8564 (none yet)
next: set up repo, branch feat/windows-contrast-theme-3012b from 3a2c1889f rebased on upstream/dev, write contrast detector test helper.

heartbeat: 2026-12-30T21:35Z
instructions: FIX.md + notes/pal30.md section re8564 (cloud-notes)
done so far:
- branch feat/windows-contrast-theme-3012b = 3a2c1889f rebased cleanly on upstream/dev 0c56c6f67 (local)
- env: flutter 3.50.1 at /opt/flutter, apt libgtk-3-dev needed for native assets in flutter test
next: test/support/contrast_audit.dart (pixel detector), component gallery test for 5 palettes; push to wip/fix-re8564
