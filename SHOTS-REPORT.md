DONE

# Real-app shots 7939r (continuous view, edition hidden sections + position)

Env: Ubuntu 24.04 native, Flutter 3.50.1, WPE 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (2.1.5 no SIMD), he_IL locale, Xvfb 1920x1080 + openbox, window 1280x800 DPR 1, library v41-20261126162443 (DB only, no index; indexing toast present in both phases).
BEFORE = e2f0389e2 (PR #7939 rebased on upstream/dev 5d9aabf7e, no fix); AFTER = 930eb37bd (fix/edition-hide-empty-sections-7861-r23).
PNGs: qa-shots/7939r-real @ 982c6055b3922f84a498a9b2ee06db45144f248a (1280x800 each, side_* 2560x800). cont_blau_end was captured too but is identical (continuous mode is not supported for that book) and not pushed.

## BEFORE log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
cont_devarim_start: book id=5 cat=2
cont_devarim_start: book=דברים version=Wikisource -- Upper Accents contentLen=991 toc=[0:דברים, 1:פרק א, 166:פרק ה] hidden=2..990 (958) continuous=true supports=true
cont_devarim_start: tab.index=0 topLine=0 anchor=ReadingAnchor(0+0.43933333333333335 @ 0.05)
cont_devarim_start: shownLines=[0, 1, 166, 197, 223, 250, 271, 301, 324, 357]
cont_devarim_start: headings=[1:פרק א, 166:פרק ה, 197:פרק ו, 223:פרק ז, 250:פרק ח, 271:פרק ט, 301:פרק י, 324:פרק יא, 357:פרק יב] emptyShown=[]
cont_devarim_start: widgets=[0:len=5:דברים, 1:len=5:פרק א, 166:len=5:פרק ה, 197:len=5:פרק ו, 223:len=5:פרק ז, 250:len=5:פרק ח, 271:len=5:פרק ט, 301:len=5:פרק י, 324:len=6:פרק יא, 357:len=6:פרק יב]
cont_devarim_start: widgetsWithPerek=[1, 166, 197, 223, 250, 271, 301, 324, 357]
cont_devarim_start: indexing=[]
ready cont_devarim_start window=1280x800
cont_devarim_at_hidden: book id=5 cat=2
cont_devarim_at_hidden: book=דברים version=Wikisource -- Upper Accents contentLen=991 toc=[0:דברים, 1:פרק א, 166:פרק ה] hidden=2..990 (958) continuous=true supports=true
cont_devarim_at_hidden: tab.index=40 topLine=40 anchor=ReadingAnchor(40+0.0 @ 0.05)
cont_devarim_at_hidden: shownLines=[1, 166, 197, 223, 250, 271, 301, 324, 357]
cont_devarim_at_hidden: headings=[1:פרק א, 166:פרק ה, 197:פרק ו, 223:פרק ז, 250:פרק ח, 271:פרק ט, 301:פרק י, 324:פרק יא, 357:פרק יב] emptyShown=[]
cont_devarim_at_hidden: widgets=[1:len=5:פרק א, 166:len=5:פרק ה, 197:len=5:פרק ו, 223:len=5:פרק ז, 250:len=5:פרק ח, 271:len=5:פרק ט, 301:len=5:פרק י, 324:len=6:פרק יא, 357:len=6:פרק יב]
cont_devarim_at_hidden: widgetsWithPerek=[1, 166, 197, 223, 250, 271, 301, 324, 357]
cont_devarim_at_hidden: indexing=[]
ready cont_devarim_at_hidden window=1280x800
cont_blau_end: book id=5732 cat=1152
cont_blau_end: toggling continuous mode on
cont_blau_end: book=תשובות הרמב"ם - מהדורת בלאו version=Teshuvot HaRambam, Blau edition, 1961 contentLen=32 toc=[0:פאר הדור תשובות הרמב"ם, 2:תשובה קלב] hidden=11..31 (21) continuous=false supports=false
cont_blau_end: tab.index=4 topLine=4 anchor=ReadingAnchor(4+0.4418421052631578 @ 0.05)
cont_blau_end: shownLines=[4, 5, 6, 7, 8, 9, 10]
cont_blau_end: headings=[] emptyShown=[]
cont_blau_end: widgets=[4:len=458:(ב) מה יאמר אדוננו בדבר בחור, שקנה שפחה יפת תואר ו, 5:len=361:(ג) האם צריכים בית דין להוציאה מביתו משום יחוד, אע, 6:len=11:(ד) התשובה:, 7:len=252:(ה) &lt;אין לה דין יפת תואר&gt;, לפי שזאת נתייחדה , 8:len=428:(ו) וצריכים בית דין אחר זאת השמועה אשר לא טובה (לכ, 9:len=67:(ז) והאלהים יתעלה יתקן קלקולנו, כמו שהבטיח ואמר "ו, 10:len=13:(ח) וכתב משה.]
cont_blau_end: widgetsWithPerek=[]
cont_blau_end: indexing=[]
ready cont_blau_end window=1280x800
finished
```
## AFTER log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
cont_devarim_start: book id=5 cat=2
cont_devarim_start: book=דברים version=Wikisource -- Upper Accents contentLen=991 toc=[0:דברים, 1:פרק א, 166:פרק ה] hidden=2..990 (958) continuous=true supports=true
cont_devarim_start: tab.index=0 topLine=0 anchor=ReadingAnchor(0+0.43933333333333335 @ 0.05)
cont_devarim_start: shownLines=[0, 1, 166]
cont_devarim_start: headings=[1:פרק א, 166:פרק ה] emptyShown=[]
cont_devarim_start: widgets=[0:len=5:דברים, 1:len=5:פרק א, 166:len=5:פרק ה]
cont_devarim_start: widgetsWithPerek=[1, 166]
cont_devarim_start: indexing=[]
ready cont_devarim_start window=1280x800
cont_devarim_at_hidden: book id=5 cat=2
cont_devarim_at_hidden: book=דברים version=Wikisource -- Upper Accents contentLen=991 toc=[0:דברים, 1:פרק א, 166:פרק ה] hidden=2..990 (958) continuous=true supports=true
cont_devarim_at_hidden: tab.index=0 topLine=0 anchor=ReadingAnchor(0+0.43933333333333335 @ 0.05)
cont_devarim_at_hidden: shownLines=[0, 1, 166]
cont_devarim_at_hidden: headings=[1:פרק א, 166:פרק ה] emptyShown=[]
cont_devarim_at_hidden: widgets=[0:len=5:דברים, 1:len=5:פרק א, 166:len=5:פרק ה]
cont_devarim_at_hidden: widgetsWithPerek=[1, 166]
cont_devarim_at_hidden: indexing=[]
ready cont_devarim_at_hidden window=1280x800
cont_blau_end: book id=5732 cat=1152
cont_blau_end: toggling continuous mode on
cont_blau_end: book=תשובות הרמב"ם - מהדורת בלאו version=Teshuvot HaRambam, Blau edition, 1961 contentLen=32 toc=[0:פאר הדור תשובות הרמב"ם, 2:תשובה קלב] hidden=11..31 (21) continuous=false supports=false
cont_blau_end: tab.index=4 topLine=4 anchor=ReadingAnchor(4+0.4418421052631578 @ 0.05)
cont_blau_end: shownLines=[4, 5, 6, 7, 8, 9, 10]
cont_blau_end: headings=[] emptyShown=[]
cont_blau_end: widgets=[4:len=458:(ב) מה יאמר אדוננו בדבר בחור, שקנה שפחה יפת תואר ו, 5:len=361:(ג) האם צריכים בית דין להוציאה מביתו משום יחוד, אע, 6:len=11:(ד) התשובה:, 7:len=252:(ה) &lt;אין לה דין יפת תואר&gt;, לפי שזאת נתייחדה , 8:len=428:(ו) וצריכים בית דין אחר זאת השמועה אשר לא טובה (לכ, 9:len=67:(ז) והאלהים יתעלה יתקן קלקולנו, כמו שהבטיח ואמר "ו, 10:len=13:(ח) וכתב משה.]
cont_blau_end: widgetsWithPerek=[]
cont_blau_end: indexing=[]
ready cont_blau_end window=1280x800
finished
```
## watch.log
```
07:19:46 watching /tmp/shots_before
07:20:44 captured cont_devarim_start wid=8388611 size=1280x800
07:20:56 captured cont_devarim_at_hidden wid=8388611 size=1280x800
07:21:09 captured cont_blau_end wid=8388611 size=1280x800
07:21:12 finished
07:21:54 watching /tmp/shots_after
07:25:04 captured cont_devarim_start wid=8388611 size=1280x800
07:25:18 captured cont_devarim_at_hidden wid=8388611 size=1280x800
07:25:31 captured cont_blau_end wid=8388611 size=1280x800
07:25:34 finished
```
## Harness (integration_test/shots_7939r_test.dart, local only)
```dart
// Local-only helper for the #7939 (7939r) screenshots (never committed).
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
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


Future<void> _shot(WidgetTester tester, String name, TextBookTab tab) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  final st = tab.bloc.state;
  final shown = <int, String>{
    for (final e in find.byType(SmartTextWidget).evaluate())
      (e.widget as SmartTextWidget).highlightSectionIndex ?? -1:
          (e.widget as SmartTextWidget).text.replaceAll(RegExp('<[^>]*>'), '').trim(),
  };
  final texts = <String>[
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
  ];
  if (st is TextBookLoaded) {
    _note('$name: book=${st.book.title} version=${st.book.versionTitle} '
        'contentLen=${st.content.length} toc=${flattenToc(st.tableOfContents).map((e) => '${e.index}:${e.text}').toList()} '
        'hidden=${_hiddenOf(st)} continuous=${st.continuousReadingMode} '
        'supports=${st.supportsContinuousReadingMode}');
    _note('$name: tab.index=${tab.index} topLine=${tab.lines.position.value?.topLine} '
        'anchor=${tab.lines.captureAnchor()}');
  } else {
    _note('$name: state=${st.runtimeType}');
  }
  final keys = shown.keys.toList()..sort();
  _note('$name: shownLines=$keys');
  _note('$name: headings=${[for (final k in keys) if (shown[k]!.startsWith('תשובה') || shown[k]!.startsWith('פרק')) '$k:${shown[k]}']} emptyShown=${[for (final k in keys) if (shown[k]!.isEmpty) k]}');
  _note('$name: widgets=${[for (final k in keys.take(12)) '$k:len=${shown[k]!.length}:${shown[k]!.substring(0, shown[k]!.length < 50 ? shown[k]!.length : 50)}']}');
  _note('$name: widgetsWithPerek=${[for (final k in keys) if (shown[k]!.contains('פרק')) k]}');
  _note('$name: indexing=${texts.where((t) => t.contains('אינדוקס')).toList()}');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}

String _hiddenOf(TextBookLoaded st) {
  try {
    final dynamic d = st;
    final Set<int> h = d.editionHiddenLines as Set<int>;
    final l = h.toList()..sort();
    return l.isEmpty ? '{}' : '${l.first}..${l.last} (${l.length})';
  } catch (_) {
    return 'n/a (no field)';
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('edition hidden sections (#7861)', timeout: Timeout.none, (tester) async {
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
    final libPath = await AppPaths.getLibraryPath();
    _note('paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    final library = await DataRepository.instance.library;
    await Settings.setValue<bool>(SettingsRepository.keyContinuousReadingMode, true);
    for (final (name, title, version, he, at) in [
      ('cont_devarim_start', 'דברים', 'Wikisource -- Upper Accents', 'ויקיטקסט טעם עליון', 0),
      ('cont_devarim_at_hidden', 'דברים', 'Wikisource -- Upper Accents', 'ויקיטקסט טעם עליון', 40),
      ('cont_blau_end', 'תשובות הרמב"ם - מהדורת בלאו', 'Teshuvot HaRambam, Blau edition, 1961', 'מהדורת בלאו 1961', 9),
    ]) {
      final book = library.getAllBooks().whereType<TextBook>().firstWhere(
        (b) => b.title == title,
      );
      _note('$name: book id=${book.id} cat=${book.categoryId}');
      final target = book.copyWith(versionTitle: version, heVersionTitle: he);
      final tab = TextBookTab(book: target, index: at);
      tabs.add(AddTab(tab));
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      for (var i = 0; i < 60; i++) {
        await _pumpFor(tester, const Duration(milliseconds: 500));
        if (tab.bloc.state is TextBookLoaded) break;
      }
      await _pumpFor(tester, const Duration(seconds: 2));
      final st0 = tab.bloc.state;
      if (st0 is TextBookLoaded && !st0.continuousReadingMode) {
        _note('$name: toggling continuous mode on');
        tab.bloc.add(const ToggleContinuousReadingMode(true));
      }
      await _pumpFor(tester, const Duration(seconds: 4));
      await _shot(tester, name, tab);
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
