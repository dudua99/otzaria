DONE (timing log, no PNG)

Linux debug build on Xvfb 1920x1080 + openbox, window 1280x800, library v41-20261126162443 seforim.db, Flutter 3.50.1, Ubuntu 24.04 native (WPE SDK 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg62).
BEFORE = upstream/dev 07971bf1cd ; AFTER = fix/inline-markers-single-render-6610-v3 cef5af0cda
Note: libavif15 is in pool/universe on old-releases (SHOTS.md path pool/main 404s); delete WEBKIT_HAS_WPE_PLATFORM_API from CMakeCache after a failed probe.

## BEFORE
```
[SHOTS] paths lib=/root/.local/share/otzaria/books
[SHOTS] book shulchan-aruch-oc = שולחן ערוך, אורח חיים
[SHOTS] book mesilat-yesharim = מסילת ישרים
[SHOTS] book bereshit = בראשית
[SHOTS] open shulchan-aruch-oc#0: loadedState=2885ms textShown=2886ms firstMarkersInVisible=4150ms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=1 hiddenFrames=0 frames=7 activeCommentators=0 jump=true
[SHOTS] open mesilat-yesharim#0: loadedState=975ms textShown=975ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=37 activeCommentators=0 jump=false
[SHOTS] open bereshit#0: loadedState=1124ms textShown=1124ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=26 activeCommentators=3 jump=false
[SHOTS] open shulchan-aruch-oc#1: loadedState=979ms textShown=979ms firstMarkersInVisible=1654ms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=11 hiddenFrames=0 frames=13 activeCommentators=3 jump=true
[SHOTS] open mesilat-yesharim#1: loadedState=741ms textShown=741ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=40 activeCommentators=0 jump=false
[SHOTS] open bereshit#1: loadedState=1048ms textShown=1048ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=29 activeCommentators=3 jump=false
[SHOTS] open shulchan-aruch-oc#2: loadedState=1304ms textShown=1305ms firstMarkersInVisible=1866ms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=11 hiddenFrames=0 frames=9 activeCommentators=3 jump=true
[SHOTS] open mesilat-yesharim#2: loadedState=939ms textShown=939ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=37 activeCommentators=0 jump=false
[SHOTS] open bereshit#2: loadedState=1080ms textShown=1080ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=24 activeCommentators=3 jump=false
[SHOTS] open shulchan-aruch-oc#3: loadedState=1044ms textShown=1045ms firstMarkersInVisible=1624ms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=11 hiddenFrames=0 frames=12 activeCommentators=3 jump=true
[SHOTS] open mesilat-yesharim#3: loadedState=1186ms textShown=1186ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=26 activeCommentators=0 jump=false
[SHOTS] open bereshit#3: loadedState=701ms textShown=701ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=63 activeCommentators=3 jump=false
[SHOTS] finished
```
## AFTER
```
[SHOTS] paths lib=/root/.local/share/otzaria/books
[SHOTS] book shulchan-aruch-oc = שולחן ערוך, אורח חיים
[SHOTS] book mesilat-yesharim = מסילת ישרים
[SHOTS] book bereshit = בראשית
[SHOTS] open shulchan-aruch-oc#0: loadedState=1645ms textShown=3489ms firstMarkersInVisible=2239ms shownWithMarkers=true markedVisibleAtShown=11 finalMarkedVisible=11 hiddenFrames=9 frames=13 activeCommentators=3 jump=false
[SHOTS] open mesilat-yesharim#0: loadedState=617ms textShown=617ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=62 activeCommentators=0 jump=false
[SHOTS] open bereshit#0: loadedState=1142ms textShown=1142ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=53 activeCommentators=3 jump=false
[SHOTS] open shulchan-aruch-oc#1: loadedState=731ms textShown=2138ms firstMarkersInVisible=1280ms shownWithMarkers=true markedVisibleAtShown=11 finalMarkedVisible=11 hiddenFrames=8 frames=21 activeCommentators=3 jump=false
[SHOTS] open mesilat-yesharim#1: loadedState=565ms textShown=565ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=79 activeCommentators=0 jump=false
[SHOTS] open bereshit#1: loadedState=843ms textShown=843ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=71 activeCommentators=3 jump=false
[SHOTS] open shulchan-aruch-oc#2: loadedState=525ms textShown=1640ms firstMarkersInVisible=972ms shownWithMarkers=true markedVisibleAtShown=11 finalMarkedVisible=11 hiddenFrames=6 frames=25 activeCommentators=3 jump=false
[SHOTS] open mesilat-yesharim#2: loadedState=555ms textShown=555ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=76 activeCommentators=0 jump=false
[SHOTS] open bereshit#2: loadedState=874ms textShown=874ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=69 activeCommentators=3 jump=false
[SHOTS] open shulchan-aruch-oc#3: loadedState=696ms textShown=1620ms firstMarkersInVisible=1143ms shownWithMarkers=true markedVisibleAtShown=11 finalMarkedVisible=11 hiddenFrames=5 frames=22 activeCommentators=3 jump=false
[SHOTS] open mesilat-yesharim#3: loadedState=507ms textShown=507ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=73 activeCommentators=0 jump=false
[SHOTS] open bereshit#3: loadedState=966ms textShown=966ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=65 activeCommentators=3 jump=false
[SHOTS] finished
```
## AFTER (first try, wait never engaged: resolveFixedPageDefault bug, fixed in cef5af0cda)
```
[SHOTS] open shulchan-aruch-oc#0: loadedState=2391ms textShown=2391ms firstMarkersInVisible=3562ms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=1 hiddenFrames=0 frames=10 activeCommentators=0 jump=true
[SHOTS] open mesilat-yesharim#0: loadedState=808ms textShown=808ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=51 activeCommentators=0 jump=false
[SHOTS] open bereshit#0: loadedState=950ms textShown=950ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=30 activeCommentators=3 jump=false
[SHOTS] open shulchan-aruch-oc#1: loadedState=793ms textShown=793ms firstMarkersInVisible=1354ms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=11 hiddenFrames=0 frames=14 activeCommentators=3 jump=true
[SHOTS] open mesilat-yesharim#1: loadedState=872ms textShown=872ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=41 activeCommentators=0 jump=false
[SHOTS] open bereshit#1: loadedState=833ms textShown=833ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=42 activeCommentators=3 jump=false
[SHOTS] open shulchan-aruch-oc#2: loadedState=849ms textShown=849ms firstMarkersInVisible=1277ms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=11 hiddenFrames=0 frames=19 activeCommentators=3 jump=true
[SHOTS] open mesilat-yesharim#2: loadedState=467ms textShown=467ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=57 activeCommentators=0 jump=false
[SHOTS] open bereshit#2: loadedState=720ms textShown=720ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=36 activeCommentators=3 jump=false
[SHOTS] open shulchan-aruch-oc#3: loadedState=836ms textShown=836ms firstMarkersInVisible=1383ms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=11 hiddenFrames=0 frames=17 activeCommentators=3 jump=true
[SHOTS] open mesilat-yesharim#3: loadedState=704ms textShown=704ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=50 activeCommentators=0 jump=false
[SHOTS] open bereshit#3: loadedState=794ms textShown=794ms firstMarkersInVisible=nullms shownWithMarkers=false markedVisibleAtShown=0 finalMarkedVisible=0 hiddenFrames=0 frames=38 activeCommentators=3 jump=false
```
## probe test
```dart
// Local-only real-app timing probe for #6610 (never committed).
// Opens books in the real Linux app with the v41 library and logs, per frame,
// when the reader text is shown and whether the visible lines carry markers.
// Run: flutter test integration_test/timing_6610_test.dart -d linux --dart-define=SHOTS_DIR=<dir>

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
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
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

bool _awaiting(TextBookLoaded s) {
  try {
    return (s as dynamic).awaitingInitialLinks as bool;
  } on NoSuchMethodError {
    return false; // BEFORE build: the field does not exist, text always shown
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('timing #6610', timeout: Timeout.none, (tester) async {
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final libPath = await AppPaths.getLibraryPath();
    _note('paths lib=$libPath');
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final library = await DataRepository.instance.library;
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
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));

    final books = library.getAllBooks().whereType<TextBook>().toList();
    TextBook? find1(bool Function(String) ok) {
      for (final b in books) {
        if (ok(b.title)) return b;
      }
      return null;
    }

    final targets = <(String, TextBook?, int)>[
      (
        'shulchan-aruch-oc',
        find1((t) => t == 'שולחן ערוך, אורח חיים') ??
            find1((t) => t.contains('שולחן ערוך') && t.contains('אורח חיים')),
        40,
      ),
      ('mesilat-yesharim', find1((t) => t == 'מסילת ישרים'), 5),
      ('bereshit', find1((t) => t == 'בראשית'), 5),
    ];
    for (final t in targets) {
      _note('book ${t.$1} = ${t.$2?.title}');
    }

    Future<void> openAndMeasure(String label, TextBook book, int index) async {
      final tab = TextBookTab(book: book, index: index);
      final sw = Stopwatch()..start();
      tabs.add(AddTab(tab));
      int? tLoaded;
      int? tShown;
      int? tMarkers;
      var shownWithMarkers = false;
      var frames = 0;
      var hiddenFrames = 0;
      var markersAtShown = 0;
      while (sw.elapsedMilliseconds < 6000) {
        await tester.pump(const Duration(milliseconds: 8));
        frames++;
        final st = tab.bloc.state;
        if (st is! TextBookLoaded) continue;
        tLoaded ??= sw.elapsedMilliseconds;
        final awaiting = _awaiting(st);
        if (awaiting) hiddenFrames++;
        final visible = st.visibleIndices;
        final marked = visible
            .where((i) => st.bodyAnchorLinksAt(i).isNotEmpty)
            .length;
        if (!awaiting && tShown == null) {
          tShown = sw.elapsedMilliseconds;
          markersAtShown = marked;
          shownWithMarkers = marked > 0;
        }
        if (marked > 0 && tMarkers == null) {
          tMarkers = sw.elapsedMilliseconds;
        }
        if (tShown != null &&
            tMarkers != null &&
            sw.elapsedMilliseconds > 3000) {
          break;
        }
      }
      final st = tab.bloc.state;
      final finalMarked = st is TextBookLoaded
          ? st.visibleIndices
                .where((i) => st.bodyAnchorLinksAt(i).isNotEmpty)
                .length
          : -1;
      final active = st is TextBookLoaded ? st.activeCommentators.length : -1;
      _note(
        'open $label: loadedState=${tLoaded}ms textShown=${tShown}ms '
        'firstMarkersInVisible=${tMarkers}ms shownWithMarkers=$shownWithMarkers '
        'markedVisibleAtShown=$markersAtShown finalMarkedVisible=$finalMarked '
        'hiddenFrames=$hiddenFrames frames=$frames activeCommentators=$active '
        'jump=${tShown != null && tMarkers != null && tMarkers > tShown}',
      );
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
    }

    for (var round = 0; round < 4; round++) {
      for (final t in targets) {
        final book = t.$2;
        if (book == null) continue;
        await openAndMeasure('${t.$1}#$round', book, t.$3);
      }
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
