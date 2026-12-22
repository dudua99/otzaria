DONE

# Real-app screenshots for #7976 item 3 — link target report: 3-way problem choice — Linux

Captured from the real Otzaria Linux desktop binary (`flutter test integration_test/shots_7976_test.dart -d linux`, GTK runner on Xvfb :99 + openbox, window captured with ImageMagick `import -window` by shot_watch.sh). No widget-test rendering. Real library v41. The dialog was opened through the REAL context menu of a רש"י commentary entry in בראשית: menu → "דווח על שגיאה" → submenu "על יעד הקישור". Note: a synthetic mouse right-click (tester.tapAt, secondary button, kind=mouse) did not open the menu under the test binding, so the menu was opened with the entry's own AppContextMenuRegionState.openMenuAt(position, kind: mouse) (the region's own open path; same menuBuilder → ContextMenuUtils.buildCommentaryContextMenu); the two menu entries were then tapped normally.

## Result (read from the widget tree, every shot)
| shot | state |
|---|---|
| 7976c_before_dialog.png (dev) | no choice control (choiceControl=0), target field 'היעד המדויק המוצע (חובה)' shown, 'שמור בתור לאוצריא' enabled=false |
| 7976c_after_default.png | choice control shown, selected=הגדרת היעד הנכון, target field shown, 'שמור בתור לאוצריא' enabled=false (empty target) |
| 7976c_after_not_a_link.png | after tapping 'זה לא קישור': selected=זה לא קישור, target field hidden (targetField=0), 'שמור בתור לאוצריא' **enabled=true** |
| 7976c_after_wrong_link.png | after tapping 'קישור לא נכון': selected=קישור לא נכון, target field hidden, 'שמור בתור לאוצריא' enabled=true |

