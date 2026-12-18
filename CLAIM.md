2026-12-18T10:27:08Z worker 00-D: claimed fix-7771 (FIX.md + notes/7771.md; branch fix/drag-preview-follows-cursor-7771; result prbody/7771-fix)
instructions: FIX.md + notes/7771.md
done so far: claimed
next: flutter setup, read selected_text_drag.dart + super_native_extensions windows drag image
2026-12-18T10:39:15Z progress
wip: wip/fix-7771 b8f566def (2 commits on upstream/dev 1ac6201a7)
done so far:
- Windows path: packages/super_native_extensions/rust/src/win32/drag.rs:184-212 (combined image, SHDRAGIMAGE size = image px, ptOffset*dpr) + lib/src/drag_internal.dart:20-48 (scale = image.devicePixelRatio ?? 1)
- test/text_book/view/selection/selected_text_drag_preview_test.dart: 4 pass on branch, compile-fail on dev
- env: Flutter 3.50.1 /opt/flutter, apt libgtk-3-dev needed for native assets
next: related suites branch vs base, analyze/format/ui_lint, merge-tree vs open PRs, Linux shots of old/new preview -> qa-shots/7771, prbody/7771-fix
2026-12-18T10:57:23Z progress
wip: wip/fix-7771 96a9be5ee (3 commits)
done so far: related suites branch 306/0/0 vs base 302/0/0; ui_lint clean (new AppSurfaces.dragPreviewBackground); merge-tree vs 73 open PRs: no new conflicts; qa-shots/7771 8341a01 pushed
running: flutter test -j 1 test/theme test/design_system on branch then base
next: write BODY/VERDICT, push fix/drag-preview-follows-cursor-7771 + prbody/7771-fix
2026-12-18T11:12:49Z done: prbody/7771-fix 7ab7d16e3fb144f198eea5a6800fff1ae59c1359 (READY; branch fix/drag-preview-follows-cursor-7771 @ 96a9be5ee; shots qa-shots/7771 8341a01)
