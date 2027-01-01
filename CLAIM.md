claim: rerepro0101 by worker 00-E at 2027-01-01T11:06:53Z
instructions: WORKER.md + FIX.md + notes/jan01.md rerepro0101
plan: 8544 8237 7209 8670 7881 7254 7876: earlier tries, one NEW way each, result; TABLE.tsv
next: read notes/in/<N>.md and earlier prbody of each
2027-01-01T11:10:36Z progress
wip: wip/fix-rerepro0101 4c6e7e4
done so far:
- 8544: NOT reproduced by 2 new ways (selected paragraph + animated scrollTo far then pane; smooth wheel 60 notches, pane while animation runs) on dev 2bb43aed6 (test/zz_rr/p8544_test.dart)
- 8237: real user-books DB path: gershayim/nested OK; bookmark "סי' שא" not found by "סימן שא"; reversed (visual) bookmark text not found (p8237_test.dart)
next: 7209, 8670, 7881, 7254, 7876 one new way each, then TABLE.tsv + prbody
2027-01-01T11:12:43Z progress
wip: wip/fix-rerepro0101 9b6a059
done so far (add):
- 7209: inventory of safe-mode guards on dev (33 calls); cannot narrow without the reporter's answer
- 8670: NEW fault: recurringYears counts calendar years (calendar_event.dart _occurrenceInEffect, since before 67c6d992b): weekly from 17.12.2026 "1 year" -> 3 times, monthly Gregorian -> once (p8670_test.dart). Not proved to be the reporter's case.
next: 7254, 7876, 7881 (maybe windows-2025 tmp workflow), TABLE.tsv + prbody
2027-01-01T11:17:38Z progress
wip: wip/fix-rerepro0101 c5d290c
done so far (add):
- 7254: quill probe (label=url link then typing; pasted otzaria url + space): not reproduced; side note: 'https://otzaria://..' link is cut to 'https://otzaria' by quill auto-link on space (p7254_test.dart)
- 7876: delta route is hash-verified (patch_applier toContentHash / per-table hashes), so a patched v42->v44 cannot lose links vs full v44; disappearance stays unexplained except Moreh Nevuchim data
- 7881: real Windows probe running: branch tmp/rr7881-run1 @ 23ede7214 (workflow tmp_rr7881.yml, integration_test/rr7881_windows_test.dart, tool/rr7881_rects.ps1), run 53130828144; results are pushed to tmp/rr7881-out-<run id>. Re-run: push the same commit to tmp/rr7881-run2.
next: read tmp/rr7881-out-53130828144 rects.txt, then TABLE.tsv + BODY + prbody/rerepro0101-fix; delete tmp/rr7881-* branches at the end
2027-01-01T11:29:12Z progress
- 7881 REPRODUCED on windows-2025 (run 53130828144, out tmp/rr7881-out-53130828144 @ 69e6fa06f): bare app + dev runner + window_manager, FullscreenHelper sequence. Slow enter/leave: clean. Enter then leave at once: the frame is drawn scaled with black bars right/bottom (shot_04, shot_10: red 60x60 marker painted 48x50 / 36x40); maximized: content shifted 8,8 and clipped (shot_08). Window bounds and flutter view size unchanged; a resize clears it.
- side: PowerShell EnumWindows scriptblock output is lost -> hwnd_rects.ps1 of prbody/7881z-fix prints nothing
- run 2 (delays 0..2000 ms, child rects fixed): tmp/rr7881-run2
next: read run 2 output, finish TABLE/BODY, push prbody/rerepro0101-fix, delete tmp/rr7881-run1/run2 (keep out branches for the coordinator)
done: prbody/rerepro0101-fix a7d1e13 (READY scout; 7881 + 8670 reproduced; run on PR 8707 blocked by session permission) 2027-01-01T11:45:05Z
final prbody head d6ce6c9
