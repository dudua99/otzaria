claim: fix-split29d2
worker: 99-U7 (routine otzaria worker 99-U7)
started: 2026-12-29T19:11:15Z
instructions: notes/round29.md (split29 rules) + claim/fix-split29d + wip/fix-split29d
---
2026-12-29T19:12:09Z
continues: claim/fix-split29d b90c24368 (same routine 99-U7, earlier run interrupted 14:39Z)
wip: wip/fix-split29d 9c1813b56 (unchanged; merge-tree with upstream/dev bcaafd11b clean, dev moved by 1 commit only)
running: shards.sh (script in claim/fix-split29d) branch /home/user/sb vs base 26b643ca2, remaining shards from test/plugins on; results in /tmp/w/sh/out.tsv, appended here as they come
next: finish shards, Xvfb proof 5, prbody/split29d2-fix
---
2026-12-29T19:25:54Z
done: proof 1 re-run (split_check 26b643ca2..9c1813b56: all MISSING lines are the listed renames; char-multiset check after rename map: only 'as zmanim_helpers;', 'super.key,' and one formatter comma added); proof 6 (new files import only a subset of the original files' imports); proof 5 on branch: Linux debug build + Xvfb, v41 DB, app.main, 13 Hebrew system fonts scanned, calendar ToolTab: CalendarTimesPanel 1, ZmanCard 14, settings opened, 0 FLUTTER ERROR (harness integration_test/smoke_split29d_test.dart, local only)
running: same smoke on 26b643ca2 vs branch to diff the font scan; shards continue
heartbeat: 2026-12-29T19:27:12Z (loop) shards done: 34
---
2026-12-29T19:32:32Z
done: proof 5 compared: same smoke on 26b643ca2 and on 9c1813b56: logs identical (13 Hebrew system fonts with the same category/taamim per font, calendar ZmanCard 14, settings open), 0 FLUTTER ERROR both
shard: test/plugins	+5257 ~17 -1	fail:1#6313aa68	+5257 ~17 -1	fail:1#6313aa68
next: remaining shards (printing..workspaces, ROOT), flutter analyze, prbody/split29d2-fix
heartbeat: 2026-12-29T19:42:15Z (loop) shards done: 39
heartbeat: 2026-12-29T19:57:17Z (loop) shards done: 46
---
2026-12-29T19:58:26Z
done: flutter analyze whole project clean (sb @ 9c1813b56), dart format clean on 7 files, ui_lint exit 0
shard results so far:
shard: test/plugins	+5257 ~17 -1	fail:1#6313aa68	+5257 ~17 -1	fail:1#6313aa68
shard: test/printing	+469	fail:0#d41d8cd9	+469	fail:0#d41d8cd9
shard: test/release	+307 ~15 -1	fail:1#f65ad572	+307 ~15 -1	fail:1#f65ad572
shard: test/reports	+157	fail:0#d41d8cd9	+157	fail:0#d41d8cd9
shard: test/search	+1793 ~5 -2	fail:2#6258f17f	+1793 ~5 -2	fail:2#6258f17f
shard: test/search_feedback	+140	fail:0#d41d8cd9	+140	fail:0#d41d8cd9
shard: test/semantic_search	+881 ~13 -1	fail:1#dd4812df	+881 ~13 -1	fail:1#dd4812df
shard: test/services	+206 ~18	fail:0#d41d8cd9	+206 ~18	fail:0#d41d8cd9
shard: test/settings	+1425 ~2 -2	fail:2#d7d9b466	+1425 ~2 -2	fail:2#d7d9b466
shard: test/shamor_zachor	+222	fail:0#d41d8cd9	+222	fail:0#d41d8cd9
shard: test/shortcuts	+353	fail:0#d41d8cd9	+353	fail:0#d41d8cd9
shard: test/support	+0 ~6	fail:0#d41d8cd9	+0 ~6	fail:0#d41d8cd9
shard: test/tabs	+1034	fail:0#d41d8cd9	+1034	fail:0#d41d8cd9
heartbeat: 2026-12-29T20:12:20Z (loop) shards done: 46
heartbeat: 2026-12-29T20:27:23Z (loop) shards done: 48
heartbeat: 2026-12-29T20:42:26Z (loop) shards done: 52
heartbeat: 2026-12-29T20:57:29Z (loop) shards done: 59
---
2026-12-29T21:05:40Z
shards: all 60 equal (branch vs 26b643ca2), 41369/362/22 both
done: prbody/split29d2-fix ada8f44, branch refactor/split-d-2912 9c1813b56
