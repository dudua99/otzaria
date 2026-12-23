# מדידה באפליקציה האמיתית — #8037

בנייה ללינוקס (Flutter 3.50.1, debug) על Xvfb 1920x1080, Ubuntu 24.04 בענן, מסד SeforimLibrary v41-20261126162443 (sha256 תואם). BEFORE = upstream/dev 5d9aabf7e. AFTER = אותו dev + הקובץ lib/widgets/feedback/scrollable_positioned_list_scrollbar.dart מ-b59695d0f (זהה ל-f436adad5). הבדיקה (integration_test/measure_8037_test.dart, מקומית בלבד, לא בענף) פותחת כל ספר באמצע דרך TextBookTab ורושמת בכל פריים במשך 10 שניות את מיקום האגודל של הטקסט הראשי (פיקסלים מראש המסילה) ואת העוגן (שורה+היסט). בהרצה השנייה של AFTER נוספו 6 הקשות גלגלת למטה ו-6 למעלה.

## BEFORE (dev)
```
lib=/root/.local/share/otzaria/books
  bars itemCounts=[4112]
book="יבמות" split=false lines=4112 open=2056 thumbChanges=3 firstTop=294.63 range=282.84..295.12 anchorFrames!=first:0
  t1417:294.63@2055+13.0 t1505:295.02@2055+13.0 t2335:295.12@2055+13.0 t3135:282.84@2055+13.0
  bars itemCounts=[4112]
book="יבמות" split=true lines=4112 open=2056 thumbChanges=4 firstTop=294.63 range=282.84..295.12 anchorFrames!=first:0
  t1117:294.63@2055+13.0 t1175:294.50@2055+13.0 t1695:295.02@2055+13.0 t2107:295.12@2055+13.0 t2832:282.84@2055+13.0
  bars itemCounts=[4091]
book="שבת" split=false lines=4091 open=2045 thumbChanges=3 firstTop=294.41 range=290.27..296.51 anchorFrames!=first:0
  t1051:294.41@2044+51.0 t1093:294.85@2044+51.0 t2195:296.51@2044+51.0 t3167:290.27@2044+51.0
  bars itemCounts=[7874]
book="טור" split=false lines=7874 open=3937 thumbChanges=5 firstTop=294.01 range=294.01..408.06 anchorFrames!=first:65
  t994:294.01@3936+13.0 t1255:294.27@3936+13.0 t1390:294.04@3936+13.0 t2732:294.04@3936+13.1 t2939:316.31@3936+13.1 t3867:408.06@3936+13.1
  bars itemCounts=[1584]
book="בראשית" split=false lines=1584 open=792 thumbChanges=2 firstTop=294.90 range=294.31..294.93 anchorFrames!=first:0
  t1816:294.90@791+13.1 t3378:294.31@791+13.1 t4535:294.93@791+13.1
  bars itemCounts=[1584]
book="בראשית" split=true lines=1584 open=792 thumbChanges=3 firstTop=297.81 range=294.31..297.81 anchorFrames!=first:0
  t1359:297.81@791+13.1 t1460:294.90@791+13.1 t1610:294.31@791+13.1 t3221:294.93@791+13.1
FINISHED
```

## AFTER
```
lib=/root/.local/share/otzaria/books
  bars itemCounts=[4112]
book="יבמות" split=false lines=4112 open=2056 thumbChanges=0 firstTop=294.63 range=294.63..294.63 anchorFrames!=first:0
  t1469:294.63@2055+13.0
  bars itemCounts=[4112]
book="יבמות" split=true lines=4112 open=2056 thumbChanges=0 firstTop=294.63 range=294.63..294.63 anchorFrames!=first:0
  t1638:294.63@2055+13.0
  bars itemCounts=[4091]
book="שבת" split=false lines=4091 open=2045 thumbChanges=0 firstTop=294.41 range=294.41..294.41 anchorFrames!=first:0
  t1550:294.41@2044+51.0
  bars itemCounts=[7874]
book="טור" split=false lines=7874 open=3937 thumbChanges=1 firstTop=294.01 range=294.01..294.01 anchorFrames!=first:68
  t1692:294.01@3936+13.0 t2859:294.01@3936+13.1
  bars itemCounts=[1584]
book="בראשית" split=false lines=1584 open=792 thumbChanges=0 firstTop=297.81 range=297.81..297.81 anchorFrames!=first:0
  t1963:297.81@791+13.1
  bars itemCounts=[1584]
book="בראשית" split=true lines=1584 open=792 thumbChanges=0 firstTop=297.81 range=297.81..297.81 anchorFrames!=first:0
  t2482:297.81@791+13.1
FINISHED
```

