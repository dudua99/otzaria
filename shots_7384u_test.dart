// Local-only real-app shots for 7384u (never committed).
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
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/utils/text/text_manipulation.dart' as utils;
import 'package:otzaria/widgets/misc/app_context_menu.dart';
import 'package:window_manager/window_manager.dart';

const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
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

List<String> _allTexts(Finder scope) {
  final out = <String>[];
  for (final e
      in find
          .descendant(of: scope, matching: find.byType(Text))
          .evaluate()) {
    final w = e.widget as Text;
    final s = w.data ?? w.textSpan?.toPlainText() ?? '';
    if (s.trim().isEmpty) continue;
    out.add(s.length > 60 ? '${s.substring(0, 60)}…' : s);
  }
  return out;
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  final size = await windowManager.getSize();
  final busy =
      find.byType(CircularProgressIndicator).evaluate().length +
      find.byType(LinearProgressIndicator).evaluate().length;
  final idx = find.textContaining('אינדוקס').evaluate().length;
  final snacks = find.byType(SnackBar).evaluate().length;
  final rail = [
    for (final l in ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות',
        'Library', 'Settings'])
      if (find.text(l).evaluate().isNotEmpty) l,
  ];
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'progress=$busy indexText=$idx snackbars=$snacks rail=$rail',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

String _norm(String s) => utils
    .removeVolwels(s.replaceAll(RegExp(r'<[^>]*>'), ''))
    .replaceAll(RegExp(r'[^א-ת ]'), '')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();

String _paraText(RenderObject root) {
  final out = <String>[];
  void visit(RenderObject o) {
    if (o is RenderParagraph) out.add(o.text.toPlainText());
    o.visitChildren(visit);
  }

  visit(root);
  return out.join(' ');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('commentary report menu (7384u) $_phase', timeout: Timeout.none, (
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
    _note('phase=$_phase paths lib=$libPath');
    if (libPath !=
        '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: wrong library path');
      File('$_dir/finished.txt').writeAsStringSync('fail');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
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
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    final bereshit = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == 'בראשית',
    );
    _note('book: ${bereshit.title} cat=${bereshit.categoryPath}');
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    final tab = TextBookTab(
      book: bereshit,
      index: 3,
      commentators: const ['רש"י על בראשית'],
      commentaryPaneOpen: true,
      splitedView: true,
    );
    tabs.add(AddTab(tab));
    for (var i = 0; i < 60; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
      final s = tab.bloc.state;
      if (s is TextBookLoaded && s.commentatorsLoaded) break;
    }
    await _pumpFor(tester, const Duration(seconds: 6));
    final st = tab.bloc.state as TextBookLoaded;
    _note('active=${st.activeCommentators} links=${st.links.length}');

    final items = find.byWidgetPredicate(
      (w) => w.runtimeType.toString() == '_CommentaryLinkItem',
    );
    await _waitUntil(
      tester,
      () => items.evaluate().isNotEmpty,
      timeout: const Duration(seconds: 60),
    );
    final regions = find.descendant(
      of: items.first,
      matching: find.byType(AppContextMenuRegion),
    );
    final box = regions.evaluate().first.renderObject as RenderBox;
    final r = box.localToGlobal(Offset.zero) & box.size;
    final raw = _paraText(box);
    _note('items=${items.evaluate().length} first rect=$r text="${raw.length > 50 ? raw.substring(0, 50) : raw}"');
    final target = Offset(r.center.dx, r.top + 30);
    TestGesture? mouse;

    Future<void> openMenu() async {
      await mouse?.removePointer();
      final g = mouse = await tester.createGesture(
        kind: PointerDeviceKind.mouse,
        buttons: kSecondaryMouseButton,
      );
      await g.addPointer(location: target);
      await g.down(target);
      await tester.pump(const Duration(milliseconds: 50));
      await g.up();
      await _pumpFor(tester, const Duration(seconds: 2));
      final all = _allTexts(find.byType(Overlay).first);
      _note('menu at=$target texts=${all.where((t) => t.length < 40).toList()}');
      _note(
        'rows: old book=${find.text('דווח על טעות בספר').evaluate().length} '
        'old target=${find.text('דווח על יעד הקישור').evaluate().length} '
        'new=${find.text('דווח').evaluate().length}',
      );
    }

    Future<void> openSubmenu() async {
      final row = find.text('דווח');
      if (row.evaluate().isEmpty) return;
      await mouse!.moveTo(tester.getCenter(row.last));
      await _pumpFor(tester, const Duration(seconds: 2));
      if (find.text('על טעות בספר').evaluate().isEmpty) {
        _note('submenu did not open on hover; touch tap');
        await tester.tap(row.last);
        await _pumpFor(tester, const Duration(seconds: 2));
      }
      _note(
        'submenu: book=${find.text('על טעות בספר').evaluate().length} '
        'target=${find.text('על יעד הקישור').evaluate().length}',
      );
    }

    Future<void> closeMenus() async {
      for (var i = 0; i < 3; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await _pumpFor(tester, const Duration(milliseconds: 400));
      }
      await mouse?.moveTo(const Offset(640, 780));
    }

    for (final dark in [false, true]) {
      settings.add(UpdateThemeMode(dark ? ThemeMode.dark : ThemeMode.light));
      await _pumpFor(tester, const Duration(seconds: 2));
      final t = dark ? 'dark' : 'light';
      _note('dark=${settings.state.isDarkMode}');
      await openMenu();
      await _shot(tester, 'menu_$t');
      if (_phase == 'after') {
        await openSubmenu();
        await _shot(tester, 'submenu_$t');
      }
      await closeMenus();
    }

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
