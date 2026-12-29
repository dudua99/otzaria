claim: fix-split29d 2026-12-29T12:39:17Z
worker: 99-U7
instructions: notes/round29.md (split29 rules)
skip: system_settings_tab.dart + shortcuts_settings_tab.dart (open PR #3036 touches both)
next: split lib/theme/app_fonts.dart, lib/tools/calendar/widgets/calendar_times_panel.dart on refactor/split-d-2912
---
2026-12-29T12:41:40Z
wip: wip/fix-split29d e0e602dda (3 commits on upstream/dev 26b643ca2: app_fonts.dart 1632 -> 1130; font_models.dart, sfnt_font_coverage.dart, system_font_family_accumulator.dart)
renames: _sfnt{SupportsHebrew,Scripts,SupportsTaamim,MapsSpace,CoversAny,Category} -> sfnt* (top-level); _FontFaceInfo -> SystemFontFaceStyle; _FamilyAccumulator -> SystemFontFamilyAccumulator; _faceKey -> systemFontFaceKey; _splitFaceKey -> splitSystemFontFaceKey
done so far: dart analyze lib/theme clean, format clean, split_check: only renames/static-drop/formatter rewraps
next: flutter analyze whole project, ref counts, full test branch vs base (shards), Xvfb start; then calendar_times_panel.dart (not started)
---
2026-12-29T12:47:07Z
wip: wip/fix-split29d 9c1813b56 (5 commits: app_fonts x3, calendar_times_panel x2 -> calendar_time_entry.dart, zman_card.dart)
done so far: split_check explained, ref counts equal, ui_lint 0 new
running: flutter analyze + flutter test -j 3 on 206 test files (calendar|fonts) branch then ../base (upstream/dev)
next: results -> TABLE.tsv, VERDICT, prbody/split29d-fix; full suite + Xvfb start left for QA/next run if time runs out
---
2026-12-29T12:59:43Z
running: full flutter test -j 2 on branch (/tmp/fullb.log) and upstream/dev (/tmp/fullbase.log) in parallel. Re-run: flutter test -j 2 in each tree.
done: analyze whole project clean; calendar+font tests 206 files: branch 4643/~24/-1 = base 4643/~24/-1 (same env failure plugin_bridge_adapter_test protected-file, root)
heartbeat: 2026-12-29T13:14:45Z (loop)
---
2026-12-29T13:20:28Z
full suite in one run needs ~130 min (2x3040 files); switched to resumable shards per test/ dir, branch then base, -j 4.
script (copy to a file and run: shards.sh <branch tree> <upstream/dev tree> <out.tsv>; it skips shards already listed):
```
#!/bin/bash
# usage: shards.sh <branch tree> <base tree> <out tsv>; resumable: skips shards already in <out tsv>
B=$1; BASE=$2; OUT=$3; export PATH=~/flutter/bin:$PATH
cd $B; shards=$(ls -d test/*/ | sed 's#/$##'); shards="$shards test/ROOT"
for s in $shards; do
  grep -q "^$s	" $OUT 2>/dev/null && continue
  if [ "$s" = test/ROOT ]; then args=$(ls test/*_test.dart); else args=$s; fi
  res=""
  for t in $B $BASE; do
    log=/tmp/shard_$(basename $t)_$(basename $s).log
    (cd $t && flutter test -j 4 $args > $log 2>&1)
    c=$(grep -E "^[0-9]+:[0-9]{2} \+" $log | tail -1 | grep -oE "^[0-9:]+ \+[0-9]+( ~[0-9]+)?( -[0-9]+)?" | cut -d' ' -f2-)
    f=$(grep "\[E\]$" $log | sed -E 's/^[0-9:]+ \+[0-9]+( ~[0-9]+)?( -[0-9]+)?: //; s#/home/user/[a-z]+/##' | sort -u | md5sum | cut -c1-8)
    n=$(grep "\[E\]$" $log | sed -E 's/^[0-9:]+ \+[0-9]+( ~[0-9]+)?( -[0-9]+)?: //' | sort -u | wc -l)
    res="$res	$c	fail:$n#$f"
  done
  printf "%s%s\n" "$s" "$res" >> $OUT
done
echo ALLDONE >> $OUT
```
shard results so far are appended below as "shard: <dir> branch <counts> base <counts>".
TABLE.tsv/BODY.md draft: not yet pushed (in prbody at finish).
heartbeat: 2026-12-29T13:29:48Z (loop)
---
2026-12-29T13:40:29Z shard results (dir, branch counts, base counts):
shard: test/android_update	+40	fail:0#d41d8cd9	+40	fail:0#d41d8cd9
shard: test/app_report	+559	fail:0#d41d8cd9	+559	fail:0#d41d8cd9
shard: test/app_scope	+37	fail:0#d41d8cd9	+37	fail:0#d41d8cd9
shard: test/attached_libraries	+490 ~13	fail:0#d41d8cd9	+490 ~13	fail:0#d41d8cd9
shard: test/book_aliases	+34	fail:0#d41d8cd9	+34	fail:0#d41d8cd9
shard: test/book_common	+593	fail:0#d41d8cd9	+593	fail:0#d41d8cd9
shard: test/book_protection	+43	fail:0#d41d8cd9	+43	fail:0#d41d8cd9
shard: test/bookmarks	+140 ~1	fail:0#d41d8cd9	+140 ~1	fail:0#d41d8cd9
shard: test/ci	+17	fail:0#d41d8cd9	+17	fail:0#d41d8cd9
shard: test/core	+1541 ~10 -2	fail:2#a871ca76	+1541 ~10 -2	fail:2#a871ca76
shard: test/data	+290 ~1	fail:0#d41d8cd9	+290 ~1	fail:0#d41d8cd9
shard: test/data_providers	+629 ~2	fail:0#d41d8cd9	+629 ~2	fail:0#d41d8cd9
shard: test/dependencies	+1	fail:0#d41d8cd9	+1	fail:0#d41d8cd9
shard: test/design_system	+2543	fail:0#d41d8cd9	+2543	fail:0#d41d8cd9
shard: test/divine_names	+58	fail:0#d41d8cd9	+58	fail:0#d41d8cd9
heartbeat: 2026-12-29T13:44:50Z (loop)
heartbeat: 2026-12-29T13:59:53Z (loop)
heartbeat: 2026-12-29T14:14:56Z (loop)
heartbeat: 2026-12-29T14:29:59Z (loop)
