claim split32c
time: 2026-12-31T17:23:23Z
worker: 00-B
what: split32c refactor per notes/dec31.md split31d+split32, round29 split29 rules
instructions: FIX.md + notes/dec31.md split32 + notes/round29.md split29
wip: wip/fix-split32c (none yet)
done so far: -
next: choose files (next longest lib files not taken by split31a-e/split32a/b, no open PR)
progress 2026-12-31T17:28:42Z: files chosen (74 open PRs at 17:30Z touch none; not split29*/31*/32a/32b; no active wip touches them):
 lib/widgets/smart_text/raised_markers.dart (904) -> overlay/render object to raised_marker_overlay.dart
 lib/search_feedback/search_feedback_queue.dart (892) -> isolate disk side (_queueDisk + _DiskQueue) to search_feedback_disk_queue.dart
 lib/search/models/search_engine_types.dart (909) -> index input types (TextStorage..IndexingCancellationToken) to search_index_input_types.dart
 skipped calendar_location.dart (one data table, as split32b)
branch refactor/split32-c from upstream/dev 7c7efc06c; flutter 3.50.1 /root/flutter
next: the three move commits, push wip/fix-split32c, then proofs
progress 2026-12-31T17:32:42Z: wip/fix-split32c @ 49f68f606: 3 move commits done (9d5de84c9 raised overlay, 85541f24c disk queue, then index input types). full flutter analyze clean.
next: split_check.py, ref counts, ui_lint, related tests branch vs dev, full suite via fork CI tmp/ (like split32b), merge-tree vs open PRs, Xvfb start, prbody
progress 2026-12-31T17:42:51Z: split_check: MISSING/ADDED only the _queueDisk->searchFeedbackQueueDisk rename (2 lines); names 52->52. ref counts of 21 moved names equal (dev=branch). flutter analyze clean, format clean, ui_lint output identical to dev, merge-tree vs 74 open PRs 0 new conflicts; vs refactor/split31-a..e, split32-a/b, wip func32/speed32a/b/idle32/start33 clean.
 fork CI Flutter Tests: branch run 53009266673 (tmp/split32c-probe = 49f68f606), dev run 53003773424 (same dev 7c7efc06c, from split32b) success.
 running: related tests 152 files -j2 branch then dev (/tmp/claude-0/rel-{br,base}.log; cmd: flutter test -j 2 $(cat rel.txt)); env /opt/otzaria-probe-env.sh ready, library v41 sha OK. TABLE.tsv drafted.
next: Xvfb start (integration_test/start_split32c_test.dart local only: opens 4 books, counts RaisedMarkerOverlay, lets indexing run 60s) branch then dev; compare CI; prbody
heartbeat: 2026-12-31T17:54:36Z (loop)
done: prbody/split32c-fix e2ca555 (branch refactor/split32-c @ 49f68f606) 2026-12-31T18:02:31Z