Offline mode ON in both phases (so the button is 'שמור בתור לאוצריא'), sender email setting = qa@example.com (set before the dialog; logged senderEmail=qa@example.com). Light theme, Hebrew UI, no indexing toast/snackbar/progress indicator in any shot (logged). Report drafts table cleared before each phase (drafts before run: 0) so no leftover draft affects the dialog. Nothing was saved/sent.

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
x86_64
4
Mem:              15           0           6           0           9          15
/dev/vda        252G   33G   37G  48% /
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
Framework • revision ae9b586f34 (5 weeks ago) • 2026-11-18 17:01:07 -0800
Engine • hash 51379e6df48ea8ee7205623b90fe66491cad8df3 (revision 4d35714800) (1 months ago) • 2026-11-18 01:50:07.000Z
Tools • Dart 3.14.0 • DevTools 2.61.0
rustc 1.100.1 (20ddd0171 2026-11-25)
Ubuntu clang version 14.0.6
Build host: NATIVE Ubuntu 24.04 (no chroot/docker); WPE runtime SDK 2.48.7 x86_64 (sha256 ca7e706c…4bcaf verified; api.github.com 403 → release-URL fallback) in /opt/wpe-sdk
Extra libs in /opt/wpe-sdk/lib: libicu72 72.1-3ubuntu2, libavif15 0.11.1-1ubuntu2, libdav1d6 1.0.0-2 (Ubuntu lunar, old-releases), libjpeg.so.62 (libjpeg-turbo 2.1.5, -DWITH_SIMD=OFF); apt: libwoff1 libgstreamer-plugins-bad1.0-0 libgav1-1 libyuv0
Locale he_IL.UTF-8; Xvfb 1920x1080x24 + openbox; flutter run with LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he; RUST_BACKTRACE/RUST_LIB_BACKTRACE unset
NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
```
prepare_native_build_dependencies.py's CMakeCache had no CMAKE_INSTALL_PREFIX line; appended CMAKE_INSTALL_PREFIX:PATH=/root/shots7976/build/linux/x64/debug/bundle before the first build. `flutter pub get --enforce-lockfile` rewrote pubspec.lock quoting only (pdfrx ref quoted→unquoted); not committed anywhere.

## Code
- BEFORE = upstream/dev `f4a5074dc78cfa604caf20700db7bf02680f2625`
- AFTER = local branch shots-after-7976 (never pushed) `3818465cde469a220b919404fde9026dbf385a5d` = cherry-pick of cfb515ecd + 571617666 onto that dev (clean, no conflicts): 3818465cde תיקון issue #7976 — דיווח על קישור: זה לא קישור / קישור לא נכון / הגדרת היעד הנכון;0a0ed977b8 בדיקת אימות: דיווח על קישור שגוי בלי יעד נכון (issue #7976);
- Same Flutter 3.50.1, same library, same window 1920x1080 at (0,0), DPR 1.0. No app code changed for the shots; the test file is local only (untracked).

## Library
- SeforimLibrary `v41-20261126162443`: DB parts 9ab3a8f4…/ae0cd413… and whole .zst f768b8f8… verified → /root/.local/share/otzaria/books/seforim.db (sha256 of the .db: 6a22ba82dca03ac470cabd09295c0d81d8b555d88842a588eeeb488ec9c9bfb4); index parts 7420c6d0…/bcaaf635…, whole 2f5dbbec… verified → /root/.local/share/otzaria/index/ (53 files); library_loaded.marker. (No earlier library was on this machine.)

## PNGs (branch qa-shots/7976c-real, commit e3a2559566c14af716b220a05e56c21a7184daef, at root)
```
7976c_after_default.png 1920x1080 413214B
7976c_after_not_a_link.png 1920x1080 403040B
7976c_after_wrong_link.png 1920x1080 402980B
7976c_before_dialog.png 1920x1080 408748B
```
compare -metric AE: before_dialog vs after_default = 152576 px differ; after_not_a_link vs after_wrong_link = 13724 px.

## What did not go as planned
1. First BEFORE run (before the index was installed) aborted: the app started its own indexing (toast 'אינדוקס ספרים'), and the fallback direct dialog call used a context without a Navigator. The partial index and index.in_flight.json were deleted and the v41 index extracted; later runs showed no indexing text.
2. Sender email set before App init read back empty; it is set again after startup (logged qa@example.com).
3. The commentary pane was closed by default; the tab is opened with openCommentaryPane: true.
4. Synthetic right-click did not open the menu (see top); used the region's openMenuAt. BEFORE ran 5 times while building the test (only the last run's PNG/log is used); AFTER ran once. No FLUTTER ERROR lines in the final runs. Test exits with exit(0) after finished.txt, so flutter test reports 'did not complete' / EXIT 79 — expected for this harness.

## [SHOTS] log — BEFORE
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false offlineMode=true senderEmail=qa@example.com dark=false
before/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 reportDialogs=0
book "בראשית" id=1 lines=1584 activeCommentators=[רש"י על בראשית] linkLines=210 rashiLinks=939
showSplitView=true selectedIndex=null visibleIndices=[0, 1, 2, 3, 4] commentaryWidgets={TabbedCommentaryPanel: 1, CommentaryListBase: 1, CommentaryPanelToolbar: 1, _CommentaryGroupHeader: 1, _CommentaryLinkItem: 2, CommentaryContent: 2, CommentarySelectionTracker: 2, LaazCommentarySubBlock: 2}
screen=Screen.reading tabs=1 currentTab=0 richTexts=52 sample=[בראשית, ספרייה, איתור, עיון, חיפוש, כלים, הרחבות, הגדרות, מפרשים, קישורים, הערות, רש"י על בראשית, פרק א, פסוק א, בראשית]
commentary entries on screen: 2 selectedIndex=null
right-click on commentary entry heRef="רש"י על בראשית, א, א, א" index1=3 rect=L12 T261 R350 B734 at=Offset(181.0, 291.0)
mouse right-click did not open a menu; regions above entry=0; openMenuAt(mouse)
menu entry "דווח על שגיאה" found=1
submenu entry "על יעד הקישור" found=1
dialog opened via: real context menu of a רש"י entry (menu opened by AppContextMenuRegionState.openMenuAt (the region's own open path)) -> "דווח על שגיאה" -> "על יעד הקישור"
before/dialog dialogTexts=[, הצעת יעד מדויק לקישור, בראשית, , ההצעה תישלח לצוות אוצריא לבדיקת יעד הקישור. השינוי ייבחן ביד…, הצעת הקישור נשמרת במלואה. לשליחה ממחשב אחר יש לייצא סקריפט ש…, מקור הקישור, בראשית, פרק א, תווית הקישור, רש"י על בראשית, א, א, א, היעד הנוכחי, רש"י על בראשית, א, א, א, היעד המדויק המוצע (חובה), ציינו ספר, פרק או סימן ופסקה, או קישור לקטע המדויק, הסבר להצעת היעד (רשות), מה בקישור הנוכחי דורש שינוי?, , דואר אלקטרוני לחזרה אליך, name@example.com, מצב מנותק: הדיווח יישמר בתור לשליחה או להעברה, לאחר השלמת הש…, יש לציין יעד מדויק מוצע, עד 2000 תווים. אפשר לשמור טיוטה חלק…, השלך טיוטה, שמור טיוטה וצא זמנית, , שמור בתור לאוצריא]
before/dialog dialog=1 choiceControl=0 selected=null targetField=1 texts=[זה לא קישור:0, קישור לא נכון:0, הגדרת היעד הנכון:0, היעד המדויק המוצע (חובה):1] buttons=["השלך טיוטה" enabled=true, "שמור טיוטה וצא זמנית" enabled=true, "שמור בתור לאוצריא" enabled=false]
pre-shot 7976c_before_dialog navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 reportDialogs=1
ready 7976c_before_dialog window=1920x1080 view=1920x1080 dpr=1.0
finished
```
watch.log (before):
```
17:30:09 watching /tmp/shots_before
17:31:23 captured 7976c_before_dialog wid=8388611 size=1920x1080
17:31:24 finished
```

