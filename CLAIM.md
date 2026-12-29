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
---
2026-12-29T14:39:18Z
interrupted: run time limit (3h) reached during the full-suite shards
wip: wip/fix-split29d 9c1813b56 (5 commits, all proofs except full suite + Xvfb done)
shard results (dir, branch, base) — all equal so far, failures identical (env: root in container):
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
shard: test/empty_library	+252 -1	fail:1#48ad6d2e	+252 -1	fail:1#48ad6d2e
shard: test/external_catalog	+63	fail:0#d41d8cd9	+63	fail:0#d41d8cd9
shard: test/find_ref	+1377 ~6	fail:0#d41d8cd9	+1377 ~6	fail:0#d41d8cd9
shard: test/fixtures	no tests
shard: test/goldens	+1 ~33	fail:0#d41d8cd9	+1 ~33	fail:0#d41d8cd9
shard: test/helpers	+7	fail:0#d41d8cd9	+7	fail:0#d41d8cd9
shard: test/history	+195	fail:0#d41d8cd9	+195	fail:0#d41d8cd9
shard: test/indexing	+554	fail:0#d41d8cd9	+554	fail:0#d41d8cd9
shard: test/installer	+450 ~130 -3	fail:3#c1513f86	+450 ~130 -3	fail:3#c1513f86
shard: test/library	+453	fail:0#d41d8cd9	+453	fail:0#d41d8cd9
shard: test/library_update	+797 ~4 -4	fail:4#8ad8bec2	+797 ~4 -4	fail:4#8ad8bec2
shard: test/macos	+3 ~1	fail:0#d41d8cd9	+3 ~1	fail:0#d41d8cd9
shard: test/migration	+381 ~2 -3	fail:3#5a284101	+381 ~2 -3	fail:3#5a284101
shard: test/models	+172	fail:0#d41d8cd9	+172	fail:0#d41d8cd9
shard: test/navigation	+830 -1	fail:1#d7da02da	+830 -1	fail:1#d7da02da
shard: test/pdf_book	+1315	fail:0#d41d8cd9	+1315	fail:0#d41d8cd9
shard: test/perf	+12	fail:0#d41d8cd9	+12	fail:0#d41d8cd9
shard: test/personal_notes	+1005 ~2	fail:0#d41d8cd9	+1005 ~2	fail:0#d41d8cd9
remaining shards: test/pdf_book (branch +1305..? done on branch, base interrupted) and everything after test/personal_notes alphabetically (plugins, printing, ... widgets, test/ROOT)
next:
1. continue shards with the script above (it skips shards listed in the tsv: recreate the tsv from the 'shard:' lines)
2. proof 5: Xvfb start of the app, open the calendar screen and the font picker in settings, log only, no FLUTTER ERROR
3. prbody/split29d-fix: TABLE.tsv + BODY.md below + VERDICT.md (READY line 1 if all equal)
skipped files: system_settings_tab.dart + shortcuts_settings_tab.dart (open PR #3036 touches both)
TABLE.tsv:
קובץ מקורי	שורות לפני	שורות אחרי	קובץ חדש	שורות	מה עבר לשם	commit
lib/theme/app_fonts.dart	1632	1523	lib/theme/font_models.dart	114	מחלקות הנתונים של הגופנים: FontCategory, FontInfo, SystemFontScanResult, SystemFontFamilyFaces. app_fonts.dart מייצא אותן הלאה, כך שאף קורא לא השתנה	4c88f9067
lib/theme/app_fonts.dart	1523	1231	lib/theme/sfnt_font_coverage.dart	296	קריאת טבלאות SFNT: האם הגופן מכסה עברית, טעמים ורווח, אילו סקריפטים הוא מכסה, והאם הוא serif או sans-serif. השמות _sfnt* הפכו לפונקציות sfnt* ברמת הקובץ	7f0a5ded6
lib/theme/app_fonts.dart	1231	1130	lib/theme/system_font_family_accumulator.dart	107	צבירת ה-faces של כל משפחה בזמן סריקת גופני המערכת ובחירת ה-face הרגיל והבולד. שינויי שמות: _FamilyAccumulator→SystemFontFamilyAccumulator, _FontFaceInfo→SystemFontFaceStyle, _faceKey→systemFontFaceKey, _splitFaceKey→splitSystemFontFaceKey	e0e602dda
lib/tools/calendar/widgets/calendar_times_panel.dart	1387	1278	lib/tools/calendar/widgets/calendar_time_entry.dart	114	מודלי זמני הלוח (CalendarTimeEntry, CalendarTimeAlertOption) והבנייה שלהם מהגדרת זמן: entryFromZmanDefinition, ו-_pairedEntry ששמו עכשיו pairedCalendarTimeEntry. הפאנל מייצא אותם הלאה	e94616bbd
lib/tools/calendar/widgets/calendar_times_panel.dart	1278	757	lib/tools/calendar/widgets/zman_card.dart	536	כרטיס זמן בודד בגריד, עם השורה המשותפת, הצבעים, המקטעים, פורמט דקות ההתראה והפעלת פעולת ההתראה ברקע. שינויי שמות: _ZmanCard→ZmanCard (נוסף super.key בגלל כלל ה-lint לווידג׳ט ציבורי), _ZmanRowLayout→ZmanRowLayout, _runZmanAlertOp→runZmanAlertOp	9c1813b56
BODY.md draft (replace FULLSUITE with the full-suite line):
## פיצול קבצים ארוכים (split29d)

הקוד רק עבר ממקום למקום. אין שינוי התנהגות.

| קובץ | לפני | אחרי | קבצים חדשים |
|---|---|---|---|
| `lib/theme/app_fonts.dart` | 1632 | 1130 | `font_models.dart` (114), `sfnt_font_coverage.dart` (296), `system_font_family_accumulator.dart` (107) |
| `lib/tools/calendar/widgets/calendar_times_panel.dart` | 1387 | 757 | `calendar_time_entry.dart` (114), `zman_card.dart` (536) |

הטבלה המלאה, שורה לכל commit, נמצאת ב-TABLE.tsv.

### מה עבר לאן
- **font_models.dart**: מחלקות הנתונים של הגופנים (`FontCategory`, `FontInfo`, `SystemFontScanResult`, `SystemFontFamilyFaces`). `app_fonts.dart` מייצא אותן, כך שכל ה-imports הקיימים ממשיכים לעבוד.
- **sfnt_font_coverage.dart**: קריאת טבלאות SFNT. הקובץ בודק כיסוי של עברית, טעמים, רווח וסקריפטים, ומסווג serif / sans-serif. אלה פונקציות טהורות על בתים, בלי מצב משותף.
- **system_font_family_accumulator.dart**: צבירת ה-faces של משפחה בזמן הסריקה, ובחירת ה-face הרגיל והבולד.
- **calendar_time_entry.dart**: מודלי זמני הלוח והבנייה שלהם מהגדרת זמן. `calendar_times_panel.dart` מייצא אותם.
- **zman_card.dart**: כרטיס זמן בגריד, עם השורה המשותפת, הצבעים, המקטעים ופעולת ההתראה.

### שינויי שמות
שמות פרטיים שעברו לקובץ אחרי באותה תיקייה, ולכן נעשו ציבוריים:
- `_sfntSupportsHebrew`, `_sfntScripts`, `_sfntSupportsTaamim`, `_sfntMapsSpace`, `_sfntCoversAny`, `_sfntCategory` → אותם שמות בלי הקו התחתון. הן עברו ממתודות סטטיות של `AppFonts` לפונקציות ברמת הקובץ.
- `_FamilyAccumulator` → `SystemFontFamilyAccumulator`
- `_FontFaceInfo` → `SystemFontFaceStyle`
- `_faceKey` → `systemFontFaceKey`
- `_splitFaceKey` → `splitSystemFontFaceKey`
- `_pairedEntry` → `pairedCalendarTimeEntry` (גם בשתי הערות שמזכירות את השם)
- `_ZmanCard` → `ZmanCard` (נוסף `super.key`, כי כלל ה-lint `use_key_in_widget_constructors` חל על ווידג'ט ציבורי)
- `_ZmanRowLayout` → `ZmanRowLayout`
- `_runZmanAlertOp` → `runZmanAlertOp`

### מה לא פוצל ולמה
- `system_settings_tab.dart` ו-`shortcuts_settings_tab.dart` לא פוצלו, כי PR #3036 הפתוח נוגע בשניהם.
- `AppFonts` נשאר 1130 שורות. זו מחלקה אחת שכל המתודות בה חולקות את המטמונים הסטטיים הפרטיים שלה (`_systemFamiliesCache`, `_loadingSystemFonts` ועוד). פיצול נוסף היה דורש `part` בלי גבול אמיתי.
- `_MoladCard` (כ-70 שורות) נשאר בפאנל, שכבר בטווח היעד.

## בדיקות
- `split_check.py upstream/dev HEAD`: כל שורה ש-MISSING או ADDED היא אחת מאלה:
  - שינויי השמות שלמעלה;
  - הסרת `static` כשמתודה הפכה לפונקציה;
  - שלוש שבירות שורה של `dart format` (`encDirSize`, החתימה של `_isBoldSibling` ו-`) {`), בגלל שמות ארוכים יותר או הזחה קטנה יותר;
  - `as zmanim_helpers;` (ה-import כפול ב-zman_card.dart);
  - `super.key`.
- מספר ההפניות ב-lib ו-test, בלי שורות import, זהה לפני ואחרי: FontCategory 49, FontInfo 39, SystemFontScanResult 22, SystemFontFamilyFaces 29, debugSfntCategory 11, CalendarTimeEntry 24, CalendarTimeAlertOption 11, entryFromZmanDefinition 7, CalendarTimesPanel 12.
- `flutter analyze` על כל הפרויקט: נקי. `dart format`: נקי. `tool/ui_lint_cli.dart`: 0 הפרות חדשות, ו-baseline.json לא השתנה.
- כל הבדיקות שנוגעות בלוח או בגופנים (206 קבצים): בענף 4643 עברו, 24 דולגו, 1 נכשלה. ב-dev אותו הדבר בדיוק. הכישלון היחיד (`plugin_bridge_adapter_test`: "כשל באמצע הכתיבה אינו פוגע בקובץ הקיים") נובע מריצה כ-root בסביבת הענן.
FULLSUITE

<!-- SUITE -->
