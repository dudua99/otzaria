DONE

# Real-app screenshots for #6877 (feat/find-ref-death-year-order-6877) — Linux

Real Otzaria Linux desktop binary (`flutter test integration_test/shots_6877_test.dart -d linux`, Xvfb :99 + openbox), window captured by shot_watch.sh (ImageMagick import). No widget-test rendering.

## Environment
Same machine/session as prbody/6821-shots (Ubuntu 24.04 native, Flutter 3.50.1, rustc 1.100.1, clang 14, WPE SDK 2.48.7 + lunar libs, he_IL.UTF-8, RUST_BACKTRACE unset).

Biographies: the repo has only assets/bio/.gitkeep; release builds get the data from the CI action .github/actions/fetch-biographies. Without it every death year is null and the feature does nothing (the first BEFORE run showed that). I fetched exactly what that action fetches into the local shots worktree (never committed):
```
15d6c011ff706b5861a6249d7206de0250ea345c4d5c2e8492bf5ae83e423e9a  assets/bio/biographies-app.json.gz
c21c21d2700861676e24e9d55c05ab784551cbbb6768cca95d99a50228ed0371  assets/bio/author_biographies.json
biographies-app.json.gz <- github.com/Otzaria/toldot-gedolei-yisrael/releases/latest/download/biographies-app.json.gz
author_biographies.json <- raw.githubusercontent.com/Otzaria/otzaria-library/main/author_biographies.json
```

## Code
- BEFORE = upstream/dev 7c164843271670bcfc3399dd6a81932d75283701
- AFTER = branch head e9e5826a3 (= upstream/dev + a3eadf403 test + e9e5826a3 fix)
- Library v41-20261126162443 (DB + index, sha256 verified). Window 1280x800, DPR 1.0, light theme, tour skipped, auto-index off.

## State
Nav rail "איתור" → FindRefDialog. Type "שולחן ערוך", wait for results, wait 10 s (background loads), clear the field and type again, wait 3 s, then capture. Same steps in both phases. The log lists every result with its death year (BookChronologyRepository.forBooks; this exists on dev too) and orderIndex.