## [SHOTS] log — AFTER
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false offlineMode=true senderEmail=qa@example.com dark=false
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 reportDialogs=0
book "בראשית" id=1 lines=1584 activeCommentators=[רש"י על בראשית] linkLines=210 rashiLinks=939
showSplitView=true selectedIndex=null visibleIndices=[0, 1, 2, 3, 4] commentaryWidgets={TabbedCommentaryPanel: 1, CommentaryListBase: 1, CommentaryPanelToolbar: 1, _CommentaryGroupHeader: 1, _CommentaryLinkItem: 2, CommentaryContent: 2, CommentarySelectionTracker: 2, LaazCommentarySubBlock: 2}
screen=Screen.reading tabs=1 currentTab=0 richTexts=52 sample=[בראשית, ספרייה, איתור, עיון, חיפוש, כלים, הרחבות, הגדרות, מפרשים, קישורים, הערות, רש"י על בראשית, פרק א, פסוק א, בראשית]
commentary entries on screen: 2 selectedIndex=null
right-click on commentary entry heRef="רש"י על בראשית, א, א, א" index1=3 rect=L12 T261 R350 B734 at=Offset(181.0, 291.0)
mouse right-click did not open a menu; regions above entry=0; openMenuAt(mouse)
menu entry "דווח על שגיאה" found=1
submenu entry "על יעד הקישור" found=1
dialog opened via: real context menu of a רש"י entry (menu opened by AppContextMenuRegionState.openMenuAt (the region's own open path)) -> "דווח על שגיאה" -> "על יעד הקישור"
after/default dialogTexts=[, הצעת יעד מדויק לקישור, בראשית, , ההצעה תישלח לצוות אוצריא לבדיקת יעד הקישור. השינוי ייבחן ביד…, הצעת הקישור נשמרת במלואה. לשליחה ממחשב אחר יש לייצא סקריפט ש…, מקור הקישור, בראשית, פרק א, תווית הקישור, רש"י על בראשית, א, א, א, היעד הנוכחי, רש"י על בראשית, א, א, א, , זה לא קישור, , קישור לא נכון, , הגדרת היעד הנכון, היעד המדויק המוצע (חובה), ציינו ספר, פרק או סימן ופסקה, או קישור לקטע המדויק, הסבר להצעת היעד (רשות), מה בקישור הנוכחי דורש שינוי?, , דואר אלקטרוני לחזרה אליך, name@example.com, מצב מנותק: הדיווח יישמר בתור לשליחה או להעברה, לאחר השלמת הש…, יש לציין יעד מדויק מוצע, עד 2000 תווים. אפשר לשמור טיוטה חלק…, השלך טיוטה, שמור טיוטה וצא זמנית, , שמור בתור לאוצריא]
after/default dialog=1 choiceControl=1 selected=הגדרת היעד הנכון targetField=1 texts=[זה לא קישור:1, קישור לא נכון:1, הגדרת היעד הנכון:1, היעד המדויק המוצע (חובה):1] buttons=["השלך טיוטה" enabled=true, "שמור טיוטה וצא זמנית" enabled=true, "שמור בתור לאוצריא" enabled=false]
pre-shot 7976c_after_default navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 reportDialogs=1
ready 7976c_after_default window=1920x1080 view=1920x1080 dpr=1.0
after/not_a_link dialogTexts=[, הצעת יעד מדויק לקישור, בראשית, , ההצעה תישלח לצוות אוצריא לבדיקת יעד הקישור. השינוי ייבחן ביד…, הצעת הקישור נשמרת במלואה. לשליחה ממחשב אחר יש לייצא סקריפט ש…, מקור הקישור, בראשית, פרק א, תווית הקישור, רש"י על בראשית, א, א, א, היעד הנוכחי, רש"י על בראשית, א, א, א, , זה לא קישור, , קישור לא נכון, , הגדרת היעד הנכון, הסבר להצעת היעד (רשות), מה בקישור הנוכחי דורש שינוי?, , דואר אלקטרוני לחזרה אליך, name@example.com, מצב מנותק: הדיווח יישמר בתור לשליחה או להעברה, לאחר השלמת הש…, השלך טיוטה, שמור טיוטה וצא זמנית, , שמור בתור לאוצריא]
after/not_a_link dialog=1 choiceControl=1 selected=זה לא קישור targetField=0 texts=[זה לא קישור:1, קישור לא נכון:1, הגדרת היעד הנכון:1, היעד המדויק המוצע (חובה):0] buttons=["השלך טיוטה" enabled=true, "שמור טיוטה וצא זמנית" enabled=true, "שמור בתור לאוצריא" enabled=true]
pre-shot 7976c_after_not_a_link navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 reportDialogs=1
ready 7976c_after_not_a_link window=1920x1080 view=1920x1080 dpr=1.0
after/wrong_link dialogTexts=[, הצעת יעד מדויק לקישור, בראשית, , ההצעה תישלח לצוות אוצריא לבדיקת יעד הקישור. השינוי ייבחן ביד…, הצעת הקישור נשמרת במלואה. לשליחה ממחשב אחר יש לייצא סקריפט ש…, מקור הקישור, בראשית, פרק א, תווית הקישור, רש"י על בראשית, א, א, א, היעד הנוכחי, רש"י על בראשית, א, א, א, , זה לא קישור, , קישור לא נכון, , הגדרת היעד הנכון, הסבר להצעת היעד (רשות), מה בקישור הנוכחי דורש שינוי?, , דואר אלקטרוני לחזרה אליך, name@example.com, מצב מנותק: הדיווח יישמר בתור לשליחה או להעברה, לאחר השלמת הש…, השלך טיוטה, שמור טיוטה וצא זמנית, , שמור בתור לאוצריא]
after/wrong_link dialog=1 choiceControl=1 selected=קישור לא נכון targetField=0 texts=[זה לא קישור:1, קישור לא נכון:1, הגדרת היעד הנכון:1, היעד המדויק המוצע (חובה):0] buttons=["השלך טיוטה" enabled=true, "שמור טיוטה וצא זמנית" enabled=true, "שמור בתור לאוצריא" enabled=true]
pre-shot 7976c_after_wrong_link navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 reportDialogs=1
ready 7976c_after_wrong_link window=1920x1080 view=1920x1080 dpr=1.0
finished
```
watch.log (after):
```
17:31:33 watching /tmp/shots_after
17:34:00 captured 7976c_after_default wid=8388611 size=1920x1080
17:34:06 captured 7976c_after_not_a_link wid=8388611 size=1920x1080
17:34:12 captured 7976c_after_wrong_link wid=8388611 size=1920x1080
17:34:13 finished
```

## Test file used (local only, integration_test/shots_7976_test.dart)
```dart
// Local-only helper for the #7976 (item 3) screenshots (never committed).
// Drives the real Otzaria Linux app: open בראשית with רש"י, right-click a
// commentary entry -> "דווח על שגיאה" -> "על יעד הקישור" -> link target report
// dialog. shot_watch.sh captures the window.
// Run: flutter test integration_test/shots_7976_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/utils/link_target_report.dart';
import 'package:otzaria/text_book/view/error_report_dialog.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/controls/action_buttons.dart';
import 'package:otzaria/widgets/controls/segmented_control.dart';
import 'package:otzaria/widgets/misc/app_context_menu.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _rashi = 'רש"י על בראשית';

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Never _abort(String why, int code) {
  _note('ABORT: $why');
  File('$_dir/finished.txt').writeAsStringSync('fail');
  exit(code);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<bool> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
  bool throwOnTimeout = true,
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) {
      if (throwOnTimeout) throw StateError('timeout');
      return false;
    }
    await tester.pump(const Duration(milliseconds: 200));
  }
  return true;
}

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס'))
      (e.widget as RichText).text.toPlainText().trim(),
];

