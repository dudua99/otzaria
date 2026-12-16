## #6261 — פתיחה איטית של בראשית בצורת הדף עם 108 מפרשים: מדידה באפליקציה האמיתית

**תוצאה: לא שוחזר.** אין שינוי קוד.

### איך נמדד
- האפליקציה האמיתית בבניית Linux (debug/JIT דרך `flutter test -d linux`), על Xvfb. החלון 1600x900. ‏upstream/dev ‏`161265224`, ‏Flutter 3.50.1.
- הספרייה הרשמית v43 (`v43-20261212161059`, ‏seforim.db בגודל 4,424,515,584 בתים).
- הספר: בראשית (id 1). הוא נפתח בכרטיסייה רגילה (`TextBookTab`, ‏`showPageShapeView: true`), עם כל המפרשים שיש לו במסד: 104 ספרי COMMENTARY ו-6 TARGUM, כלומר 110 פעילים. בדוח, `commentators` הוא `activeCommentators.length`, ולכן 110 מקבילים ל-108 של המדווח.
- `durationMs` נלקח מ-`RecentBookOpens`. זה אותו מדד כמו ה-24,501ms בדוח.
- נמדד גם עומס על ה-UI isolate: ההשהיה הגדולה ביותר בין פעימות של טיימר כל 10ms, וזמן הבנייה של הפריים האיטי ביותר.
- בנייה של debug איטית מבנייה רשמית (AOT), ולכן המספרים כאן הם חסם עליון.

| תרחיש | durationMs | קישורים הגיעו | השהיית UI מרבית | הפריים האיטי ביותר |
|---|---|---|---|---|
| צורת הדף, 110 מפרשים, שנייה אחרי עליית האפליקציה | 1,503 / 330 | 8.9 / 6.6 שניות | 1.6 / 1.9 שניות | 2.2 / 1.7 שניות |
| צורת הדף, 110 מפרשים, חם | 56 / 407 / 102 / 35 | 2.7–3.8 שניות | 0.7–0.8 שניות | 0.43–0.59 שניות |
| תצוגה משולבת, 110 מפרשים | 885 / 388 | 3.4–3.8 שניות | 0.9–1.0 שניות | 0.6–0.7 שניות |
| צורת הדף, 5 מפרשים | 19 / 114 | 2.3–3.6 שניות | 0.6 שניות | 0.42 שניות |

בשום ריצה לא נרשם `stalled`. התוצאה של כל ריצה היא `loaded`.

### מסקנות
- הפתיחה עם 110 מפרשים מהירה גם באפליקציה האמיתית. זמן הקישורים כמעט זהה עם 5 מפרשים ועם 110, כך שאין שלב שגדל עם מספר המפרשים עד עשרות שניות.
- בדיקה קודמת (prbody/6261m-fix) מדדה את הבנייה של המדווח (`7d569ff01a57`) ברמת הבלוק על v41, והיא מהירה באותם תנאים (244ms). לכן אין בסיס לרגרסיה בקוד.
- ההבדל הוא כנראה בסביבה של המדווח, אבל אי אפשר לקבוע זאת בלי נתונים. האפשרויות: Windows, הדיסק, מאגר ממוזג, תוספים, פתיחה בזמן עליית האפליקציה או בזמן אינדוקס או עדכון. לפי כלל "לא מנחשים" אין כאן תיקון.

### מה חסר כדי להתקדם
דוח מבנייה שכוללת את #6630, מיד אחרי פתיחה איטית. צריך ממנו:
- `phase` ו-`phaseMs` של הפתיחה ב-`recentBookOpens`.
- רשומות `DbReadWorkerBusy`/`Unavailable`/`Suspended` באותה דקה.
- האם הפתיחה הייתה כרטיסייה משוחזרת בעליית האפליקציה, או בזמן מיזוג/עדכון ספרייה או אינדוקס.
- גודל seforim.db ומיקומו (סוג הדיסק).

Refs #6261

## בדיקות
- `integration_test/measure_6261_test.dart` (רתמה מקומית, לא לדחיפה), על האפליקציה האמיתית עם v43. רצה פעמיים (שתי הרצות חופפות), 1/1 עבר בכל אחת. כל המספרים בטבלה באים משתי ההרצות.

