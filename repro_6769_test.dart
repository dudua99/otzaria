// Local-only real-app reproduction for #6769 (never committed).
import 'dart:io';
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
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
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

void _note(String s) {
  // ignore: avoid_print
  print('[REPRO] $s');
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('numbered lines selection (#6769)', timeout: Timeout.none, (
    tester,
  ) async {
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    while (find.byType(App).evaluate().isEmpty) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    _note('lib=${await AppPaths.getLibraryPath()}');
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
    await windowManager.setSize(const Size(1536, 864));
    await windowManager.setPosition(Offset.zero);
    final book = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == 'דור המלקטים על יורה דעה',
    );
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    final tab = TextBookTab(
      book: book,
      index: 118861,
      commentators: const [],
      splitedView: false,
    );
    tabs.add(AddTab(tab));
    for (var i = 0; i < 60 && tab.bloc.state is! TextBookLoaded; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    await _pumpFor(tester, const Duration(seconds: 6));
    _note('loaded=${tab.bloc.state is TextBookLoaded}');

    RenderParagraph para(String start) => tester.allRenderObjects
        .whereType<RenderParagraph>()
        .firstWhere((p) => p.text.toPlainText().startsWith(start));
    final p6 = para('6. של"ה');
    final p8 = para('8. כלי יקר');
    Rect global(RenderParagraph p, int from, int to) {
      final box = p
          .getBoxesForSelection(
            TextSelection(baseOffset: from, extentOffset: to),
          )
          .map((b) => b.toRect())
          .reduce((a, b) => a.expandToInclude(b));
      return Rect.fromPoints(
        p.localToGlobal(box.topLeft),
        p.localToGlobal(box.bottomRight),
      );
    }

    final num6 = global(p6, 0, 2);
    final t8 = p8.text.toPlainText();
    final word8 = global(p8, t8.indexOf('יקר'), t8.indexOf('יקר') + 3);
    _note('num6=$num6 word8=$word8');
    for (final dir in ['down', 'up']) {
      final a = Offset(num6.right + 2, num6.center.dy);
      final b = Offset(word8.left + 1, word8.center.dy);
      final g = await tester.startGesture(
        dir == 'down' ? a : b,
        kind: PointerDeviceKind.mouse,
      );
      await _pumpFor(tester, const Duration(milliseconds: 300));
      for (var i = 1; i <= 10; i++) {
        final s = dir == 'down' ? a : b;
        final e = dir == 'down' ? b : a;
        await g.moveTo(Offset.lerp(s, e, i / 10)!);
        await _pumpFor(tester, const Duration(milliseconds: 100));
      }
      await g.up();
      await _pumpFor(tester, const Duration(seconds: 1));
      for (final p in tester.allRenderObjects.whereType<RenderParagraph>()) {
        final t = p.text.toPlainText();
        if (!RegExp(r'^[5-9]\. ').hasMatch(t)) continue;
        final numBoxes = p
            .getBoxesForSelection(
              const TextSelection(baseOffset: 0, extentOffset: 2),
            )
            .map((x) => x.toRect())
            .toList();
        _note(
          '$dir para ${t.substring(0, 2)} len=${t.length} '
          'codeUnits=${t.codeUnits.take(4).toList()} sel=${p.selections} '
          'num=$numBoxes',
        );
      }
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyC);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await _pumpFor(tester, const Duration(seconds: 1));
      final clip = await Clipboard.getData(Clipboard.kTextPlain);
      final c = clip?.text ?? '';
      _note(
        '$dir clipboard len=${c.length} has7=${c.contains('7. אברבנאל')} '
        'has8=${c.contains('8. כלי')} start=${c.length > 20 ? c.substring(0, 20) : c}',
      );
      await tester.tapAt(const Offset(700, 820));
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    _note('done');
  });
}