int _progressCount() =>
    find.byType(CircularProgressIndicator).evaluate().length +
    find.byType(LinearProgressIndicator).evaluate().length;

bool _uiCheck(String label, {bool allowDialog = false}) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final heOk = he.values.where((c) => c > 0).length >= 5;
  final enAny = en.values.any((c) => c > 0);
  final busy = _busyTexts();
  final prog = _progressCount();
  final snacks = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(TabbedReportDialog).evaluate().length;
  _note(
    '$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
    'indexingTexts=$busy progressIndicators=$prog '
    'snackbars=$snacks reportDialogs=$dialogs',
  );
  return heOk &&
      !enAny &&
      busy.isEmpty &&
      prog == 0 &&
      snacks == 0 &&
      (allowDialog ? dialogs == 1 : dialogs == 0);
}

Future<void> _shot(
  WidgetTester tester,
  String name, {
  bool allowDialog = false,
}) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  var ok = _uiCheck('pre-shot $name', allowDialog: allowDialog);
  final until = DateTime.now().add(const Duration(minutes: 3));
  while (!ok && DateTime.now().isBefore(until)) {
    await _pumpFor(tester, const Duration(seconds: 5));
    ok = _uiCheck('pre-shot $name (waiting)', allowDialog: allowDialog);
  }
  if (!ok) _abort('UI not clean before shot $name', 5);
  final size = await windowManager.getSize();
  final view = tester.view;
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