## AFTER עם גלגלת
```
lib=/root/.local/share/otzaria/books
  bars itemCounts=[4112]
book="יבמות" split=false lines=4112 open=2056 thumbChanges=0 firstTop=294.63 range=294.63..294.63 anchorFrames!=first:0
  t1320:294.63@2055+13.0
  wheel dir=1 294.63->294.89(phys 283.11) 294.89->295.14(phys 283.38) 295.14->295.40(phys 283.64) 295.40->295.70(phys 283.95) 295.70->295.96(phys 284.22) 295.96->296.22(phys 284.49)
  wheel dir=-1 296.22->295.94(phys 284.22) 295.94->295.66(phys 283.95) 295.66->295.38(phys 283.69) 295.38->295.10(phys 283.42) 295.10->294.82(phys 283.15) 294.82->294.54(phys 282.88)
  bars itemCounts=[4112]
book="יבמות" split=true lines=4112 open=2056 thumbChanges=0 firstTop=294.63 range=294.63..294.63 anchorFrames!=first:0
  t1079:294.63@2055+13.0
  wheel dir=1 294.63->294.88(phys 283.11) 294.88->295.14(phys 283.38) 295.14->295.40(phys 283.64) 295.40->295.70(phys 283.95) 295.70->295.96(phys 284.22) 295.96->296.22(phys 284.49)
  wheel dir=-1 296.22->295.94(phys 284.22) 295.94->295.66(phys 283.95) 295.66->295.38(phys 283.69) 295.38->295.10(phys 283.42) 295.10->294.82(phys 283.15) 294.82->294.54(phys 282.88)
  bars itemCounts=[4091]
book="שבת" split=false lines=4091 open=2045 thumbChanges=0 firstTop=294.41 range=294.41..294.41 anchorFrames!=first:0
  t1016:294.41@2044+51.0
  wheel dir=1 294.41->294.62(phys 290.49) 294.62->294.83(phys 290.71) 294.83->295.05(phys 290.93) 295.05->295.26(phys 291.14) 295.26->295.48(phys 291.36) 295.48->295.68(phys 291.56)
  wheel dir=-1 295.68->295.46(phys 291.34) 295.46->295.24(phys 291.13) 295.24->295.02(phys 290.91) 295.02->294.80(phys 290.69) 294.80->294.58(phys 290.47) 294.58->294.36(phys 290.26)
  bars itemCounts=[7874]
book="טור" split=false lines=7874 open=3937 thumbChanges=1 firstTop=294.01 range=294.01..294.01 anchorFrames!=first:75
  t1010:294.01@3936+13.0 t2716:294.01@3936+13.1
  wheel dir=1 294.01->294.08(phys 408.11) 294.08->294.15(phys 408.15) 294.15->294.24(phys 408.21) 294.24->294.31(phys 408.25) 294.31->294.38(phys 408.30) 294.38->294.46(phys 408.34)
  wheel dir=-1 294.46->294.43(phys 408.30) 294.43->294.40(phys 408.25) 294.40->294.37(phys 408.21) 294.37->294.34(phys 408.16) 294.34->294.30(phys 408.12) 294.30->294.27(phys 408.07)
  bars itemCounts=[1584]
book="בראשית" split=false lines=1584 open=792 thumbChanges=0 firstTop=297.81 range=297.81..297.81 anchorFrames!=first:0
  t1645:297.81@791+13.1
  wheel dir=1 297.81->298.60(phys 295.73) 298.60->299.75(phys 296.90) 299.75->300.75(phys 297.90) 300.75->301.75(phys 298.91) 301.75->302.74(phys 299.91) 302.74->303.73(phys 300.92)
  wheel dir=-1 303.73->302.72(phys 299.91) 302.72->301.71(phys 298.91) 301.71->300.70(phys 297.90) 300.70->299.68(phys 296.90) 299.68->298.67(phys 295.89) 298.67->297.65(phys 294.88)
  bars itemCounts=[1584]
book="בראשית" split=true lines=1584 open=792 thumbChanges=0 firstTop=297.81 range=297.81..297.81 anchorFrames!=first:0
  t1222:297.81@791+13.1
  wheel dir=1 297.81->298.60(phys 295.73) 298.60->299.75(phys 296.90) 299.75->300.75(phys 297.90) 300.75->301.75(phys 298.91) 301.75->302.74(phys 299.91) 302.74->303.73(phys 300.92)
  wheel dir=-1 303.73->302.72(phys 299.91) 302.72->301.71(phys 298.91) 301.71->300.69(phys 297.90) 300.69->299.68(phys 296.90) 299.68->298.66(phys 295.89) 298.66->297.65(phys 294.88)
FINISHED
```