<!-- SUITE -->

<details><summary>יומן המדידה</summary>

```
db commentator titles: 110
App widget after 4129ms
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
library loaded after 5524ms
book בראשית id=1 cat=2
db commentator titles: 110
App widget after 3723ms
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
library loaded after 6317ms
book בראשית id=1 cat=2
A pageShape all (early): loadedAt=4750ms linksAt=8853ms commentatorsLoadedAt=8805ms state=TextBookLoaded pageShape=true active=110 available=116 links=32103
A pageShape all (early): uiTimerMaxGap=1618ms gaps>250ms=12 gaps>1s=3 frames=74 maxBuild=2222ms sumBuild=9266ms
A pageShape all (early): recentBookOpens[0]={"at":"2026-12-16T13:13:22.554248Z","title":"בראשית","kind":"text","outcome":"loaded","durationMs":1503,"source":"o","id":1}
A pageShape all (early): loadedAt=942ms linksAt=6593ms commentatorsLoadedAt=5576ms state=TextBookLoaded pageShape=true active=110 available=116 links=31289
A pageShape all (early): uiTimerMaxGap=1944ms gaps>250ms=16 gaps>1s=4 frames=66 maxBuild=1736ms sumBuild=7564ms
A pageShape all (early): recentBookOpens[0]={"at":"2026-12-16T13:13:42.223173Z","title":"בראשית","kind":"text","outcome":"loaded","durationMs":330,"source":"o","id":1}
B pageShape all (warm): loadedAt=441ms linksAt=3495ms commentatorsLoadedAt=3332ms state=TextBookLoaded pageShape=true active=110 available=116 links=32323
B pageShape all (warm): uiTimerMaxGap=785ms gaps>250ms=19 gaps>1s=0 frames=83 maxBuild=594ms sumBuild=6249ms
B pageShape all (warm): recentBookOpens[0]={"at":"2026-12-16T13:13:55.016527Z","title":"בראשית","kind":"text","outcome":"loaded","durationMs":56,"source":"o","id":1}
B pageShape all (warm): loadedAt=937ms linksAt=3816ms commentatorsLoadedAt=3509ms state=TextBookLoaded pageShape=true active=110 available=116 links=30649
B pageShape all (warm): uiTimerMaxGap=791ms gaps>250ms=11 gaps>1s=0 frames=87 maxBuild=504ms sumBuild=2861ms
B pageShape all (warm): recentBookOpens[0]={"at":"2026-12-16T13:14:15.987758Z","title":"בראשית","kind":"text","outcome":"loaded","durationMs":407,"source":"o","id":1}
C combined all: loadedAt=1364ms linksAt=3845ms commentatorsLoadedAt=3849ms state=TextBookLoaded pageShape=false active=110 available=116 links=30649
C combined all: uiTimerMaxGap=963ms gaps>250ms=4 gaps>1s=0 frames=80 maxBuild=615ms sumBuild=4068ms
C combined all: recentBookOpens[0]={"at":"2026-12-16T13:14:24.241606Z","title":"בראשית","kind":"text","outcome":"loaded","durationMs":885,"source":"o","id":1}
C combined all: loadedAt=828ms linksAt=3445ms commentatorsLoadedAt=3137ms state=TextBookLoaded pageShape=false active=110 available=116 links=30649
C combined all: uiTimerMaxGap=890ms gaps>250ms=6 gaps>1s=0 frames=86 maxBuild=700ms sumBuild=2029ms
C combined all: recentBookOpens[0]={"at":"2026-12-16T13:14:45.393089Z","title":"בראשית","kind":"text","outcome":"loaded","durationMs":388,"source":"o","id":1}
D pageShape 5: loadedAt=465ms linksAt=3571ms commentatorsLoadedAt=3500ms state=TextBookLoaded pageShape=true active=5 available=116 links=24271
D pageShape 5: uiTimerMaxGap=604ms gaps>250ms=20 gaps>1s=0 frames=75 maxBuild=416ms sumBuild=4111ms
D pageShape 5: recentBookOpens[0]={"at":"2026-12-16T13:14:53.490577Z","title":"בראשית","kind":"text","outcome":"loaded","durationMs":19,"source":"o","id":1}
D pageShape 5: loadedAt=675ms linksAt=2301ms commentatorsLoadedAt=2322ms state=TextBookLoaded pageShape=true active=5 available=116 links=23046
D pageShape 5: uiTimerMaxGap=563ms gaps>250ms=7 gaps>1s=0 frames=79 maxBuild=420ms sumBuild=2462ms
D pageShape 5: recentBookOpens[0]={"at":"2026-12-16T13:15:14.487337Z","title":"בראשית","kind":"text","outcome":"loaded","durationMs":114,"source":"o","id":1}
E pageShape all (again): loadedAt=546ms linksAt=3221ms commentatorsLoadedAt=3180ms state=TextBookLoaded pageShape=true active=110 available=116 links=32103
E pageShape all (again): uiTimerMaxGap=796ms gaps>250ms=12 gaps>1s=0 frames=69 maxBuild=444ms sumBuild=2833ms
E pageShape all (again): recentBookOpens[0]={"at":"2026-12-16T13:15:22.580154Z","title":"בראשית","kind":"text","outcome":"loaded","durationMs":102,"source":"o","id":1}
finished
E pageShape all (again): loadedAt=579ms linksAt=2710ms commentatorsLoadedAt=2602ms state=TextBookLoaded pageShape=true active=110 available=116 links=30649
E pageShape all (again): uiTimerMaxGap=689ms gaps>250ms=4 gaps>1s=0 frames=144 maxBuild=426ms sumBuild=1725ms
E pageShape all (again): recentBookOpens[0]={"at":"2026-12-16T13:15:42.826168Z","title":"בראשית","kind":"text","outcome":"loaded","durationMs":35,"source":"o","id":1}
finished
```

