DONE
Environment: Ubuntu 24.04.5 LTS native, x86_64, nproc 4, 15 GB. Flutter 3.50.1, rustup stable (preinstalled), WPE SDK 2.48.7 (release-URL fallback, sha ok) + libicu72/libavif15/libdav1d6 from lunar + libjpeg.so.62 (libjpeg-turbo 2.1.5, SIMD off), per SHOTS.md. CMakeCache CMAKE_INSTALL_PREFIX set to build/linux/x64/debug/bundle.
Library: SeforimLibrary v44-20261218123905 seforim-schema7.db.zst parts sha256 896855774120baf636bb44a144102b4cebd7a0558fe02667736bcd5fe304e279 / dfbd9a0eb8bec6d43cdfc28c085e6fdfb7160e0632c5c0ac5d6b73e7e25e9ba3. No search index; the test sends CancelIndexing at start and keyAutoUpdateIndex=false (no toast in any shot).
Display: Xvfb :99 1920x1080x24 + openbox, LANG=he_IL.UTF-8, window 1280x800, DPR 1.0, font Noto Sans Hebrew.
BEFORE = upstream/dev 6bc207ac2. AFTER = local branch: cherry-pick c68521cad ef222c944 onto 6bc207ac2 (clean).
Not as planned: the first BEFORE run showed the indexing toast (indexing=2) -> added CancelIndexing, re-ran BEFORE; only the second BEFORE run is used. The first run also ended with the known IndexingBloc "add after close" teardown error of dev (not in the final runs).
Shots (qa-shots/8669 @ b3eeece8e): before_menu.png, after_menu.png, after_off.png, before_dialog.png (after_dialog was pixel-identical, AE=0, not pushed), sbs_menu_after_before.png 2560x800; all others 1280x800.