## Result
- Both phases: 29 results, and the same set of bookIds (diff of the sorted bookId lists is empty).
- Rows 1-6 (the Shulchan Aruch parts and שולחן ערוך הרב) are identical.
- Rows 7-16 (Orach Chaim commentators, orderIndex 10). BEFORE: 1939, 1733, 1667, 1939, 1840, 1671, 1869, 1689, 1823, 1797. AFTER: 1667, 1671, 1689, 1733, 1797, 1823, 1840, 1869, 1939, 1939.
- Rows 17-29 (Yoreh De'ah, orderIndex 15): AFTER is ascending, and the three books with no known year (שפתי כהן, פתחי תשובה, נקודות הכסף) are last.
- An earlier AFTER build had the death year inside the relevance keys. That split the relevance-tie group, so the result cap returned 22 results instead of 29. It was rejected and the key moved between relevance and display order; this report is for the final version only.

## PNGs (qa-shots/6877-real f66cd4ec2fc341ef04c9a84d1598b7c2cab9c3fe)
```
after_findref.png 1280x800
before_findref.png 1280x800
findref_before_after.png 1544x480
```

## [SHOTS] log — before
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; open=0 dark=false searchShowPreview=true
nav rail item "איתור": items=1 iconButtons=1
find-ref dialog open=true
find-ref query="שולחן ערוך" refs=29
ref 1: "שולחן ערוך, הקדמה" reference="שולחן ערוך, הקדמה" bookId=381 deathYear=null orderIndex=5.0
ref 2: "שולחן ערוך, אורח חיים" reference="שולחן ערוך, אורח חיים" bookId=382 deathYear=1575 orderIndex=10.0
ref 3: "שולחן ערוך, יורה דעה" reference="שולחן ערוך, יורה דעה" bookId=383 deathYear=1575 orderIndex=15.0
ref 4: "שולחן ערוך, אבן העזר" reference="שולחן ערוך, אבן העזר" bookId=384 deathYear=1575 orderIndex=20.0
ref 5: "שולחן ערוך, חושן משפט" reference="שולחן ערוך, חושן משפט" bookId=385 deathYear=1575 orderIndex=25.0
ref 6: "שולחן ערוך הרב" reference="שולחן ערוך הרב" bookId=3896 deathYear=1812 orderIndex=32.0
ref 7: "קול יעקב על שולחן ערוך" reference="קול יעקב על שולחן ערוך" bookId=3829 deathYear=1939 orderIndex=10.0
ref 8: "חק יעקב על שולחן ערוך אורח חיים" reference="חק יעקב על שולחן ערוך אורח חיים" bookId=3872 deathYear=1733 orderIndex=10.0
ref 9: "טורי זהב על שולחן ערוך אורח חיים" reference="טורי זהב על שולחן ערוך אורח חיים" bookId=3843 deathYear=1667 orderIndex=10.0
ref 10: "כף החיים על שולחן ערוך אורח חיים" reference="כף החיים על שולחן ערוך אורח חיים" bookId=3819 deathYear=1939 orderIndex=10.0
ref 11: "אשל אברהם על שולחן ערוך אורח חיים" reference="אשל אברהם על שולחן ערוך אורח חיים" bookId=3814 deathYear=1840 orderIndex=10.0
ref 12: "באר הגולה על שולחן ערוך אורח חיים" reference="באר הגולה על שולחן ערוך אורח חיים" bookId=3848 deathYear=1671 orderIndex=10.0
ref 13: "חכמת שלמה על שולחן ערוך, אורח חיים" reference="חכמת שלמה על שולחן ערוך, אורח חיים" bookId=3826 deathYear=1869 orderIndex=10.0
ref 14: "עטרת זקנים על שולחן ערוך אורח חיים" reference="עטרת זקנים על שולחן ערוך אורח חיים" bookId=3874 deathYear=1689 orderIndex=10.0
ref 15: "שערי תשובה על שולחן ערוך אורח חיים" reference="שערי תשובה על שולחן ערוך אורח חיים" bookId=3810 deathYear=1823 orderIndex=10.0
ref 16: "ביאור הגר"א על שולחן ערוך אורח חיים" reference="ביאור הגר"א על שולחן ערוך אורח חיים" bookId=3816 deathYear=1797 orderIndex=10.0
ref 17: "פלתי על שולחן ערוך יורה דעה" reference="פלתי על שולחן ערוך יורה דעה" bookId=3823 deathYear=1764 orderIndex=15.0
ref 18: "כרתי על שולחן ערוך יורה דעה" reference="כרתי על שולחן ערוך יורה דעה" bookId=3858 deathYear=1764 orderIndex=15.0
ref 19: "שפתי כהן על שולחן ערוך יורה דעה" reference="שפתי כהן על שולחן ערוך יורה דעה" bookId=3855 deathYear=null orderIndex=15.0
ref 20: "טורי זהב על שולחן ערוך יורה דעה" reference="טורי זהב על שולחן ערוך יורה דעה" bookId=3841 deathYear=1667 orderIndex=15.0
ref 21: "יד אברהם על שולחן ערוך יורה דעה" reference="יד אברהם על שולחן ערוך יורה דעה" bookId=3808 deathYear=1848 orderIndex=15.0
ref 22: "כף החיים על שולחן ערוך יורה דעה" reference="כף החיים על שולחן ערוך יורה דעה" bookId=3820 deathYear=1939 orderIndex=15.0
ref 23: "באר הגולה על שולחן ערוך יורה דעה" reference="באר הגולה על שולחן ערוך יורה דעה" bookId=3845 deathYear=1671 orderIndex=15.0
ref 24: "פתחי תשובה על שולחן ערוך יורה דעה" reference="פתחי תשובה על שולחן ערוך יורה דעה" bookId=3870 deathYear=null orderIndex=15.0
ref 25: "ביאור הגר"א על שולחן ערוך יורה דעה" reference="ביאור הגר"א על שולחן ערוך יורה דעה" bookId=3818 deathYear=1797 orderIndex=15.0
ref 26: "נקודות הכסף על שולחן ערוך יורה דעה" reference="נקודות הכסף על שולחן ערוך יורה דעה" bookId=3838 deathYear=null orderIndex=15.0
ref 27: "תורת השלמים על שולחן ערוך יורה דעה" reference="תורת השלמים על שולחן ערוך יורה דעה" bookId=3834 deathYear=1733 orderIndex=15.0
ref 28: "תפארת ישראל על שולחן ערוך יורה דעה" reference="תפארת ישראל על שולחן ערוך יורה דעה" bookId=3844 deathYear=1764 orderIndex=15.0
ref 29: "חדושי הלכות נדה על שולחן ערוך יורה דעה" reference="חדושי הלכות נדה על שולחן ערוך יורה דעה" bookId=3832 deathYear=1764 orderIndex=15.0
before/findref navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
pre-shot findref navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready findref window=1280x800 view=1280x800 dpr=1.0
finished
```
## watch.log before
```
11:16:06 watching /tmp/shots_6877_before
11:17:19 captured findref wid=8388611 size=1280x800
11:17:20 finished
```
## [SHOTS] log — after
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
after/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; open=0 dark=false searchShowPreview=true
nav rail item "איתור": items=1 iconButtons=1
find-ref dialog open=true
find-ref query="שולחן ערוך" refs=29
ref 1: "שולחן ערוך, הקדמה" reference="שולחן ערוך, הקדמה" bookId=381 deathYear=null orderIndex=5.0
ref 2: "שולחן ערוך, אורח חיים" reference="שולחן ערוך, אורח חיים" bookId=382 deathYear=1575 orderIndex=10.0
ref 3: "שולחן ערוך, יורה דעה" reference="שולחן ערוך, יורה דעה" bookId=383 deathYear=1575 orderIndex=15.0
ref 4: "שולחן ערוך, אבן העזר" reference="שולחן ערוך, אבן העזר" bookId=384 deathYear=1575 orderIndex=20.0
ref 5: "שולחן ערוך, חושן משפט" reference="שולחן ערוך, חושן משפט" bookId=385 deathYear=1575 orderIndex=25.0
ref 6: "שולחן ערוך הרב" reference="שולחן ערוך הרב" bookId=3896 deathYear=1812 orderIndex=32.0
ref 7: "טורי זהב על שולחן ערוך אורח חיים" reference="טורי זהב על שולחן ערוך אורח חיים" bookId=3843 deathYear=1667 orderIndex=10.0
ref 8: "באר הגולה על שולחן ערוך אורח חיים" reference="באר הגולה על שולחן ערוך אורח חיים" bookId=3848 deathYear=1671 orderIndex=10.0
ref 9: "עטרת זקנים על שולחן ערוך אורח חיים" reference="עטרת זקנים על שולחן ערוך אורח חיים" bookId=3874 deathYear=1689 orderIndex=10.0
ref 10: "חק יעקב על שולחן ערוך אורח חיים" reference="חק יעקב על שולחן ערוך אורח חיים" bookId=3872 deathYear=1733 orderIndex=10.0
ref 11: "ביאור הגר"א על שולחן ערוך אורח חיים" reference="ביאור הגר"א על שולחן ערוך אורח חיים" bookId=3816 deathYear=1797 orderIndex=10.0
ref 12: "שערי תשובה על שולחן ערוך אורח חיים" reference="שערי תשובה על שולחן ערוך אורח חיים" bookId=3810 deathYear=1823 orderIndex=10.0
ref 13: "אשל אברהם על שולחן ערוך אורח חיים" reference="אשל אברהם על שולחן ערוך אורח חיים" bookId=3814 deathYear=1840 orderIndex=10.0
ref 14: "חכמת שלמה על שולחן ערוך, אורח חיים" reference="חכמת שלמה על שולחן ערוך, אורח חיים" bookId=3826 deathYear=1869 orderIndex=10.0
ref 15: "קול יעקב על שולחן ערוך" reference="קול יעקב על שולחן ערוך" bookId=3829 deathYear=1939 orderIndex=10.0
ref 16: "כף החיים על שולחן ערוך אורח חיים" reference="כף החיים על שולחן ערוך אורח חיים" bookId=3819 deathYear=1939 orderIndex=10.0
ref 17: "טורי זהב על שולחן ערוך יורה דעה" reference="טורי זהב על שולחן ערוך יורה דעה" bookId=3841 deathYear=1667 orderIndex=15.0
ref 18: "באר הגולה על שולחן ערוך יורה דעה" reference="באר הגולה על שולחן ערוך יורה דעה" bookId=3845 deathYear=1671 orderIndex=15.0
ref 19: "תורת השלמים על שולחן ערוך יורה דעה" reference="תורת השלמים על שולחן ערוך יורה דעה" bookId=3834 deathYear=1733 orderIndex=15.0
ref 20: "פלתי על שולחן ערוך יורה דעה" reference="פלתי על שולחן ערוך יורה דעה" bookId=3823 deathYear=1764 orderIndex=15.0
ref 21: "כרתי על שולחן ערוך יורה דעה" reference="כרתי על שולחן ערוך יורה דעה" bookId=3858 deathYear=1764 orderIndex=15.0
ref 22: "תפארת ישראל על שולחן ערוך יורה דעה" reference="תפארת ישראל על שולחן ערוך יורה דעה" bookId=3844 deathYear=1764 orderIndex=15.0
ref 23: "חדושי הלכות נדה על שולחן ערוך יורה דעה" reference="חדושי הלכות נדה על שולחן ערוך יורה דעה" bookId=3832 deathYear=1764 orderIndex=15.0
ref 24: "ביאור הגר"א על שולחן ערוך יורה דעה" reference="ביאור הגר"א על שולחן ערוך יורה דעה" bookId=3818 deathYear=1797 orderIndex=15.0
ref 25: "יד אברהם על שולחן ערוך יורה דעה" reference="יד אברהם על שולחן ערוך יורה דעה" bookId=3808 deathYear=1848 orderIndex=15.0
ref 26: "כף החיים על שולחן ערוך יורה דעה" reference="כף החיים על שולחן ערוך יורה דעה" bookId=3820 deathYear=1939 orderIndex=15.0
ref 27: "שפתי כהן על שולחן ערוך יורה דעה" reference="שפתי כהן על שולחן ערוך יורה דעה" bookId=3855 deathYear=null orderIndex=15.0
ref 28: "פתחי תשובה על שולחן ערוך יורה דעה" reference="פתחי תשובה על שולחן ערוך יורה דעה" bookId=3870 deathYear=null orderIndex=15.0
ref 29: "נקודות הכסף על שולחן ערוך יורה דעה" reference="נקודות הכסף על שולחן ערוך יורה דעה" bookId=3838 deathYear=null orderIndex=15.0
after/findref navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
pre-shot findref navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready findref window=1280x800 view=1280x800 dpr=1.0
finished
```
## watch.log after
```
11:17:20 watching /tmp/shots_6877_after
11:18:26 captured findref wid=8388611 size=1280x800
11:18:27 finished
```

## Test file (local only, integration_test/shots_6877_test.dart)
```dart
// Local-only helper for the #6877 screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_6877_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|mid|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/book_common/repository/book_chronology_repository.dart';
import 'package:otzaria/find_ref/bloc/find_ref_bloc.dart';
import 'package:otzaria/find_ref/bloc/find_ref_state.dart';
import 'package:otzaria/find_ref/view/find_ref_dialog.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/search/view/enhanced_search_field.dart';
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:otzaria/search/view/search_results_layout.dart';
import 'package:otzaria/search/view/tantivy_search_results.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/combined_tab.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/controls/action_buttons.dart';
import 'package:otzaria/widgets/layout/adaptive_side_pane.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _query = 'שולחן ערוך';
const _only600 = bool.fromEnvironment('ONLY600');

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
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס') ||
        (e.widget as RichText).text.toPlainText().toLowerCase().contains(
          'index',
        ))
      (e.widget as RichText).text.toPlainText().trim(),
];

int _progressCount() =>
    find.byType(CircularProgressIndicator).evaluate().length +
    find.byType(LinearProgressIndicator).evaluate().length;

bool _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final heOk = he.values.where((c) => c > 0).length >= 5;
  final enAny = en.values.any((c) => c > 0);
  final busy = _busyTexts();
  final prog = _progressCount();
  final snacks = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(Dialog).evaluate().length;
  _note(
    '$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
    'indexingTexts=$busy progressIndicators=$prog '
    'snackbars=$snacks dialogs=$dialogs',
  );
  return heOk && !enAny && busy.isEmpty && prog == 0 && snacks == 0 && dialogs <= 1;
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  var ok = _uiCheck('pre-shot $name');
  final until = DateTime.now().add(const Duration(minutes: 3));
  while (!ok && DateTime.now().isBefore(until)) {
    await _pumpFor(tester, const Duration(seconds: 5));
    ok = _uiCheck('pre-shot $name (waiting)');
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

String _r(Rect? r) => r == null
    ? '-'
    : !r.isFinite
    ? 'nonFinite'
    : 'L${r.left.toStringAsFixed(1)} T${r.top.toStringAsFixed(1)} R${r.right.toStringAsFixed(1)} B${r.bottom.toStringAsFixed(1)} (w${r.width.toStringAsFixed(1)})';

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

Rect? _firstRect(Finder f) {
  final els = f.evaluate().toList();
  return els.isEmpty ? null : _rectOf(els.first);
}

Future<void> _closeMenus(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(milliseconds: 400));
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('find-ref death year order (#6877) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    final idxPath = await AppPaths.getIndexPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note(
      'phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath index=$idxPath',
    );
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    for (var i = 0; i < 10; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
    }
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
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} LC_ALL=${Platform.environment['LC_ALL']} '
      'LANGUAGE=${Platform.environment['LANGUAGE']} platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${settings.state.settingsLanguageCode} '
      'autoIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)}',
    );
    _uiCheck('$_phase/startup');
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
    await _pumpFor(tester, const Duration(seconds: 3));
    _note(
      'tabs closed; open=${tabs.state.tabs.length} dark=${settings.state.isDarkMode} '
      'searchShowPreview=${settings.state.searchShowPreview}',
    );
    if (!settings.state.searchShowPreview) {
      settings.add(const UpdateSearchShowPreview(true));
      await _pumpFor(tester, const Duration(seconds: 1));
      _note('searchShowPreview set -> ${settings.state.searchShowPreview}');
    }

    // ---- איתור: nav rail "איתור" → dialog
    final navFind = find.text('איתור');
    final navItem = find.ancestor(of: navFind.first, matching: find.byType(NavRailItem));
    final navBtn = find.descendant(of: navItem, matching: find.byType(IconButton));
    _note('nav rail item "איתור": items=${navItem.evaluate().length} iconButtons=${navBtn.evaluate().length}');
    await tester.tap(navBtn.first);
    final up = await _waitUntil(
      tester,
      () => find.byType(FindRefDialog).evaluate().isNotEmpty,
      timeout: const Duration(seconds: 20),
      throwOnTimeout: false,
    );
    _note('find-ref dialog open=$up');
    if (!up) _abort('find-ref dialog did not open', 6);
    await _pumpFor(tester, const Duration(seconds: 2));
    final bloc = tester.element(find.byType(FindRefDialog)).read<FindRefBloc>();
    final field = find.descendant(
      of: find.byType(FindRefDialog),
      matching: find.byType(EditableText),
    );

    Future<FindRefSuccess> runQuery() async {
      await tester.enterText(field.first, '');
      await _pumpFor(tester, const Duration(seconds: 1));
      await tester.enterText(field.first, _query);
      FindRefSuccess? done;
      await _waitUntil(tester, () {
        final s = bloc.state;
        if (s is FindRefSuccess && s.query.isNotEmpty && s.refs.isNotEmpty) {
          done = s;
          return true;
        }
        return false;
      }, timeout: const Duration(seconds: 60));
      await _pumpFor(tester, const Duration(seconds: 3));
      final s = bloc.state;
      return s is FindRefSuccess ? s : done!;
    }

    await runQuery();
    // זמן לטעינות ברקע (דורות, ביוגרפיות) — זהה בשני השלבים.
    await _pumpFor(tester, const Duration(seconds: 10));
    final res = await runQuery();
    final books = (await DataRepository.instance.library).getAllBooks();
    final byId = {for (final b in books) if (b.id != null && b.isOfficialLibraryBook) b.id!: b};
    final shown = [for (final r in res.refs.take(40)) if (byId[r.bookId] != null) byId[r.bookId]!];
    final years = await BookChronologyRepository.instance.forBooks(shown);
    _note('find-ref query="${res.query}" refs=${res.refs.length}');
    for (var i = 0; i < res.refs.length && i < 40; i++) {
      final r = res.refs[i];
      final b = byId[r.bookId];
      _note('ref ${i + 1}: "${r.title}" reference="${r.reference}" bookId=${r.bookId} '
          'deathYear=${b == null ? '-' : years[b]} orderIndex=${r.orderIndex}');
    }
    _uiCheck('$_phase/findref');
    await _shot(tester, 'findref');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    _note('finished');
  });
}
```