</details>

<details><summary>הרתמה (integration_test/measure_6261_test.dart)</summary>

```dart
// Local-only measurement for #6261 (never committed).
// Real app (Linux build), library v43: open בראשית in page shape with all
// commentators, measure RecentBookOpens + UI-isolate stalls.
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/app_report/services/recent_book_opens.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('OUT_DIR', defaultValue: '/tmp/m6261');

void _note(String s) {
  // ignore: avoid_print
  print('[M6261] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

class _Jank {
  final sw = Stopwatch()..start();
  int last = 0;
  int maxGap = 0;
  int over250 = 0;
  int over1000 = 0;
  final List<int> frameBuildMs = [];
  late final Timer t;
  late final TimingsCallback cb;
  _Jank() {
    t = Timer.periodic(const Duration(milliseconds: 10), (_) {
      final now = sw.elapsedMilliseconds;
      final gap = now - last;
      last = now;
      if (gap > maxGap) maxGap = gap;
      if (gap > 250) over250++;
      if (gap > 1000) over1000++;
    });
    cb = (timings) {
      for (final f in timings) {
        frameBuildMs.add(f.buildDuration.inMilliseconds);
      }
    };
    SchedulerBinding.instance.addTimingsCallback(cb);
  }
  String stop() {
    t.cancel();
    SchedulerBinding.instance.removeTimingsCallback(cb);
    final fb = [...frameBuildMs]..sort();
    final maxB = fb.isEmpty ? 0 : fb.last;
    final sumB = fb.fold<int>(0, (a, b) => a + b);
    return 'uiTimerMaxGap=${maxGap}ms gaps>250ms=$over250 gaps>1s=$over1000 '
        'frames=${fb.length} maxBuild=${maxB}ms sumBuild=${sumB}ms';
  }
}

Future<void> _measure(
  WidgetTester tester,
  TabsBloc tabs,
  String label,
  TextBookTab tab, {
  Duration settle = const Duration(seconds: 20),
}) async {
  final jank = _Jank();
  final sw = Stopwatch()..start();
  int? loadedAt;
  int? linksAt;
  int? availAt;
  final sub = tab.bloc.stream.listen((st) {
    if (st is TextBookLoaded) {
      loadedAt ??= sw.elapsedMilliseconds;
      if (linksAt == null && st.links.isNotEmpty) {
        linksAt = sw.elapsedMilliseconds;
      }
      if (availAt == null && st.commentatorsLoaded) {
        availAt = sw.elapsedMilliseconds;
      }
    }
  });
  tabs.add(AddTab(tab));
  final end = DateTime.now().add(const Duration(seconds: 60));
  while (DateTime.now().isBefore(end) &&
      (loadedAt == null || linksAt == null || availAt == null)) {
    await tester.pump(const Duration(milliseconds: 50));
  }
  await _pumpFor(tester, settle);
  final st = tab.bloc.state;
  _note(
    '$label: loadedAt=${loadedAt}ms linksAt=${linksAt}ms '
    'commentatorsLoadedAt=${availAt}ms '
    'state=${st.runtimeType} '
    'pageShape=${st is TextBookLoaded ? st.showPageShapeView : null} '
    'active=${st is TextBookLoaded ? st.activeCommentators.length : null} '
    'available=${st is TextBookLoaded ? st.availableCommentators.length : null} '
    'links=${st is TextBookLoaded ? st.links.length : null}',
  );
  _note('$label: ${jank.stop()}');
  final attempts =
      (RecentBookOpens.instance.collect()['attempts'] as List).first;
  _note('$label: recentBookOpens[0]=${jsonEncode(attempts)}');
  await sub.cancel();
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('measure #6261', timeout: Timeout.none, (tester) async {
    Directory(_dir).createSync(recursive: true);
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    // Commentator titles straight from the DB (COMMENTARY + TARGUM on book 1).
    final root = Platform.environment['HOME']! + '/.local/share/otzaria';
    final db = sqlite3.sqlite3.open(
      '$root/books/seforim.db',
      mode: sqlite3.OpenMode.readOnly,
    );
    final all = [
      for (final r in db.select('''
        SELECT b.title, count(*) c FROM link l
        JOIN book b ON b.id = l.targetBookId
        JOIN connection_type ct ON ct.id = l.connectionTypeId
        WHERE l.sourceBookId = 1 AND ct.name IN ('COMMENTARY','TARGUM')
        GROUP BY b.title ORDER BY c DESC'''))
        r['title'] as String,
    ];
    db.dispose();
    _note('db commentator titles: ${all.length}');

    final appSw = Stopwatch()..start();
    app.main(const <String>[]);
    while (find.byType(App).evaluate().isEmpty) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    _note('App widget after ${appSw.elapsedMilliseconds}ms');
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    _note('paths root=${await AppPaths.getDataRootPath()} '
        'lib=${await AppPaths.getLibraryPath()}');
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    await windowManager.setSize(const Size(1600, 900));
    await windowManager.setPosition(Offset.zero);
    final library = await DataRepository.instance.library;
    _note('library loaded after ${appSw.elapsedMilliseconds}ms');
    final book = library
        .getAllBooks()
        .whereType<TextBook>()
        .firstWhere((b) => b.id == 1 || (b.title == 'בראשית' && b.categoryId == 2));
    _note('book ${book.title} id=${book.id} cat=${book.categoryId}');
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));

    TextBookTab tab(List<String> c, {required bool pageShape}) => TextBookTab(
      book: book,
      index: 0,
      commentators: c,
      splitedView: true,
      showPageShapeView: pageShape,
    );

    // A: right after start (library just loaded), page shape, all.
    await _measure(tester, tabs, 'A pageShape all (early)',
        tab(all, pageShape: true));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 5));
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    }
    await _measure(tester, tabs, 'B pageShape all (warm)',
        tab(all, pageShape: true));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 5));
    await _measure(tester, tabs, 'C combined all', tab(all, pageShape: false));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 5));
    await _measure(tester, tabs, 'D pageShape 5',
        tab(all.take(5).toList(), pageShape: true));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 5));
    await _measure(tester, tabs, 'E pageShape all (again)',
        tab(all, pageShape: true));
    _note('finished');
  });
}
```

</details>
