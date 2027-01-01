DONE
Environment: Ubuntu 24.04.5 LTS, native (no chroot), x86_64, nproc 4, 15 GB. Flutter 3.50.1, rustup stable (preinstalled), WPE runtime SDK 2.48.7 (sha aba3c8995830b2f8cd715a9c2d22ff92ecaf4df751fd7721150cc83020e82340, the one CI uses now), plus libicu72 / libavif15 / libdav1d6 from Ubuntu lunar and libjpeg.so.62 (libjpeg-turbo 2.1.5, SIMD off), following SHOTS.md.
New compared with SHOTS.md: libavif15 is under pool/universe/liba/libavif on old-releases.ubuntu.com, not pool/main. Without it the WEBKIT_HAS_WPE_PLATFORM_API try_compile fails, and flutter_inappwebview_linux stops with "Neither WPEPlatform nor WPEBackend-FDO found". After fixing that, delete build/linux/x64/debug, because the failed check is cached, and run prepare_native_build_dependencies.py again. Its CMakeCache has no CMAKE_INSTALL_PREFIX line now, so append one.
Library: SeforimLibrary v44-20261218123905, seforim-schema7.db.zst parts sha256 896855774120baf636bb44a144102b4cebd7a0558fe02667736bcd5fe304e279 / dfbd9a0eb8bec6d43cdfc28c085e6fdfb7160e0632c5c0ac5d6b73e7e25e9ba3 (verified). No search index: CancelIndexing at start and keyAutoUpdateIndex=false. No indexing text, progress bar or snackbar in any shot (see "ready" lines).
Display: Xvfb :99 1920x1080x24 + openbox, LANG/LC_ALL=he_IL.UTF-8, LANGUAGE=he. Rail in Hebrew (ספרייה=1 חיפוש=1 הגדרות=1, Library=0 Settings=0). Window 1280x800, DPR 1.0, font Noto Sans Hebrew (fc-match).
BEFORE = upstream/dev 672cd162e. AFTER = local 2d97c1e7e = cherry-pick aa70ad07f..e25f43b7c (9 commits of fix/segmented-labels-all-controls @ e25f43b7cd) onto 672cd162e, clean.
How the dialogs are opened: through the app's own functions, in the running app, with navigatorKey's context. showCrashPromptOnNavigator(CrashCandidate with a minidump, no previous session); PersonalNoteLinkDialog through showDialogUntilTornDown, as personal_note_editor does (bookId set, so three options); showTikkunExportDialog(245 columns, Torah, parasha בראשית) with the default "עמודים מקוריים", then a tap on "זרימה רציפה"; showBooksListDialog with the listed books of the library (8372, personal 0); TabbedReportDialog through reportDialogBuilder, as ErrorReportHelper does, with buildCorrectionTemplate of a Bereshit line with <b> markup, so both controls of the editor are shown. Text scale: binding.platformDispatcher.textScaleFactorTestValue (the same value the OS text size gives).
Measurement: for every label of every AppSegmentedControl on screen, the log gives the number of lines, WORD-SPLIT (a line change between two non-space characters) and CUT (didExceedMaxLines = ellipsis).
On Linux, dev's fault is truncation (CUT), not a broken word:
- crash: 1.0 fine; 1.3 "תמיד לשלוח אוטומטית" CUT. Branch: two rows (control 512x63), all full.
- tikkun scope: 1.0 "העמוד הנוכחי", "טווח עמודים", "טווח פסוקים" CUT; 1.3 also "כל התורה". Branch: two rows, all full. The layout and columns controls fit on both sides.
- notelink, bookslist, correction: no CUT and no WORD-SPLIT in dev at 1.0 or 1.3. Branch the same. PNG compare: notelink and correction byte-identical at both scales; bookslist 1.0 identical, 1.3 AE=31 pixels (the measured labels and control size are the same).
- The run also covered a window of 800x700: the dialogs have the same width (the controls are 512 / 672 / 218-237 wide), same results. Those PNGs are not pushed.
Not as planned: (1) the first BEFORE attempt found the libavif problem above. (2) In the first full BEFORE run, watchers left over from the failed attempts had no DISPLAY, raced the capture and wrote empty files. All were killed, and the final runs (runboth.sh) each had one watcher. (3) The first WORD-SPLIT detector treated the few-pixel box offset of fallback glyphs (gershayim, spaces) as a new line, so "סת\"ם בלבד" was a false WORD-SPLIT on both sides. Fixed (a new line = a jump of more than half a glyph height), and both phases were re-run. Only the final runs are used here.
No FLUTTER ERROR in either final log. No image was opened.
PNGs (qa-shots/real8590 @ c987032a92866f6f813cf4027b41532a9fdb7009):
- after_bookslist_x1.0.png 1280x800
- after_bookslist_x1.3.png 1280x800
- after_correction_x1.0.png 1280x800
- after_correction_x1.3.png 1280x800
- after_crash_x1.0.png 1280x800
- after_crash_x1.3.png 1280x800
- after_notelink_x1.0.png 1280x800
- after_notelink_x1.3.png 1280x800
- after_tikkun_flow_x1.0.png 1280x800
- after_tikkun_flow_x1.3.png 1280x800
- after_tikkun_pages_x1.0.png 1280x800
- after_tikkun_pages_x1.3.png 1280x800
- before_bookslist_x1.0.png 1280x800
- before_bookslist_x1.3.png 1280x800
- before_correction_x1.0.png 1280x800
- before_correction_x1.3.png 1280x800
- before_crash_x1.0.png 1280x800
- before_crash_x1.3.png 1280x800
- before_notelink_x1.0.png 1280x800
- before_notelink_x1.3.png 1280x800
- before_tikkun_flow_x1.0.png 1280x800
- before_tikkun_flow_x1.3.png 1280x800
- before_tikkun_pages_x1.0.png 1280x800
- before_tikkun_pages_x1.3.png 1280x800
- sbs_crash_x1.3_before_after.png 2560x800
- sbs_tikkun_flow_x1.0_before_after.png 2560x800
- sbs_tikkun_pages_x1.0_before_after.png 2560x800
Files here: shots_8590_test.dart (the harness, never committed to the app), log_before.txt, log_after.txt, watch.log.
