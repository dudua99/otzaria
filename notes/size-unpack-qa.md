# size-unpack qa (24.12) — independent QA, not by the session that wrote it

Rules: notes/round24.md, notes/btn.md section 0 (QUALITY FIRST: doubt = NOT READY). This is the code that installs the
library; a rare failure here costs a user the whole library. Speed is worth nothing against that.

What: `prbody/size-unpack-fix` (VERDICT, BODY, PATCH-otzaria_library_updater.diff, harness). App branch
`perf/unpack-from-parts-size-unpack` @ 7a1e23eed. The updater patch goes to Otzaria/otzaria_library_updater first (separate PR);
the app branch waits for its merge. Never pin a fork; test with a local uncommitted path override as REPRODUCE.md says.

Found by me while reading (check each, fix on the app branch / in the patch if real):
1. `_downloadAsset` now uses downloadSplitParts for EVERY asset with `split`, but `_extractAsset` uses the parts only in the last
   branch. For `asset.isTar` (talmud) and `!asset.isCompressed` (lexical.db) it still opens `tempPath`, which no longer exists for a
   split asset. Can those assets be split today or after a release change (`split: resolved.split` near line 2520)? If they can:
   either keep the join for them or read parts there too. A test for a split tar asset is needed either way.
2. `EtaPhaseKind.join` and its text 'מחבר חלקים…' (download_eta_estimator.dart) have no user after the change → remove, unless used
   elsewhere (attached libraries, semantic search).
3. `} on Exception catch (e)` replaces `on FormatException`: are there exceptions that used to delete the file and now do not, or the
   other way around (e.g. FileSystemException on a missing part → must the markers be dropped so the next try repairs itself)?
   A part that disappears between download and extraction (antivirus, user cleanup): next try must download it again, no loop.
4. All parts pass their own sha256 but the whole fails (bad manifest, wrong order): no endless loop, clear error, same as today.
5. Lock: downloadSplitParts releases the lock before extraction. A second window / second instance / retry that starts a download to
   the same path while the first one extracts: compare with today (joined archive). Any new race that did not exist?
6. App closed or killed in the middle of extraction, then reopened: what is on disk, does the next run resume with 0 requests?
   Leftovers (parts of 2.17 GB) cleaned up in every path that used to delete the joined archive (cancel button, delete library,
   switch library folder, old-download cleanup, the uninstaller list)? grep every place that knows the temp name.
7. Offline updater / prepared folder: anything that places a joined archive or parts next to the target and expects the old flow.
8. Disk space: the check asks for the right number when parts are partly there, when a joined archive is there, when both are.
9. Windows: `deleteSplitDownload` right after extraction with an antivirus holding a part: quiet failure → 2.17 GB stay forever?
   Today the same failure on the joined archive leaves what? Must not be worse.
10. Old app version opened after the new one left parts (downgrade), and the reverse.

Size: +209 lines in lib/. Look for what can go without losing a safety path (e.g. one extractor typedef with a list of paths instead of
two typedefs + two fields + two branches; `extractToFile(path)` = `extractParts([path])`). Rewrite on the branch if it gets clearly
shorter and every test still passes. Report lines before/after.

Measure again yourself (weak: 1 core, 40%): full flow after-download on the real v44, before/after, output `cmp`. Also run it once with
the page cache dropped between phases if the container allows (that is where the gain should show).

Tests: updater full suite + the app suites in VERDICT, base vs branch. Every failure on both sides listed.

Result: `prbody/size-unpack-qa` with VERDICT.md (READY / NOT READY), BODY.md for the app PR, BODY-otzaria_library_updater.md for the
updater PR, and the final PATCH if it changed. No PR, no comments.