## הבדיקה
```dart
// Local-only measurement for #8037 (never committed).
// Real Otzaria Linux app, real DB v41: open a book in the middle and log the
// main text scrollbar thumb every frame for 10 s, plus the list anchor.
// Run: flutter test integration_test/measure_8037_test.dart -d linux --dart-define=SHOTS_DIR=<dir>

import 'dart:io';

import 'package:flutter/gestures.dart' show PointerScrollEvent;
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
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/feedback/scrollable_positioned_list_scrollbar.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');

void _note(String s) {
  // ignore: avoid_print
  print('[M8037] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<void> _waitUntil(WidgetTester tester, bool Function() ok,
    {Duration timeout = const Duration(minutes: 3)}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('measure #8037', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    _note('lib=${await AppPaths.getLibraryPath()}');
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    await _pumpFor(tester, const Duration(seconds: 2));
    tabs.add(RemoveTabs(List.of(tabs.state.tabs)));
    await _pumpFor(tester, const Duration(seconds: 2));

    final library = await DataRepository.instance.library;
    final all = library.getAllBooks().whereType<TextBook>().toList();
    TextBook? byTitle(String t) {
      for (final b in all) {
        if (b.title == t) return b;
      }
      for (final b in all) {
        if (b.title.contains(t)) return b;
      }
      return null;
    }

    for (final spec in const [
      ('יבמות', false),
      ('יבמות', true),
      ('שבת', false),
      ('טור', false),
      ('בראשית', false),
      ('בראשית', true),
    ]) {
      final book = byTitle(spec.$1);
      if (book == null) {
        _note('book ${spec.$1} not found');
        continue;
      }
      tabs.add(RemoveTabs(List.of(tabs.state.tabs)));
      await _pumpFor(tester, const Duration(seconds: 2));
      // probe the length first
      final probe = TextBookTab(book: book, index: 0, splitedView: spec.$2);
      tabs.add(AddTab(probe));
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await _waitUntil(tester, () => probe.bloc.state is TextBookLoaded);
      final length = (probe.bloc.state as TextBookLoaded).content.length;
      tabs.add(RemoveTabs(List.of(tabs.state.tabs)));
      await _pumpFor(tester, const Duration(seconds: 2));
      final index = length ~/ 2;
      final source =
          TextBookTab(book: book, index: index, splitedView: spec.$2);
      final opened = DateTime.now();
      tabs.add(AddTab(source));
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      final samples = <String>[];
      String? last;
      var changes = 0;
      double? minTop, maxTop, firstTop;
      String? firstAnchor;
      var anchorChanges = 0;
      var logged = false;
      Element? mainElement;
      ScrollablePositionedListScrollbar? mainWidget;
      Finder thumbsOf() => find.descendant(
        of: find.byElementPredicate((e) => identical(e, mainElement)),
        matching: find.byKey(ScrollablePositionedListScrollbar.thumbKey),
      );
      Finder tracksOf() => find.descendant(
        of: find.byElementPredicate((e) => identical(e, mainElement)),
        matching: find.byKey(ScrollablePositionedListScrollbar.trackKey),
      );
      final sw = Stopwatch()..start();
      while (sw.elapsedMilliseconds < 10000) {
        await tester.pump(const Duration(milliseconds: 16));
        final bars = find.byType(ScrollablePositionedListScrollbar);
        ScrollablePositionedListScrollbar? main;
        Element? mainEl;
        final counts = <int>[];
        for (final e in bars.evaluate()) {
          final w = e.widget as ScrollablePositionedListScrollbar;
          counts.add(w.itemCount);
          if (main == null || w.itemCount > main.itemCount) {
            main = w;
            mainEl = e;
          }
        }
        if (!logged && counts.isNotEmpty) {
          logged = true;
          _note('  bars itemCounts=$counts');
        }
        if (main == null || mainEl == null) continue;
        mainElement = mainEl;
        mainWidget = main;
        final thumbs = find.descendant(
          of: find.byElementPredicate((e) => identical(e, mainEl)),
          matching: find.byKey(ScrollablePositionedListScrollbar.thumbKey),
        );
        final tracks = find.descendant(
          of: find.byElementPredicate((e) => identical(e, mainEl)),
          matching: find.byKey(ScrollablePositionedListScrollbar.trackKey),
        );
        if (thumbs.evaluate().isEmpty) continue;
        final tr = tester.getRect(tracks.first);
        final th = tester.getRect(thumbs.first);
        final top = th.top - tr.top;
        final a = main.scrollController.listController?.anchor;
        final anchor = a == null
            ? '-'
            : '${a.index}+${a.offsetInItem.toStringAsFixed(1)}';
        firstTop ??= top;
        firstAnchor ??= anchor;
        if (anchor != firstAnchor) anchorChanges++;
        minTop = minTop == null || top < minTop ? top : minTop;
        maxTop = maxTop == null || top > maxTop ? top : maxTop;
        final v = '${top.toStringAsFixed(2)}@$anchor';
        if (v != last) {
          changes++;
          samples.add('t${DateTime.now().difference(opened).inMilliseconds}:$v');
          last = v;
        }
      }
      _note(
        'book="${book.title}" split=${spec.$2} lines=$length open=$index '
        'thumbChanges=${changes - 1} firstTop=${firstTop?.toStringAsFixed(2)} '
        'range=${minTop?.toStringAsFixed(2)}..${maxTop?.toStringAsFixed(2)} '
        'anchorFrames!=first:$anchorChanges',
      );
      _note('  ${samples.take(60).join(' ')}');
      // גלגלת אחרי הפתיחה: האגודל צריך לזוז לכיוון הגלילה בלי קפיצה.
      for (final dir in [1, -1]) {
        final wheel = <String>[];
        for (var tick = 0; tick < 6; tick++) {
          final tr = tester.getRect(tracksOf().first);
          final th = tester.getRect(thumbsOf().first);
          final listRect = tester.getRect(
            find.byElementPredicate((e) => identical(e, mainElement)),
          );
          await tester.sendEventToBinding(
            PointerScrollEvent(
              position: listRect.center,
              scrollDelta: Offset(0, 120.0 * dir),
            ),
          );
          for (var f = 0; f < 20; f++) {
            await tester.pump(const Duration(milliseconds: 16));
          }
          final th2 = tester.getRect(thumbsOf().first);
          final pos = mainWidget!.scrollController.scrollController!.position;
          final range = pos.maxScrollExtent - pos.minScrollExtent;
          final physical =
              (tr.height - th2.height) * (pos.pixels - pos.minScrollExtent) / range;
          wheel.add(
            '${(th.top - tr.top).toStringAsFixed(2)}->${(th2.top - tr.top).toStringAsFixed(2)}'
            '(phys ${physical.toStringAsFixed(2)})',
          );
        }
        _note('  wheel dir=$dir ${wheel.join(' ')}');
      }
    }
    tabs.add(RemoveTabs(List.of(tabs.state.tabs)));
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('FINISHED');
  });
}
```
