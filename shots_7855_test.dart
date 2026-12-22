// Local-only harness for #7855 real-app shots (never committed).
import 'dart:io';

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
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/toc_expansion_settings.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/utils/navigation/open_book.dart';
import 'package:otzaria/widgets/lists/nav_tree_tile.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'x');
const _bookIds = String.fromEnvironment('BOOKIDS', defaultValue: '8036,1767');
const _line = int.fromEnvironment('LINE', defaultValue: 0);

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<bool> _waitUntil(WidgetTester tester, bool Function() ok,
    {Duration timeout = const Duration(minutes: 3)}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) return false;
    await tester.pump(const Duration(milliseconds: 100));
  }
  return true;
}

List<String> _texts() => <String>[
      for (final e in find.byType(Text).evaluate())
        if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
    ];

TextBookTab? _currentTab(BuildContext ctx) {
  final t = ctx.read<TabsBloc>().state.currentTab;
  return t is TextBookTab ? t : null;
}

void _logTiles(String tag) {
  final rows = <String>[];
  for (final e in find.byType(NavTreeTile).evaluate()) {
    final w = e.widget as NavTreeTile;
    final ro = e.renderObject;
    if (ro is! RenderBox || !ro.attached || !ro.hasSize) continue;
    final r = ro.localToGlobal(Offset.zero) & ro.size;
    if (r.bottom < 0 || r.top > 900) continue;
    rows.add('L${w.level}${w.isSelected ? '*' : ''} y=${r.top.round()} h=${r.height.round()} x=${r.left.round()}..${r.right.round()} "${w.title}"');
  }
  _note('$tag: visible NavTreeTile rows=${rows.length}');
  for (final r in rows.take(40)) {
    _note('$tag:   $r');
  }
  final levels = <int, int>{};
  for (final e in find.byType(NavTreeTile).evaluate()) {
    final l = (e.widget as NavTreeTile).level;
    levels[l] = (levels[l] ?? 0) + 1;
  }
  _note('$tag: tiles per level (built)=$levels');
}

Future<void> _shot(WidgetTester tester, BuildContext ctx, String name) async {
  final n = name;
  final texts = _texts();
  _note('$n: indexing=${texts.where((t) => t.contains('אינדוקס')).toList()} '
      'progress=${find.byType(ProgressIndicator).evaluate().length} '
      'dialogs=${find.byType(Dialog).evaluate().length} snackbars=${find.byType(SnackBar).evaluate().length} '
      'nav labels ${['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'].where(texts.contains).toList()} '
      'dark=${Theme.of(ctx).brightness}');
  _logTiles(n);
  final size = await windowManager.getSize();
  _note('ready $n window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$n.txt').writeAsStringSync(n);
  final done = File('$_dir/done_$n.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('#7855 heading levels shots', timeout: Timeout.none, (tester) async {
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
    await TocExpansionSettings.saveLevel(TocExpansionSettings.expandAll);
    final libPath = await AppPaths.getLibraryPath();
    _note('phase=$_phase lib=$libPath');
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
    final settings = ctx.read<SettingsBloc>();
    await Settings.setValue<bool>(SettingsRepository.keyFollowSystemTheme, false);
    settings.add(const UpdateDarkMode(false));
    final tabs = ctx.read<TabsBloc>();
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));

    final library = await DataRepository.instance.library;
    final all = library.getAllBooks().whereType<TextBook>().toList();
    for (final id in _bookIds.split(',').map(int.parse)) {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      final book = all.firstWhere((b) => b.id == id);
      _note('book id=${book.id} title=${book.title}');
      if (!ctx.mounted) return;
      openBook(ctx, book, _line, '', ignoreHistory: true);
      final ok = await _waitUntil(tester, () {
        final t = _currentTab(ctx);
        return t != null && t.book.id == id && t.bloc.state is TextBookLoaded;
      }, timeout: const Duration(seconds: 60));
      _note('loaded=$ok');
      await _pumpFor(tester, const Duration(seconds: 3));
      final tab = _currentTab(ctx)!;
      final st = tab.bloc.state as TextBookLoaded;
      _note('showLeftPane=${st.showLeftPane} toc roots=${st.tableOfContents.length}');
      if (!st.showLeftPane) {
        tab.bloc.add(const ToggleLeftPane(true));
        await _pumpFor(tester, const Duration(seconds: 3));
      }
      final nav = find.text('ניווט');
      _note('"ניווט" labels=${nav.evaluate().length}');
      if (nav.evaluate().isNotEmpty) {
        await tester.tap(nav.first, warnIfMissed: false);
        await _pumpFor(tester, const Duration(seconds: 3));
      }
      await _shot(tester, ctx, 'toc_${id}_light');
      settings.add(const UpdateDarkMode(true));
      await _pumpFor(tester, const Duration(seconds: 3));
      await _shot(tester, ctx, 'toc_${id}_dark');
      settings.add(const UpdateDarkMode(false));
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    _note('DONE $_phase');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
