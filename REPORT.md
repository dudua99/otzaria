DONE

# Real-app shots for 6990 (6990bs)
- Ubuntu 24.04 native, 4 CPU, Flutter 3.50.1, rustc 1.97.0, WPE 2.48.7 + lunar libs + libjpeg62; Xvfb 1920x1080 + openbox, LANG=he_IL.UTF-8; window 1600x1000 DPR 1
- BEFORE 6f0668b34c0d0c9fdf660a13338ff739cc0e6003, AFTER 4bd26158649c155edebe7a9edeb918d57bb93556 (cherry-pick of 5a379c4cf^..2edea465f)
- Library v41-20261126162443, no search index
- First BEFORE attempt failed: print button lookup by Tooltip found nothing (BarButton); fixed to Ctrl+P.

## PNGs
after_print.png 1600x1000
after_reader.png 1600x1000
before_print.png 1600x1000
before_reader.png 1600x1000
crop_after.png 1204x700
crop_before.png 1204x700
print_before_after_crop.png 2408x700

## before log
```
paths lib=/root/.local/share/otzaria/books expected=/root/.local/share/otzaria/books
tour visible: 0
books 8270 book=נתינת הדורות על סדר הדורות
loaded index=36 lines=2168
line[36]: <span style="font-weight:500;">יצירת אדם וחווה</span><span style="color:#9A9A9A; font-style:normal;"><small><small><small><sup class="footnote-marker">1</sup></small></small></small></span> – <small>א
line[37]: <span style="font-weight:500;">לידת קין והבל</span><span style="color:#9A9A9A; font-style:normal;"><small><small><small><sup class="footnote-marker">2</sup></small></small></small></span> – <small>א׳ 
line[38]: <span style="font-weight:500;">קין הורג את הבל</span><span style="color:#9A9A9A; font-style:normal;"><small><small><small><sup class="footnote-marker">3</sup></small></small></small></span> – <small>א
reader: railLabels=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] printingScreens=0 indexingTexts=0 progress=0
reader: rawImages=[]
ready reader window=1600x1000
print buttons: 0
no print BarButton; using ctrl+p
block text:  ◆ האלף הראשון ◆ 
block text: יצירת אדם וחווה1ביום השישי לבריאת העולם בא׳ תשרי. – א׳ (לפני ה׳תשפ״א שנה)
block text: לידת קין והבל2תאומת קין - קלמאנא - אישתו. תאומת הבל - בלבירא - אישתו (אברבנאל בראשית פרק ד׳ פסוק א׳). – א׳ (לפני ה׳תשפ״א שנה)
block text: קין הורג את הבל3הבל חי נ׳ יום (בראשית רבה פ׳ כ״ב) וכתב היפה תואר, כי הוא טעות סופר וצריך לומר ״חי צ׳ יום״ וי״א חי ק׳ שנה (תנחומא, יוסיפון). – א׳ (לפני ה׳תשפ״א ש
block text: למך הורג את קין4וי״א שקין מת בשנת המבול (בגיל א׳תרנ״ו) כדי שיראה באיבור בניו, כ״ב בשמות רבה פרשת משפטים וכן כתב הרמב״ן בפרשת בראשית, ולדעת ספר היובלים, קין מת ש
block text: לידת שת בן אדם [אדם בן ק״ל] – ק״ל (לפני ה׳תרנ״א שנה)
block text: לידת אנוש בן שת [שת בן ק״ה] – רל״ה (לפני ה׳תקמ״ו שנה)
block text: אנוש כפר באל [אנוש בן ל״א] – רס״ו (לפני ה׳תקט״ו שנה)
block text: לידת קינן בן אנוש [אנוש בן צ׳] – שכ״ה (לפני ה׳תנ״ו שנה)
block text: לידת מהללאל בן קינן5לקינן היו שלושה בנים: מהללאל, עינן ומרד ושתי בנות: עדה וצילה. [קינן בן ע׳] – שצ״ה (לפני ה׳שפ״ו שנה)
block text: לידת ירד בן מהללאל [מהללאל בן ס״ה] – ת״ס (לפני ה׳שכ״א שנה)
block text: לידת חנוך בן ירד [ירד בן קס״ב] – תרכ״ב (לפני ה׳קנ״ט שנה)
block text: לידת מתושלח בן חנוך6לחנוך היו שלושה בנים: מתושלח, אלישוע ואלימלך ושתי בנות: מלכה ונעמה היא אשת נח. [חנוך בן ס״ה] – תרפ״ז (לפני ה׳צ״ד שנה)
block text: לידת למך בן מתושלח [מתושלח בן קפ״ז] – תתע״ד (לפני ד׳תתק״ז שנה)
block text: פטירת אדם הראשון [חי תתק״ל שנה] – תתק״ל (לפני ד׳תתנ״א שנה)
block text: לידת נעמה אשת נח7בת חנוך, אחות מתושלח. [חנוך בן שנ״ב] – תתקע״ד (לפני ד׳תת״ו שנה)
block text: פטירת חנוך [חי שס״ה שנה] – תתקפ״ז (לפני ד׳תשצ״ד שנה)
blocks end (17)
printing startLine=36 endLine=null bookId=נתינת הדורות על סדר הדורות
print: railLabels=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] printingScreens=1 indexingTexts=0 progress=0
print: rawImages=[352,89,1204x1703]
ready print window=1600x1000
finished
```
```
09:32:55 watching /tmp/shots_before
09:33:49 captured reader wid=12582915 size=1600x1000
09:34:13 captured print wid=12582915 size=1600x1000
09:34:14 finished
```