Future<void> _closeMenus(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(milliseconds: 400));
  }
}

/// State of the open report dialog, read from the widget tree.
void _dialogState(String label) {
  final dialog = find.byType(TabbedReportDialog);
  final seg = find.byKey(const ValueKey('link-problem-choice'));
  final field = find.byKey(const ValueKey('link-proposed-target-field'));
  final buttons = [
    for (final e in find
        .descendant(of: dialog, matching: find.byType(ActionButton))
        .evaluate())
      '"${(e.widget as ActionButton).text}" enabled=${(e.widget as ActionButton).onPressed != null}',
  ];
  String? selected;
  final segEls = seg.evaluate();
  if (segEls.isNotEmpty) {
    final w = segEls.first.widget;
    if (w is AppSegmentedControl) {
      final cur = w.currentValue;
      for (final o in w.options) {
        if (o.value == cur) selected = o.label;
      }
    }
  }
  final texts = <String>[
    for (final t in const [
      'זה לא קישור',
      'קישור לא נכון',
      'הגדרת היעד הנכון',
      'היעד המדויק המוצע (חובה)',
    ])
      '$t:${find.descendant(of: dialog, matching: find.text(t)).evaluate().length}',
  ];
  final dialogTexts = [
    for (final e in find
        .descendant(of: dialog, matching: find.byType(RichText))
        .evaluate())
      (e.widget as RichText).text.toPlainText().replaceAll('\n', ' ').trim(),
  ].where((t) => t.isNotEmpty).map((t) => t.length > 60 ? '${t.substring(0, 60)}…' : t).toList();
  _note('$label dialogTexts=$dialogTexts');
  _note(
    '$label dialog=${dialog.evaluate().length} choiceControl=${segEls.length} '
    'selected=$selected targetField=${field.evaluate().length} '
    'texts=$texts buttons=$buttons',
  );
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('link target report (#7976) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}\n${d.stack}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<String>(
      SettingsRepository.keySettingsLanguage,
      'he',
    );
    await Settings.setValue<String>(
      SettingsRepository.keyErrorReportSenderEmail,
      'qa@example.com',
    );
    final libPath = await AppPaths.getLibraryPath();
    final expected =
        '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note(
      'phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath',
    );
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    for (var i = 0; i < 10; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    await Settings.setValue<String>(
      SettingsRepository.keyErrorReportSenderEmail,
      'qa@example.com',
    );
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    await _closeMenus(tester);
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    settings.add(const UpdateOfflineMode(true));
    await Settings.setValue<bool>(SettingsRepository.keyOfflineMode, true);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} LC_ALL=${Platform.environment['LC_ALL']} '
      'LANGUAGE=${Platform.environment['LANGUAGE']} platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${settings.state.settingsLanguageCode} '
      'autoIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)} '
      'offlineMode=${Settings.getValue<bool>(SettingsRepository.keyOfflineMode)} '
      'senderEmail=${Settings.getValue<String>(SettingsRepository.keyErrorReportSenderEmail)} '
      'dark=${settings.state.isDarkMode}',
    );
    _uiCheck('$_phase/startup');
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setPosition(Offset.zero);
    await windowManager.setSize(const Size(1920, 1080));
    await _pumpFor(tester, const Duration(seconds: 2));

    // ---- open בראשית with רש"י through the app's tabs bloc
    final library = await DataRepository.instance.library;
    final book = library
        .getAllBooks()
        .whereType<TextBook>()
        .where((b) => b.title == 'בראשית')
        .firstOrNull;
    if (book == null) _abort('book בראשית not found', 4);
    final tab = TextBookTab(
      book: book,
      index: 0,
      commentators: const [],
      splitedView: true,
      showPageShapeView: false,
      openCommentaryPane: true,
    );
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _waitUntil(
      tester,
      () => tab.bloc.state is TextBookLoaded,
      timeout: const Duration(seconds: 120),
    );
    TextBookLoaded loaded() => tab.bloc.state as TextBookLoaded;
    await _waitUntil(
      tester,
      () => loaded().availableCommentators.contains(_rashi),
      timeout: const Duration(seconds: 60),
      throwOnTimeout: false,
    );
    tab.bloc.add(const UpdateCommentators([_rashi]));
    await _waitUntil(
      tester,
      () =>
          loaded().activeCommentators.contains(_rashi) &&
          !loaded().linksLoading,
      timeout: const Duration(seconds: 60),
      throwOnTimeout: false,
    );
    await _pumpFor(tester, const Duration(seconds: 6));
    final st = loaded();
    final rashiLinks = [
      for (final l in st.linksByLine.values.expand((x) => x))
        if (l.path2.contains('רש"י') || l.heRef.contains('רש"י')) l,
    ];
    _note(
      'book "${st.book.title}" id=${st.book.id} lines=${st.content.length} '
      'activeCommentators=${st.activeCommentators} linkLines=${st.linksByLine.length} '
      'rashiLinks=${rashiLinks.length}',
    );

    // ---- open the dialog through the real context menu of a commentary entry
    bool dialogOpen() => find.byType(TabbedReportDialog).evaluate().isNotEmpty;
    var openedVia = '';
    final items = find.byWidgetPredicate(
      (w) => w.runtimeType.toString() == '_CommentaryLinkItem',
    );
    final commentaryTypes = <String, int>{};
    for (final e in find.byWidgetPredicate((w) {
      final n = w.runtimeType.toString();
      return n.contains('Commentary') || n.contains('Commentar');
    }).evaluate()) {
      final n = e.widget.runtimeType.toString();
      commentaryTypes[n] = (commentaryTypes[n] ?? 0) + 1;
    }
    _note(
      'showSplitView=${loaded().showSplitView} selectedIndex=${loaded().selectedIndex} '
      'visibleIndices=${loaded().visibleIndices.take(5).toList()} commentaryWidgets=$commentaryTypes',
    );
    String strip(String t) => t.replaceAll(RegExp('[\u0591-\u05C7]'), '');
    final allTexts = [
      for (final e in find.byType(RichText).evaluate())
        strip((e.widget as RichText).text.toPlainText()),
    ];
    _note(
      'screen=${ctx.read<NavigationBloc>().state.currentScreen} tabs=${tabs.state.tabs.length} '
      'currentTab=${tabs.state.currentTabIndex} richTexts=${allTexts.length} '
      'sample=${allTexts.where((t) => t.trim().length > 3).take(25).map((t) => t.length > 40 ? t.substring(0, 40) : t).toList()}',
    );
    if (items.evaluate().isEmpty) {
      final verse = find.byWidgetPredicate(
        (w) => w is RichText && strip(w.text.toPlainText()).contains('בראשית ברא'),
      );
      _note('no entries yet; verse RichTexts=${verse.evaluate().length}; tapping first verse to select it');
      if (verse.evaluate().isNotEmpty) {
        await tester.tap(verse.first, warnIfMissed: false);
        await _pumpFor(tester, const Duration(seconds: 4));
      }
    }
    _note('commentary entries on screen: ${items.evaluate().length} selectedIndex=${loaded().selectedIndex}');
    Link? pickedLink;
    var menuVia = '';
    for (final e in items.evaluate()) {
      final link = (e.widget as dynamic).link as Link;
      final box = e.renderObject;
      if (box is! RenderBox || !box.hasSize || !box.attached) continue;
      final r = box.localToGlobal(Offset.zero) & box.size;
      if (!(link.path2.contains('רש"י') || link.heRef.contains('רש"י'))) {
        continue;
      }
      if (r.height < 10 || r.top < 0 || r.top > 900) continue;
      pickedLink = link;
      final at = Offset(r.center.dx, r.top + (r.height < 60 ? r.height / 2 : 30));
      _note(
        'right-click on commentary entry heRef="${link.heRef}" index1=${link.index1} '
        'rect=L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()} at=$at',
      );
      await tester.tapAt(
        at,
        buttons: kSecondaryMouseButton,
        kind: PointerDeviceKind.mouse,
      );
      await _waitUntil(
        tester,
        () => find.text('דווח על שגיאה', findRichText: true).evaluate().isNotEmpty,
        timeout: const Duration(seconds: 8),
        throwOnTimeout: false,
      );
      if (find.text('דווח על שגיאה', findRichText: true).evaluate().isEmpty) {
        final region = find.ancestor(
          of: find.byWidget(e.widget),
          matching: find.byType(AppContextMenuRegion),
        );
        _note('mouse right-click did not open a menu; regions above entry=${region.evaluate().length}; openMenuAt(mouse)');
        final inner = find.descendant(
          of: find.byWidget(e.widget),
          matching: find.byType(AppContextMenuRegion),
        );
        final rs = inner.evaluate().isNotEmpty ? inner : region;
        if (rs.evaluate().isNotEmpty) {
          final state = tester.state<AppContextMenuRegionState>(rs.first);
          state.openMenuAt(at, kind: PointerDeviceKind.mouse);
          await _waitUntil(
            tester,
            () => find.text('דווח על שגיאה', findRichText: true).evaluate().isNotEmpty,
            timeout: const Duration(seconds: 8),
            throwOnTimeout: false,
          );
          menuVia = 'AppContextMenuRegionState.openMenuAt (the region\'s own open path)';
        }
      } else {
        menuVia = 'mouse right-click (secondary button)';
      }
      break;
    }
    final reportRow = find.text('דווח על שגיאה', findRichText: true);
    _note('menu entry "דווח על שגיאה" found=${reportRow.evaluate().length}');
    if (reportRow.evaluate().isNotEmpty) {
      await tester.tap(reportRow.last);
      await _pumpFor(tester, const Duration(seconds: 2));
      final linkEntry = find.text('על יעד הקישור', findRichText: true);
      _note('submenu entry "על יעד הקישור" found=${linkEntry.evaluate().length}');
      if (linkEntry.evaluate().isNotEmpty) {
        await tester.tap(linkEntry.last);
        openedVia = 'real context menu of a רש"י entry (menu opened by $menuVia) -> "דווח על שגיאה" -> "על יעד הקישור"';
        await _waitUntil(
          tester,
          dialogOpen,
          timeout: const Duration(seconds: 30),
          throwOnTimeout: false,
        );
      }
    }
    if (!dialogOpen()) {
      await _closeMenus(tester);
      final link = pickedLink ?? (rashiLinks.isNotEmpty ? rashiLinks.first : null);
      if (link == null) _abort('no רש"י link', 6);
      final lc = linkTargetReportContextForText(loaded(), link);
      if (lc == null) _abort('no link context', 6);
      openedVia =
          'direct call ErrorReportHelper.showLinkTargetReportDialog(linkTargetReportContextForText(state, link))';
      ErrorReportHelper.showLinkTargetReportDialog(
        context: tester.element(find.byType(Scaffold).last),
        linkContext: lc,
        fontSize: settings.state.fontSize,
      );
      await _waitUntil(
        tester,
        dialogOpen,
        timeout: const Duration(seconds: 30),
        throwOnTimeout: false,
      );
    }
    if (!dialogOpen()) _abort('report dialog did not open', 7);
    _note('dialog opened via: $openedVia');
    await _pumpFor(tester, const Duration(seconds: 3));

    if (_phase == 'before') {
      _dialogState('before/dialog');
      await _shot(tester, '7976c_before_dialog', allowDialog: true);
    } else {
      _dialogState('after/default');
      await _shot(tester, '7976c_after_default', allowDialog: true);
      await tester.tap(
        find.descendant(
          of: find.byKey(const ValueKey('link-problem-choice')),
          matching: find.text('זה לא קישור'),
        ),
      );
      await _pumpFor(tester, const Duration(seconds: 1));
      _dialogState('after/not_a_link');
      await _shot(tester, '7976c_after_not_a_link', allowDialog: true);
      await tester.tap(
        find.descendant(
          of: find.byKey(const ValueKey('link-problem-choice')),
          matching: find.text('קישור לא נכון'),
        ),
      );
      await _pumpFor(tester, const Duration(seconds: 1));
      _dialogState('after/wrong_link');
      await _shot(tester, '7976c_after_wrong_link', allowDialog: true);
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
    exit(0);
  });
}
```

run.sh:
```bash
#!/bin/bash
# usage: run.sh <phase>
P=$1
. /root/env7976.sh
export DISPLAY=:99
rm -rf /tmp/shots_$P; mkdir -p /tmp/shots_$P /root/run7976/out
bash /root/run7976/shot_watch.sh /tmp/shots_$P /root/run7976/out $P &
sqlite3 /root/.local/share/otzaria/databases/user_state.db "delete from report_draft_attachments; delete from report_drafts;"
echo "drafts before run: $(sqlite3 /root/.local/share/otzaria/databases/user_state.db "select count(*) from report_drafts")" > /root/run7976/drafts_$P.txt
cd /root/shots7976
flutter test integration_test/shots_7976_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=/tmp/shots_$P --dart-define=PHASE=$P > /root/run7976/run_$P.log 2>&1
echo "EXIT $?" >> /root/run7976/run_$P.log
touch /tmp/shots_$P/finished.txt
```

shot_watch.sh:
```bash
#!/bin/bash
# usage: shot_watch.sh <shots_dir> <out_dir> <phase>
D=$1; O=$2; P=$3; mkdir -p "$D" "$O"; L="$D/watch.log"
echo "$(date +%T) watching $D" >> "$L"
while true; do
  for f in "$D"/ready_*.txt; do
    [ -e "$f" ] || continue
    n=$(basename "$f" .txt); n=${n#ready_}
    [ -e "$D/done_$n.txt" ] && continue
    wid=$(xdotool search --onlyvisible --class otzaria 2>/dev/null | tail -1)
    [ -z "$wid" ] && wid=$(xdotool search --onlyvisible --name -i otzaria 2>/dev/null | tail -1)
    sleep 1
    if [ -n "$wid" ]; then import -window "$wid" "$O/$n.png"; else import -window root "$O/$n.png"; wid=root; fi
    echo "$(date +%T) captured $n wid=$wid size=$(identify -format '%wx%h' "$O/$n.png")" >> "$L"
    echo ok > "$D/done_$n.txt"
  done
  [ -e "$D/finished.txt" ] && { echo "$(date +%T) finished" >> "$L"; exit 0; }
  sleep 0.5
done
```
