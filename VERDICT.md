READY
QA 4278j (99-U1, independent: not the author) — fix/settings-slow-scroll-jitter-4278 @ 22d4553d5 (unchanged; no QA commits were needed). Base upstream/dev 50143c7e2.
PR title: תיקון issue #4278 — בגלילה איטית בהגדרות הטקסט והמסגרות זזים יחד ; Fixes #4278 (the PDF part was fixed in #8071; Ctrl+9 is intended).

1. Real app (Linux profile env, debug build of the full app, Xvfb 1280x800, real v44 library, Skia raster through the integration binding; dpr set by
   tester.view.devicePixelRatio). Settings content area, 61 offsets in steps of 0.1 logical px from 300, each frame vs the previous one shifted by k=0,1,2 physical rows:
   | screen, dpr | dev: steps together | branch: steps together (raw) |
   | מראה 1.25 | 0/60 | 52/60 |
   | כתב 1.25 | 0/60 | 52/60 |
   | ספרייה 1.25 | 0/60 | 52/60 |
   | קיצורי מקשים 1.25 | 0/60 | 53/60 |
   | מערכת 1.25 | 0/60 | 52/60 |
   | מראה 1.0 / 1.5 / 1.75 | 0/60 each | 54 / 51 / 22 (1.75: the other steps differ by 1-2 bytes in 1.6 M) |
   The raw "not together" branch steps are exactly the whole-pixel jumps, and they come from a PINNED element inside the measured rectangle (right side, rows ~56-400 of
   the area: identical in all 61 frames). With pixels that never move masked out (qa/masked.py on all 61 frames, מראה 1.25): branch — the scrolled content moves together
   in 60/60 steps, apart from the same 5 px at the edge of the pinned element; dev — 0/60, median 6,965 px differ by more than 2 levels in every step (worst 11,154).
   Same masked check on the branch for כתב 1.25: at the 8 jump steps 574 px at the pinned element's edge + 34-35 isolated px elsewhere (0.007% of the area) differ by
   more than 2 levels, every other step exact; קיצורי מקשים 1.25: only 14 px, all at the pinned edge. (Masked check run on מראה, כתב, קיצורי מקשים; ספרייה/מערכת raw only.)
   Elements with their own layer move with the rest (paintChild gets the shifted offset): the shortcuts tab (text fields) and switches are inside the area and match;
   a few px of one control differ by 1/255 after odd shifts (antialiasing, invisible).
2. dpr 1.0 at integer offsets: byte-identical frames dev vs branch, 18/18 (מראה, כתב, קיצורי מקשים x 6 offsets).
   Not exercised by hand: hover/click/caret on the controls, drop-downs/tooltips, light/dark, two monitors. By reading: hit testing, menus and tooltips use the layout
   position, which differs from the painted one by < 0.5 physical px (paint-only shift, no applyPaintTransform override) — not noticeable; a dpr change re-runs
   updateRenderObject (MediaQuery.devicePixelRatioOf dependency) -> markNeedsPaint; macOS overscroll test passes.
3. Cost: PixelSnapped adds no frames and no rebuilds; localToGlobal once per paint of the scroll content (paints only when the viewport repaints anyway).
4. Hostile read: no layout change, no new layer, no new setting. test/settings -j 1: branch 1,411 pass / 2 skip / 2 fail; dev 1,410 / 2 / 2 (+1 = the new test). The 2
   failures are the same on both (personal_books_import_service copyFiles no write permission, orphan_library_service scan failure) — permission tests that fail when
   run as root. New test fails on dev (1 pass / 1 fail), passes on branch (2/2). dart analyze + dart format (3 files) clean; ui_lint --check: 0 new.
5. merge-tree: clean with upstream/dev. #8046 and #8156 conflict in ONE line of settings_tab_scroll_view.dart: both add an import right after material.dart
   ('package:otzaria/theme/app_density.dart' vs 'package:otzaria/widgets/misc/pixel_snapped.dart'); the rest merges. No natural way to avoid it: directives_ordering
   puts both imports in the same place, and moving PixelSnapped elsewhere would be worse code. Resolution = keep both lines (theme before widgets). Said in the BODY.
6. Reader (numbers only, no code; branch build, reader code identical to dev): בראשית, dpr 1.25, 61 steps of 0.1 px, pinned pixels masked: 0/60 steps exact,
   22/60 within 2 levels, median 1,144 px differ by more than 2 levels per step -> the reader rows move apart as well. -> a note for a next unit (the reader has its own
   list view; a PixelSnapped around the list content would be the same idea). משנה ברורה (same way): 0/60 exact, 0/60 within 2 levels, median 2,275 px per step. (ברכות as a second tab in the same launch killed my local test app while loading; not investigated, the single-book launch of משנה ברורה worked.)
Local visual check advisable: on Windows 125%, slow touchpad scroll in Settings (the author's measurement was on Windows Impeller; this QA is Linux Skia).
Files: qa/ in claim/qa-4278j (pixel test, runner, masked.py, TSVs).
