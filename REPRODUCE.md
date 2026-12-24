# Reproduce the numbers
1. Apply PATCH-otzaria_library_updater.diff on otzaria_library_updater main @ 97a89be; in the app add an uncommitted pubspec_overrides.yaml = the dependency_overrides block of pubspec.yaml + `seforim_library_updater: {path: <updater clone>}`; `flutter pub get` (Linux tests need libgtk-3-dev).
2. Download release v44-20261218123905 of Otzaria/SeforimLibrary: seforim-schema7.db.zst.manifest.json (save as manifest.json) + .part-000 + .part-001 into SRC.
3. Copy measure_size_unpack_test.dart into the app's test/ (app branch checked out). Then:
   MODE=setup SRC=$SRC WORK=$WORK flutter test test/measure_size_unpack_test.dart   # stand-in for the network download + verified markers
   MODE=after  ... taskset -c 0 flutter test ...   # parts stay
   MODE=before ... taskset -c 0 flutter test ...   # uses today's downloadSplitToFile (join) + unpack; deletes the parts → run setup again before the next 'after'
   cmp $WORK/out-after.db $WORK/out-before.db
   MODE=corrupt ... (after setup)   # flipped byte in part 2 + re-recorded marker → error, invalidate, retry fetches only part 2
   Leaving the joined archive of a 'before' run and running MODE=after = the upgrade-in-the-middle case.
