// Local-only helper for the #7666 screenshots (never committed).

import 'dart:io';
import 'dart:ui';

import 'package:fluentui_system_icons/fluentui_system_icons.dart';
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
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:flutter/gestures.dart';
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

/// Signals the external capture script and waits until it saved the window.
Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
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

Future<void> _resize(WidgetTester tester, double w, double h) async {
  await windowManager.setSize(Size(w, h));
  await windowManager.setPosition(Offset.zero);
  await _pumpFor(tester, const Duration(seconds: 2));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('page shape side column drag past left edge (#7666)', timeout: Timeout.none, (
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
    final libPath = await AppPaths.getLibraryPath();
    _note('paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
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
    final books = library.getAllBooks();
    final nazir = books.whereType<TextBook>().firstWhere(
      (b) => b.title == 'נזיר' && b.topics.contains('בבלי'),
      orElse: () => books.whereType<TextBook>().firstWhere((b) => b.title == 'נזיר'),
    );
    _note('book ${nazir.title} topics=${nazir.topics}');
    await _resize(tester, 1280, 800);
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    final tab = TextBookTab(
      book: nazir,
      index: 20,
      splitedView: false,
      showPageShapeView: true,
    );
    tabs.add(AddTab(tab));
    for (var i = 0; i < 25; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    final rail = <String>{
      for (final e in find.byType(Text).evaluate())
        if (RegExp(r'^(ספרייה|חיפוש|עיון|כלים|הגדרות|Library|Search|Settings)$').hasMatch((e.widget as Text).data ?? ''))
          (e.widget as Text).data!,
    };
    _note('rail labels: $rail');
    final viewers = find.byType(SimpleTextViewer).evaluate().toList();
    for (final v in viewers) {
      final w = v.widget as SimpleTextViewer;
      _note('viewer main=${w.isMainText} title=${w.title} rect=${tester.getRect(find.byWidget(w))}');
    }
    // The narrowest commentary column.
    final side = viewers
        .where((v) => !(v.widget as SimpleTextViewer).isMainText)
        .map((v) => find.byWidget(v.widget))
        .reduce((a, b) => tester.getRect(a).width <= tester.getRect(b).width ? a : b);
    final panel = tester.getRect(side);
    _note('side column rect=$panel');
    // A visible paragraph of at least 3 lines.
    final paragraphs = find.descendant(of: side, matching: find.byWidgetPredicate((w) => w is RichText));
    Rect? para;
    for (final e in paragraphs.evaluate()) {
      final r = tester.getRect(find.byWidget(e.widget));
      if (r.top > panel.top + 40 && r.bottom < panel.bottom - 20 && r.height > 70 && r.width > panel.width * 0.6) {
        para = r;
        break;
      }
    }
    _note('paragraph rect=$para');
    if (para == null) throw StateError('no paragraph');
    final line = (await _lineHeight(tester, paragraphs)) ?? 24.0;
    final start = Offset(para.center.dx, para.top + line * 0.5);
    final rowY = para.top + line * 1.5;
    final gesture = await tester.startGesture(start, kind: PointerDeviceKind.mouse);
    await tester.pump(const Duration(milliseconds: 50));
    for (final p in [
      Offset(start.dx - 10, rowY),
      Offset(para.left + 3, rowY),
      Offset(para.left - 4, rowY),
      Offset(panel.left - 8, rowY),
    ]) {
      await gesture.moveTo(p);
      await tester.pump(const Duration(milliseconds: 30));
      _note('pointer at $p -> ${_endpoints(tester, side)}');
    }
    await gesture.up();
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('after release ${_endpoints(tester, side)}');
    await _shot(tester, 'side_column_drag');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}

Future<double?> _lineHeight(WidgetTester tester, Finder paragraphs) async => null;

String _endpoints(WidgetTester tester, Finder side) {
  final region = find.descendant(
    of: side,
    matching: find.byWidgetPredicate((w) => w is SelectableRegion),
  );
  if (region.evaluate().isEmpty) return 'no region';
  final state = tester.state<SelectableRegionState>(region.first);
  try {
    return state.selectionEndpoints.map((e) => e.point).toList().toString();
  } catch (_) {
    return 'no selection';
  }
}
