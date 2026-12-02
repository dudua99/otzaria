// Local-only helper for the #6550 screenshots (never committed).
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
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/utils/text/text_manipulation.dart' as utils;
import 'package:otzaria/widgets/commentary/links_list_view.dart';
import 'package:otzaria/widgets/navigation/search_result_navigator.dart';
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

List<String> _texts(Finder f) => [
  for (final e in f.evaluate())
    if (e.widget is Text) (e.widget as Text).data ?? '',
];

void _state(WidgetTester tester, String name) {
  final nav = find.byType(SearchResultNavigator);
  final navTexts = nav.evaluate().isEmpty
      ? '<none>'
      : _texts(find.descendant(of: nav, matching: find.byType(Text))).join('|');
  final tiles = find.byType(ExpansionTile).evaluate().length;
  final open = find
      .byWidgetPredicate((w) => w is ExpansionTile && w.initiallyExpanded)
      .evaluate()
      .length;
  final busy =
      find.textContaining('אינדוקס').evaluate().length +
      find.byType(LinearProgressIndicator).evaluate().length;
  _note(
    'state $name navigator=$navTexts tiles=$tiles expanded=$open '
    'emptyMsg=${find.text('לא נמצאו קישורים התואמים לחיפוש').evaluate().length} busy=$busy',
  );
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  _state(tester, name);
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

Future<void> _type(WidgetTester tester, Finder field, String q) async {
  await tester.enterText(field, q);
  await _pumpFor(tester, const Duration(seconds: 3));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('links tab search counter (#6550)', timeout: Timeout.none, (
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
    final libPath = await AppPaths.getLibraryPath();
    final home = Platform.environment['HOME'];
    _note('paths lib=$libPath');
    if (libPath != '$home/.local/share/otzaria/books') {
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
    _note('rail: ${_texts(find.byType(Text)).where((t) => const ['ספרייה', 'חיפוש', 'עיון', 'הגדרות', 'כלים', 'Library', 'Settings'].contains(t)).toSet()}');

    final books = library.getAllBooks();
    final berachot = books.whereType<TextBook>().firstWhere(
      (b) => b.title == 'ברכות',
    );
    await windowManager.setSize(const Size(1536, 864));
    await windowManager.setPosition(Offset.zero);
    final bookTab = TextBookTab(
          book: berachot,
          index: 30,
          commentators: const ['רש"י על ברכות'],
          splitedView: true,
          showPageShapeView: false,
        );
    tabs.add(AddTab(bookTab));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 20));
    var linksTab = find.text('קישורים');
    if (linksTab.evaluate().isEmpty) {
      _note('pane closed: toggling commentary pane');
      bookTab.toggleCommentatorsPaneNotifier.value++;
      await _pumpFor(tester, const Duration(seconds: 5));
      linksTab = find.text('קישורים');
      if (linksTab.evaluate().isEmpty) linksTab = find.byTooltip('קישורים');
    }
    _note('links tab found: ${linksTab.evaluate().length}');
    await tester.tap(linksTab.first);
    await _pumpFor(tester, const Duration(seconds: 10));
    final view = tester.widget<LinksListView>(find.byType(LinksListView));
    final titles = [
      for (final l in view.links) utils.getTitleFromPath(l.path2),
    ];
    _note('links=${titles.length} titles=$titles');
    final counts = <String, int>{};
    for (final t in titles) {
      counts[t] = (counts[t] ?? 0) + 1;
    }
    // A word that appears in several titles (title-only hits, nothing opened).
    final words = <String, int>{};
    for (final t in titles) {
      for (final w in t.split(' ').where((w) => w.length >= 3)) {
        words[w] = (words[w] ?? 0) + 1;
      }
    }
    final many = (words.entries.toList()
          ..sort((a, b) => b.value.compareTo(a.value)))
        .firstWhere((e) => e.value < titles.length, orElse: () => words.entries.first)
        .key;
    final single = counts.entries
        .firstWhere((e) => e.value == 1, orElse: () => counts.entries.first)
        .key;
    _note('query many="$many" (${words[many]}) single="$single" (${counts[single]})');

    final field = find.descendant(
      of: find.byType(LinksListView),
      matching: find.byType(EditableText),
    );
    await _type(tester, field, many);
    await _shot(tester, 'many');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await _pumpFor(tester, const Duration(seconds: 3));
    await _shot(tester, 'many_enter');
    await _type(tester, field, single);
    await _shot(tester, 'single');
    await _type(tester, field, 'קקקקק');
    await _shot(tester, 'none');
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
