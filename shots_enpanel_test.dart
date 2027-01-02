// LOCAL ONLY (enpanelshots0102), never committed.
// Real app, English UI: the page shape settings panel ("Columns View Settings").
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
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/l10n/settings_l10n_exports.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/page_shape/page_shape_settings_panel.dart';
import 'package:otzaria/text_book/view/page_shape/utils/page_shape_settings_manager.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/workspaces/bloc/workspace_bloc.dart';
import 'package:otzaria/workspaces/bloc/workspace_event.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
final _heb = RegExp('[\u0590-\u05FF]');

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

List<String> _texts(Finder scope) {
  final out = <String>[];
  for (final e in find
      .descendant(of: scope, matching: find.byWidgetPredicate((w) => w is Text || w is RichText))
      .evaluate()) {
    final w = e.widget;
    final s = w is Text
        ? (w.data ?? w.textSpan?.toPlainText() ?? '')
        : (w as RichText).text.toPlainText();
    if (s.trim().isNotEmpty) out.add(s.replaceAll('\n', ' '));
  }
  return out;
}

void _dump(String name) {
  final panel = find.byType(PageShapeSettingsPanel);
  final t = _texts(panel).toSet().toList();
  _note('$name panel=${panel.evaluate().length} texts(${t.length}): ${t.join(' | ')}');
  _note('$name hebrew: ${t.where(_heb.hasMatch).join(' | ')}');
  final overlay = find.byType(Overlay);
  final dialogs = find.byType(Dialog).evaluate().length +
      find.byType(AlertDialog).evaluate().length;
  _note('$name dialogs=$dialogs');
  if (dialogs > 0) {
    _note('$name dialog texts: ${_texts(find.byWidgetPredicate((w) => w is Dialog || w is AlertDialog)).join(' | ')}');
  }
  overlay;
  final idx = find.textContaining('אינדוקס').evaluate().length +
      find.textContaining('Index').evaluate().length;
  final prog = find.byType(ProgressIndicator).evaluate().length;
  _note('$name indexing-texts=$idx progress=$prog');
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  _dump(name);
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('page shape panel in English', timeout: Timeout.none, (tester) async {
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
    _note('paths root=${await AppPaths.getDataRootPath()} lib=$libPath index=${await AppPaths.getIndexPath()}');
    final home = Platform.environment['HOME']!;
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: not isolated');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    ctx.read<SettingsBloc>().add(const UpdateSettingsLanguageCode('en'));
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
    final ws = ctx.read<WorkspaceBloc>();
    _note('workspace active=${ws.state.activeWorkspaceId}');
    if (ws.state.activeWorkspaceId == null) {
      ws.add(const AddWorkspace(name: 'לימוד', tabs: [], currentTabIndex: 0));
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('workspace added active=${ws.state.activeWorkspaceId}');
    }
    await windowManager.setSize(const Size(1600, 1150));
    await windowManager.setPosition(Offset.zero);
    final books = library.getAllBooks();
    final berachot = books.whereType<TextBook>().firstWhere((b) => b.title == 'ברכות');
    await PageShapeSettingsManager.resetBookCommentatorConfig('ברכות');
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    final tab = TextBookTab(
      book: berachot,
      index: 30,
      commentators: const [],
      splitedView: false,
      showPageShapeView: true,
    );
    tabs.add(AddTab(tab));
    for (var i = 0; i < 40; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
      if (tab.bloc.state is TextBookLoaded && i > 8) break;
    }
    final nav = _texts(find.byType(NavigationRail)).take(8).join(' | ');
    _note('nav rail: $nav');
    _note('language=${ctx.read<SettingsBloc>().state.settingsLanguageCode}');

    // The gear of the page shape view in the reader's top bar.
    final gears = find.byIcon(FluentIcons.settings_24_regular);
    _note('gear icons: ${gears.evaluate().length}');
    await tester.tap(gears.last);
    await _pumpFor(tester, const Duration(seconds: 3));
    final panel = find.byType(PageShapeSettingsPanel);
    _note('panel open: ${panel.evaluate().length}');
    final pctx = tester.element(panel);
    Finder t(String heb) {
      final tr = find.descendant(of: panel, matching: find.text(pctx.settingsText(heb)));
      if (tr.evaluate().isNotEmpty) return tr;
      return find.descendant(of: panel, matching: find.text(heb));
    }

    Future<void> tapText(String heb, {int index = 0}) async {
      final f = t(heb);
      _note('tap "$heb" found=${f.evaluate().length}');
      await tester.ensureVisible(f.at(index));
      await _pumpFor(tester, const Duration(milliseconds: 500));
      await tester.tap(f.at(index));
      await _pumpFor(tester, const Duration(seconds: 2));
    }

    Finder tile(String type) => find.descendant(
      of: panel,
      matching: find.byWidgetPredicate((w) => w.runtimeType.toString().contains(type)),
    );
    Future<void> tapIn(String type, String heb) async {
      final scope = tile(type);
      var f = find.descendant(of: scope, matching: find.text(pctx.settingsText(heb)));
      if (f.evaluate().isEmpty) f = find.descendant(of: scope, matching: find.text(heb));
      _note('tap in $type "$heb" tiles=${scope.evaluate().length} found=${f.evaluate().length}');
      await tester.ensureVisible(f.first);
      await _pumpFor(tester, const Duration(milliseconds: 500));
      await tester.tap(f.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }

    // (1) display scope: this book
    await tapIn('PageShapeDisplaySettingsScope', 'ספר זה');
    await tester.ensureVisible(tile('PageShapeDisplaySettingsScope').first);
    await _shot(tester, '1_this_book');

    // (2) display scope: this workspace, commentators saved per category
    await tapIn('PageShapeDisplaySettingsScope', 'שולחן עבודה זה');
    await tapIn('CommentatorSaveScope', 'קטגוריה');
    await tester.ensureVisible(t('בחר קטגוריה').first);
    await _pumpFor(tester, const Duration(seconds: 1));
    await _shot(tester, '2_workspace_category');

    // (3) the right commentator field open
    final label = t('מפרש ימני');
    final row = find.ancestor(of: label.first, matching: find.byType(Row)).first;
    final field = find.descendant(
      of: row,
      matching: find.byWidgetPredicate((w) => w.runtimeType.toString().startsWith('AppDropdownField')),
    );
    _note('right field found=${field.evaluate().length}');
    await tester.ensureVisible(field.first);
    await _pumpFor(tester, const Duration(milliseconds: 500));
    await tester.tap(field.first);
    await _pumpFor(tester, const Duration(seconds: 2));
    final all = _texts(find.byType(MaterialApp).first).toSet();
    for (final heb in ['ללא מפרש', 'הכל', 'חיפוש מפרש...', 'מפרש ימני']) {
      final tr = pctx.settingsText(heb);
      _note('menu check "$heb": hebrew=${all.contains(heb)} english("$tr")=${all.contains(tr)}');
    }
    final hints = [
      for (final e in find.byType(TextField).evaluate())
        (e.widget as TextField).decoration?.hintText,
    ];
    _note('text fields hints: $hints');
    await _shot(tester, '3_right_commentator_open');
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(seconds: 2));

    // (4) the reset dialog
    await tapText('איפוס מפרשים');
    await _shot(tester, '4_reset_dialog');
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(seconds: 2));

    tabs.add(CloseAllTabs());
    await PageShapeSettingsManager.resetBookCommentatorConfig('ברכות');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