## after log
```
paths lib=/root/.local/share/otzaria/books expected=/root/.local/share/otzaria/books
tour visible: 0
books 8270 book=נתינת הדורות על סדר הדורות
loaded index=36 lines=2168
line[36]: <span style="font-weight:500;">יצירת אדם וחווה</span><span style="color:#9A9A9A; font-style:normal;"><small><small><small><sup class="footnote-marker">1</sup></small></small></small></span> – <small>א
line[37]: <span style="font-weight:500;">לידת קין והבל</span><span style="color:#9A9A9A; font-style:normal;"><small><small><small><sup class="footnote-marker">2</sup></small></small></small></span> – <small>א׳ 
line[38]: <span style="font-weight:500;">קין הורג את הבל</span><span style="color:#9A9A9A; font-style:normal;"><small><small><small><sup class="footnote-marker">3</sup></small></small></small></span> – <small>א
reader: railLabels=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] printingScreens=0 indexingTexts=0 progress=0
reader: rawImages=[]
ready reader window=1600x1000
print buttons: 0
no print BarButton; using ctrl+p
block text:  ◆ האלף הראשון ◆ 
block text: יצירת אדם וחווה1 – א׳ (לפני ה׳תשפ״א שנה)
block noteTitle: הערות
block note: 1 ביום השישי לבריאת העולם בא׳ תשרי.
block text: לידת קין והבל2 – א׳ (לפני ה׳תשפ״א שנה)
block noteTitle: הערות
block note: 2 תאומת קין - קלמאנא - אישתו. תאומת הבל - בלבירא - אישתו (אברבנאל בראשית פרק ד׳ פסוק א׳).
block text: קין הורג את הבל3 – א׳ (לפני ה׳תשפ״א שנה)
block noteTitle: הערות
block note: 3 הבל חי נ׳ יום (בראשית רבה פ׳ כ״ב) וכתב היפה תואר, כי הוא טעות סופר וצריך לומר ״חי צ׳ יום״ וי״א חי ק׳ שנה (תנחומא, יוסיפון).
block text: למך הורג את קין4 [קין בן ק״ל] – ק״ל (לפני ה׳תרנ״א שנה)
block noteTitle: הערות
block note: 4 וי״א שקין מת בשנת המבול (בגיל א׳תרנ״ו) כדי שיראה באיבור בניו, כ״ב בשמות רבה פרשת משפטים וכן כתב הרמב״ן בפרשת בראשית, ולדעת ספר היובלים, קין מת שנה לאחר פטירת 
block text: לידת שת בן אדם [אדם בן ק״ל] – ק״ל (לפני ה׳תרנ״א שנה)
block text: לידת אנוש בן שת [שת בן ק״ה] – רל״ה (לפני ה׳תקמ״ו שנה)
block text: אנוש כפר באל [אנוש בן ל״א] – רס״ו (לפני ה׳תקט״ו שנה)
block text: לידת קינן בן אנוש [אנוש בן צ׳] – שכ״ה (לפני ה׳תנ״ו שנה)
block text: לידת מהללאל בן קינן5 [קינן בן ע׳] – שצ״ה (לפני ה׳שפ״ו שנה)
block noteTitle: הערות
block note: 5 לקינן היו שלושה בנים: מהללאל, עינן ומרד ושתי בנות: עדה וצילה.
block text: לידת ירד בן מהללאל [מהללאל בן ס״ה] – ת״ס (לפני ה׳שכ״א שנה)
block text: לידת חנוך בן ירד [ירד בן קס״ב] – תרכ״ב (לפני ה׳קנ״ט שנה)
block text: לידת מתושלח בן חנוך6 [חנוך בן ס״ה] – תרפ״ז (לפני ה׳צ״ד שנה)
block noteTitle: הערות
block note: 6 לחנוך היו שלושה בנים: מתושלח, אלישוע ואלימלך ושתי בנות: מלכה ונעמה היא אשת נח.
block text: לידת למך בן מתושלח [מתושלח בן קפ״ז] – תתע״ד (לפני ד׳תתק״ז שנה)
block text: פטירת אדם הראשון [חי תתק״ל שנה] – תתק״ל (לפני ד׳תתנ״א שנה)
block text: לידת נעמה אשת נח7 [חנוך בן שנ״ב] – תתקע״ד (לפני ד׳תת״ו שנה)
block noteTitle: הערות
block note: 7 בת חנוך, אחות מתושלח.
block text: פטירת חנוך [חי שס״ה שנה] – תתקפ״ז (לפני ד׳תשצ״ד שנה)
blocks end (31)
printing startLine=36 endLine=null bookId=נתינת הדורות על סדר הדורות
print: railLabels=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] printingScreens=1 indexingTexts=0 progress=0
print: rawImages=[352,89,1204x1703]
ready print window=1600x1000
finished
```
```
09:34:23 watching /tmp/shots_after
09:36:20 captured reader wid=12582915 size=1600x1000
09:36:45 captured print wid=12582915 size=1600x1000
09:36:45 finished
```

