// Local-only helper for the #7101 screenshots (never committed).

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
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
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

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  final busy = [
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').contains('אינדוקס'))
        (e.widget as Text).data!,
  ];
  _note('indexing texts: $busy, progress=${find.byType(LinearProgressIndicator).evaluate().length + find.byType(CircularProgressIndicator).evaluate().length}');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(),
      timeout: const Duration(seconds: 90));
}

List<String> _textsMatching(bool Function(String) test) => [
      for (final e in find.byType(Text).evaluate())
        if (test((e.widget as Text).data ?? '')) (e.widget as Text).data!,
      for (final e in find.byType(RichText).evaluate())
        if (test((e.widget as RichText).text.toPlainText()))
          (e.widget as RichText).text.toPlainText(),
    ];


void _logRegions(String tag) {
  final left = <String>[];
  final right = <String>[];
  for (final e in find.byType(RichText).evaluate()) {
    final ro = e.renderObject;
    if (ro is! RenderBox || !ro.attached || !ro.hasSize) continue;
    final r = ro.localToGlobal(Offset.zero) & ro.size;
    if (r.top < 250 || r.top > 850) continue;
    final t = (e.widget as RichText).text.toPlainText().replaceAll('\n', ' ');
    if (t.trim().length < 20) continue;
    final entry = '[${r.left.round()}..${r.right.round()}] ${t.substring(0, t.length < 40 ? t.length : 40)}';
    (r.center.dx < 610 ? left : right).add(entry);
  }
  _note('$tag LEFT(${left.length}): ${left.take(4).join(' | ')}');
  _note('$tag RIGHT(${right.length}): ${right.take(4).join(' | ')}');
  final types = <String>{};
  for (final e in find.byWidgetPredicate((w) {
    final n = w.runtimeType.toString();
    return n.contains('Split') || n.contains('Combined') || n.contains('Commentary') || n.contains('Toc') || n.contains('SidePane');
  }).evaluate()) {
    types.add(e.widget.runtimeType.toString());
  }
  _note('$tag widget types: $types');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('default text width (#7101)', timeout: Timeout.none, (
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
    _note('stored text width at start = ${Settings.getValue<double>(SettingsRepository.keyTextColumnWidth)}');
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<bool>(SettingsRepository.keyFollowSystemTheme, false);
    final libPath = await AppPaths.getLibraryPath();
    _note('paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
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
    _note('nav labels: ${[for (final l in ['ספרייה', 'Library', 'חיפוש', 'הגדרות', 'Settings']) if (find.text(l).evaluate().isNotEmpty) l]}');
    await windowManager.setSize(const Size(1920, 1080));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    final books = library.getAllBooks().whereType<TextBook>();
    final book = books.firstWhere((b) => b.title == 'משנה ברורה',
        orElse: () => books.firstWhere((b) => b.title.startsWith('משנה ברורה')));
    _note('book: ${book.title}');
    final tab = TextBookTab(book: book, index: 30);
    tabs.add(AddTab(tab));
    await _pumpFor(tester, const Duration(seconds: 3));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 10));
    _note('stored text width now = ${Settings.getValue<double>(SettingsRepository.keyTextColumnWidth)}');
    // the widest visible paragraph (RichText) in the reading area
    var widest = 0.0;
    for (final e in find.byType(RichText).evaluate()) {
      final box = e.renderObject;
      if (box is RenderBox && box.hasSize && box.attached) {
        final t = (e.widget as RichText).text.toPlainText();
        if (t.length > 150 && box.size.width > widest) widest = box.size.width;
      }
    }
    _note('widest long paragraph width = ${widest.round()} px');
    final st = tab.bloc.state;
    if (st is TextBookLoaded) {
      _note('state: showSplitView=${st.showSplitView} showLeftPane=${st.showLeftPane} commentators=${st.activeCommentators.length}');
    }
    _logRegions('book');
    await _shot(tester, 'book');
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    final plain = books.firstWhere((b) => b.title == 'מסילת ישרים');
    final tab2 = TextBookTab(book: plain, index: 20);
    tabs.add(AddTab(tab2));
    await _pumpFor(tester, const Duration(seconds: 3));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 8));
    final st2 = tab2.bloc.state;
    if (st2 is TextBookLoaded) {
      _note('plain book ${plain.title}: showSplitView=${st2.showSplitView} showLeftPane=${st2.showLeftPane} commentators=${st2.activeCommentators.length}');
    }
    _logRegions('plain');
    await _shot(tester, 'book_plain');

    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.settings));
    await _pumpFor(tester, const Duration(seconds: 4));
    for (final label in ['טקסט', 'כתב']) {
      final f = find.text(label);
      if (f.evaluate().isNotEmpty) {
        _note('settings tab "$label" found (${f.evaluate().length})');
        await tester.tap(f.first);
        await _pumpFor(tester, const Duration(seconds: 3));
        break;
      }
    }
    final title = find.text('רוחב הטקסט');
    _note('"רוחב הטקסט" found=${title.evaluate().length}');
    if (title.evaluate().isNotEmpty) {
      await tester.ensureVisible(title.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    _note('width labels: ${_textsMatching((s) => s.contains('ס"מ') || s.contains('ס״מ') || s == 'מלא' || s.contains('רוחב מלא')).toSet()}');
    await _shot(tester, 'settings');
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.library));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
