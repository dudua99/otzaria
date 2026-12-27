// Local-only QA probe for re8304 (#8037), never committed.
// flutter drive --profile -d linux --driver test_driver/integration_test.dart
//   --target integration_test/thumb_probe_test.dart --dart-define=OUT=<dir> --dart-define=PHASE=<p>
// Opens long books at a middle line like find-ref does and logs, every frame
// for 10 s: the reader's thumb top, scroll pixels/range and the first visible
// line (content anchor). Thumb travel while the anchor is unchanged is the
// #8037 symptom (thumb moves, text does not).
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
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
import 'package:otzaria/text_book/utils/view_mode_preferences.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/utils/navigation/open_book.dart';
import 'package:otzaria/widgets/feedback/scrollable_positioned_list_scrollbar.dart';
import 'package:window_manager/window_manager.dart';

const _out = String.fromEnvironment('OUT', defaultValue: '/tmp/w/out');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'x');
const _runs = int.fromEnvironment('RUNS', defaultValue: 3);

void _note(String s) {
  // ignore: avoid_print
  print('[THUMB] $s');
  File('$_out/thumb_$_phase.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _waitUntil(WidgetTester tester, bool Function() ok) async {
  final end = DateTime.now().add(const Duration(minutes: 3));
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  testWidgets('thumb probe $_phase', timeout: Timeout.none, (tester) async {
    try {
      await _body(tester);
    } catch (e, st) {
      _note('EXC $e\n$st');
      rethrow;
    }
  });
}

Future<void> _body(WidgetTester tester) async {
  Directory(_out).createSync(recursive: true);
  WidgetsApp.debugAllowBannerOverride = false;
  app.main(const <String>[]);
  await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
  await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
  await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
  await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
  final ctx = tester.element(find.byType(App));
  final tabs = ctx.read<TabsBloc>();
  final settings = ctx.read<SettingsBloc>();
  await _pumpFor(tester, const Duration(seconds: 8));
  final skip = find.text('דלג — אגלה לבד');
  if (skip.evaluate().isNotEmpty) {
    await tester.tap(skip.first);
    await _pumpFor(tester, const Duration(seconds: 2));
  }
  settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
  settings.add(const UpdateSettingsLanguageCode('he'));
  settings.add(const UpdateThemeMode(ThemeMode.light));
  tabs.add(CloseAllTabs());
  await _pumpFor(tester, const Duration(seconds: 2));
  await windowManager.setSize(const Size(1280, 1000));
  await windowManager.setPosition(Offset.zero);
  await _pumpFor(tester, const Duration(seconds: 2));
  final library = await DataRepository.instance.library;
  final all = library.getAllBooks().whereType<TextBook>().toList();
  final targets = <(String, int)>[
    ('שולחן ערוך, אורח חיים', 2500),
    ('משנה ברורה', 6000),
    ('תלמוד בבלי, יבמות', 2000),
    ('יבמות', 2000),
    ('רמב"ם, הלכות שבת', 300),
  ];
  ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
  await _pumpFor(tester, const Duration(seconds: 2));
  for (final (title, index) in targets) {
    final book = all.where((b) => b.title == title).firstOrNull;
    if (book == null) {
      _note('missing book $title');
      continue;
    }
    ViewModePreferences.rememberKind(book, ReaderViewKind.text);
    for (var run = 0; run < _runs; run++) {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      final name = '$title@$index#$run';
      openBook(ctx, book, index, '',
          ignoreHistory: true,
          explicitIndex: true,
          selectLine: true,
          requiresStableLayout: true);
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await tester.pump();
      final waitEnd = DateTime.now().add(const Duration(seconds: 5));
      while (tabs.state.tabs.whereType<TextBookTab>().isEmpty &&
          DateTime.now().isBefore(waitEnd)) {
        await tester.pump(const Duration(milliseconds: 16));
      }
      final opened = tabs.state.tabs.whereType<TextBookTab>().toList();
      if (opened.isEmpty) {
        _note('no text tab for $name: ${tabs.state.tabs.map((t) => t.runtimeType).join(',')}');
        continue;
      }
      final tab = opened.last;
      final t0 = DateTime.now();
      double? lastTop;
      String? lastAnchor;
      var stillTravel = 0.0, travel = 0.0, stillMoves = 0, frames = 0;
      final rows = <String>[];
      while (DateTime.now().difference(t0) < const Duration(seconds: 10)) {
        await tester.pump(const Duration(milliseconds: 16));
        final ms = DateTime.now().difference(t0).inMilliseconds;
        final controller = tab.lines.itemController;
        final scroll = controller.scrollController;
        if (scroll == null || !scroll.hasClients) continue;
        // The reader's own thumb: the bar whose list is this controller.
        Rect? thumb;
        for (final e in find
            .byType(ScrollablePositionedListScrollbar)
            .evaluate()) {
          final w = e.widget as ScrollablePositionedListScrollbar;
          if (!identical(w.scrollController, controller)) continue;
          final f = find.descendant(
              of: find.byWidget(w),
              matching:
                  find.byKey(ScrollablePositionedListScrollbar.thumbKey));
          if (f.evaluate().isNotEmpty) thumb = tester.getRect(f.first);
        }
        if (thumb == null) continue;
        final p = scroll.position;
        final a = controller.anchor;
        final anchor = a == null
            ? '-'
            : '${a.index}:${a.offsetInItem.toStringAsFixed(1)}';
        frames++;
        final top = thumb.top;
        if (lastTop != null) {
          final d = (top - lastTop).abs();
          travel += d;
          if (anchor == lastAnchor && d > 0.5) {
            stillTravel += d;
            stillMoves++;
          }
        }
        if (lastTop == null || (top - lastTop).abs() > 0.05 || anchor != lastAnchor) {
          rows.add('$ms\ttop=${top.toStringAsFixed(1)}\th=${thumb.height.toStringAsFixed(1)}'
              '\tpx=${p.pixels.toStringAsFixed(0)}/${p.maxScrollExtent.toStringAsFixed(0)}\tanchor=$anchor');
        }
        lastTop = top;
        lastAnchor = anchor;
      }
      // Wheel: 12 notches down then 12 up over the reader; the thumb must never
      // step against the scroll direction.
      final ctl = tab.lines.itemController;
      Rect? readerThumb() {
        for (final e in find.byType(ScrollablePositionedListScrollbar).evaluate()) {
          final w = e.widget as ScrollablePositionedListScrollbar;
          if (!identical(w.scrollController, ctl)) continue;
          final f = find.descendant(of: find.byWidget(w),
              matching: find.byKey(ScrollablePositionedListScrollbar.thumbKey));
          if (f.evaluate().isNotEmpty) return tester.getRect(f.first);
        }
        return null;
      }
      final bar = find.byType(ScrollablePositionedListScrollbar).evaluate().where(
          (e) => identical((e.widget as ScrollablePositionedListScrollbar).scrollController, ctl));
      var wheelBack = 0.0, wheelSteps = 0;
      if (bar.isNotEmpty) {
        final box = bar.first.renderObject! as RenderBox;
        final center = box.localToGlobal(box.size.center(Offset.zero));
        final pointer = TestPointer(7, PointerDeviceKind.mouse);
        await tester.sendEventToBinding(pointer.hover(center));
        for (final dy in [...List.filled(12, 120.0), ...List.filled(12, -120.0)]) {
          final before = readerThumb()?.top;
          await tester.sendEventToBinding(pointer.scroll(Offset(0, dy)));
          for (var f = 0; f < 6; f++) {
            await tester.pump(const Duration(milliseconds: 16));
            final now = readerThumb()?.top;
            if (before != null && now != null) {
              final back = dy > 0 ? before - now : now - before;
              if (back > wheelBack) wheelBack = back;
            }
          }
          wheelSteps++;
        }
      }
      _note('== $name wheelSteps=$wheelSteps maxThumbStepAgainstWheel=${wheelBack.toStringAsFixed(1)}');
      _note('== $name frames=$frames thumbTravel=${travel.toStringAsFixed(1)} '
          'travelWithTextStill=${stillTravel.toStringAsFixed(1)} movesWithTextStill=$stillMoves');
      for (final r in rows) {
        _note('  $r');
      }
    }
  }
  _note('DONE');
}
