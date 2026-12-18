// Local-only helper for the #7496 prototype real-app screenshots (never committed).
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/indexing/bloc/indexing_event.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tools/open_tool_tab.dart';
import 'package:otzaria/tools/shamor_zachor/models/book_model.dart';
import 'package:otzaria/tools/shamor_zachor/providers/shamor_zachor_data_provider.dart';
import 'package:otzaria/tools/shamor_zachor/providers/shamor_zachor_progress_provider.dart';
import 'package:otzaria/tools/shamor_zachor/widgets/category_books_grid.dart';
import 'package:otzaria/tools/shamor_zachor/widgets/shamor_zachor_sidebar.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:provider/provider.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');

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

Future<void> _waitUntil(WidgetTester tester, bool Function() ok,
    {Duration timeout = const Duration(minutes: 3)}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 200));
  }
}

void _state(String name) {
  int n(Finder f) => f.evaluate().length;
  final he = {for (final l in ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות']) l: n(find.text(l))};
  final grid = find.byType(CategoryBooksGrid);
  final texts = find
      .descendant(of: grid, matching: find.byType(Text))
      .evaluate()
      .map((e) => (e.widget as Text).data)
      .whereType<String>()
      .where((t) => t.contains('מתוך') || t.contains('סה"כ') || t.endsWith('%'))
      .take(24)
      .toList();
  _note('$name navRail=$he grid=${n(grid)} linear=${n(find.byType(LinearProgressIndicator))} '
      'indexing=${n(find.textContaining('אינדוקס'))} circular=${n(find.byType(CircularProgressIndicator))} '
      'snack=${n(find.byType(SnackBar))} dialogs=${n(find.byType(Dialog))}');
  _note('$name texts=$texts');
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  _state('$_phase/$name');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}

Future<void> _tap(WidgetTester tester, Finder f, String label) async {
  _note('tap "$label" candidates=${f.evaluate().length}');
  if (f.evaluate().isEmpty) return;
  await tester.ensureVisible(f.first);
  await _pumpFor(tester, const Duration(milliseconds: 600));
  await tester.tap(f.first, warnIfMissed: false);
  await _pumpFor(tester, const Duration(seconds: 2));
}

Iterable<(BookCategory, String, BookDetails)> _books(BookCategory c) sync* {
  for (final e in c.books.entries) {
    yield (c, e.key, e.value);
  }
  for (final s in c.subcategories ?? const <BookCategory>[]) {
    yield* _books(s);
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('7496 shots', timeout: Timeout.none, (tester) async {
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
    _note('phase=$_phase lib=$libPath LANG=${Platform.environment['LANG']}');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    await _pumpFor(tester, const Duration(seconds: 10));
    try {
      ctx.read<IndexingBloc>().add(CancelIndexing());
    } catch (e) {
      _note('cancel indexing failed $e');
    }
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    // open the tool
    openToolTabById(tester.element(find.byType(Scaffold).first), 'builtin.shamor_zachor');
    _note('openToolTabById builtin.shamor_zachor');
    await _waitUntil(tester, () => find.byType(ShamorZachorSidebar).evaluate().isNotEmpty,
        timeout: const Duration(minutes: 2));
    await _pumpFor(tester, const Duration(seconds: 3));
    final sctx = tester.element(find.byType(ShamorZachorSidebar));
    final data = sctx.read<ShamorZachorDataProvider>();
    final progress = sctx.read<ShamorZachorProgressProvider>();
    await data.ensureLoaded();
    await progress.ensureLoaded();
    final tops = data.allBookData.keys.toList();
    _note('top categories=$tops');
    String? topFor(bool Function(String) p) {
      for (final t in tops) {
        if (p(t)) return t;
      }
      return null;
    }

    final shas = topFor((t) => t.contains('בבלי') || t.contains('ש"ס') || t.contains('תלמוד'));
    final tanach = topFor((t) => t.contains('תנ"ך') || t.contains('תנ״ך') || t.contains('תנך') || t.contains('מקרא'));
    _note('shas=$shas tanach=$tanach');
    // sample progress: amudim / perakim from the start of each book
    final plan = <String, Map<String, int>>{
      if (shas != null) shas: {'ברכות': 60, 'שבת': 24, 'פסחים': 10},
      if (tanach != null) tanach: {'בראשית': 20},
    };
    for (final entry in plan.entries) {
      final top = data.allBookData[entry.key]!;
      for (final (cat, name, details0) in _books(top)) {
        final count = entry.value[name];
        if (count == null || details0.id == null) continue;
        final id = details0.id!;
        final details = progress.bookDetailsForTracking(details0);
        final cols = progress.getColumnsForBook(id);
        if (cols.isEmpty) {
          _note('no columns for $name');
          continue;
        }
        await progress.toggleRangeForColumnById(id, details, cols.first.id, 0, count - 1, true);
        _note('marked ${entry.key}/${cat.name}/$name id=$id items=${details.totalLearnableItems} '
            'pct=${progress.getLearnProgressPercentageById(id, details0).toStringAsFixed(3)}');
      }
    }
    await _pumpFor(tester, const Duration(seconds: 2));

    Finder inGrid(String t) =>
        find.descendant(of: find.byType(CategoryBooksGrid), matching: find.text(t));
    Finder inSide(String t) =>
        find.descendant(of: find.byType(ShamorZachorSidebar), matching: find.text(t));
    Future<void> scrollTop() async {
      final s = find.descendant(of: find.byType(CategoryBooksGrid), matching: find.byType(Scrollable));
      if (s.evaluate().isNotEmpty) {
        final st = tester.state<ScrollableState>(s.first);
        st.position.jumpTo(0);
        await _pumpFor(tester, const Duration(seconds: 1));
      }
    }

    for (final dark in [false, true]) {
      final suffix = dark ? '_dark' : '';
      ctx.read<SettingsBloc>().add(const UpdateFollowSystemTheme(false));
      ctx.read<SettingsBloc>().add(UpdateDarkMode(dark));
      await _pumpFor(tester, const Duration(seconds: 2));
      // all books
      await _tap(tester, inSide('כל הספרים'), 'כל הספרים');
      await scrollTop();
      await _shot(tester, 'all$suffix');
      if (shas != null) {
        await _tap(tester, inSide(shas), shas);
        await scrollTop();
        await _shot(tester, 'shas$suffix');
        if (_phase == 'after') {
          // collapse every seder: only the aggregate rows stay
          final names = data.allBookData[shas]!.subcategories?.map((c) => c.name).toList() ?? [];
          _note('sedarim=$names');
          for (final n in names) {
            await _tap(tester, inGrid(n), 'collapse $n');
          }
          await scrollTop();
          await _shot(tester, 'shas_collapsed$suffix');
          for (final n in names) {
            await _tap(tester, inGrid(n), 'expand $n');
          }
        }
      }
      if (tanach != null && !dark) {
        await _tap(tester, inSide(tanach), tanach);
        await scrollTop();
        await _shot(tester, 'tanach$suffix');
      }
    }
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
  });
}