## Test file
```dart
// Local-only helper for the #6990 real-app screenshots (never committed).
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/printing/view/printing_screen.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/widgets/controls/bar_button.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 200));
  }
}

void _state(WidgetTester tester, String name) {
  final labels = [
    for (final e in find.byType(NavRailItem).evaluate())
      (e.widget as NavRailItem).label,
  ];
  final indexing = find
      .byWidgetPredicate(
        (w) => w is Text && (w.data ?? '').contains('אינדוקס'),
      )
      .evaluate()
      .length;
  final progress = find.byType(ProgressIndicator).evaluate().length;
  final printing = find.byType(PrintingScreen).evaluate().length;
  _note(
    '$name: railLabels=$labels printingScreens=$printing '
    'indexingTexts=$indexing progress=$progress',
  );
  // Rects of the preview page images (largest first) for cropping.
  final imgs = [
    for (final e in find.byType(RawImage).evaluate())
      if (e.renderObject is RenderBox && (e.renderObject as RenderBox).hasSize)
        tester.getRect(find.byWidget(e.widget).first),
  ]..sort((a, b) => (b.width * b.height).compareTo(a.width * a.height));
  _note('$name: rawImages=${imgs.take(4).map((r) => '${r.left.round()},${r.top.round()},${r.width.round()}x${r.height.round()}').toList()}');
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  _state(tester, name);
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('print book notes (#6990)', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    PrintingScreen.debugOnPrintBlocks = (blocks) {
      for (final b in blocks) {
        final t = (b['text'] ?? b['title'] ?? '').replaceAll('\n', ' ');
        _note('block ${b['kind']}: ${t.length > 160 ? t.substring(0, 160) : t}');
      }
      _note('blocks end (${blocks.length})');
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('paths lib=$libPath expected=$expected');
    if (libPath != expected) {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    final library = await DataRepository.instance.library;
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1600, 1000));
    await windowManager.setPosition(Offset.zero);
    settings.add(const UpdateFollowSystemTheme(false));
    settings.add(const UpdateDarkMode(false));
    await _pumpFor(tester, const Duration(seconds: 2));

    final books = library.getAllBooks();
    final book = books.whereType<TextBook>().firstWhere(
      (b) => b.title == 'נתינת הדורות על סדר הדורות',
    );
    _note('books ${books.length} book=${book.title}');
    const startIndex = int.fromEnvironment('START_INDEX', defaultValue: 36);
    final tab = TextBookTab(book: book, index: startIndex);
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _waitUntil(tester, () => tab.blocState is TextBookLoaded);
    await _pumpFor(tester, const Duration(seconds: 8));
    final loaded = tab.blocState as TextBookLoaded;
    _note('loaded index=${tab.index} lines=${loaded.content.length}');
    for (var i = startIndex; i < startIndex + 3 && i < loaded.content.length; i++) {
      final l = loaded.content[i].replaceAll('\n', ' ');
      _note('line[$i]: ${l.length > 200 ? l.substring(0, 200) : l}');
    }
    await _shot(tester, 'reader');

    final printBtn = find.byWidgetPredicate(
      (w) => w is BarButton && w.tooltip.startsWith('הדפסה'),
    );
    _note('print buttons: ${printBtn.evaluate().length}');
    if (printBtn.evaluate().isNotEmpty) {
      await tester.tap(printBtn.first);
    } else {
      _note('no print BarButton; using ctrl+p');
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyP);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    }
    await _waitUntil(
      tester,
      () => find.byType(PrintingScreen).evaluate().isNotEmpty,
    );
    await _pumpFor(tester, const Duration(seconds: 20));
    final ps = tester.widget<PrintingScreen>(find.byType(PrintingScreen));
    _note('printing startLine=${ps.startLine} endLine=${ps.endLine} bookId=${ps.bookId}');
    await _shot(tester, 'print');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
