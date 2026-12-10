// Local-only helper for the #6996 item 3 screenshots (never committed).
// Sets up split view in the real app; an external PrintWindow script captures each state.
// Run: flutter test integration_test/shots_6511_test.dart -d windows --dart-define=SHOTS_DIR=<dir>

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
import 'package:otzaria/widgets/navigation/app_top_bar.dart';
import 'package:otzaria/widgets/navigation/panel_tab_header.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/widgets/navigation/nav_panel_search.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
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
  _note('resize to ${w}x$h');
  await windowManager
      .setSize(Size(w, h))
      .timeout(const Duration(seconds: 10), onTimeout: () => _note('setSize timeout'));
  await windowManager
      .setPosition(Offset.zero)
      .timeout(const Duration(seconds: 10), onTimeout: () => _note('setPosition timeout'));
  await _pumpFor(tester, const Duration(seconds: 2));
}


void _rects(String label) {
  try {
    _rects0(label);
  } catch (e) {
    _note('$label rects error $e');
  }
}

void _rects0(String label) {
  String r(Finder f) => f.evaluate().isEmpty
      ? 'none'
      : f.evaluate().map((e) {
          final box = e.renderObject;
          if (box is! RenderBox || !box.hasSize || !box.attached) {
            return '(no-box)';
          }
          final o = box.localToGlobal(Offset.zero);
          if (!o.dx.isFinite || !o.dy.isFinite) return '(offscreen)';
          return '(${o.dx.round()},${o.dy.round()} ${box.size.width.round()}x${box.size.height.round()})';
        }).join(' ');
  _note('$label AppTopBar=${r(find.byType(AppTopBar))} PanelTabHeader=${r(find.byType(PanelTabHeader))} '
      'Text=${r(find.byType(CombinedView))} Nav=${r(find.byType(NavPanelSearchScope))} '
      'ModalBarrier=${find.byType(ModalBarrier).evaluate().length}');
  _note('$label counts ' + [
    for (final t in ['SplitedViewScreen', 'TextBookScaffold', 'AdaptiveSidePane', 'NavSidePanel', 'CombinedView', 'TabbedCommentaryPanel', 'PluginTextReader', 'AppTopBarLayout', 'TextBookScreen', 'PageShapeScreen'])
      '$t=${find.byWidgetPredicate((w) => w.runtimeType.toString() == t).evaluate().length}',
  ].join(' '));
  final idx = find.byWidgetPredicate(
    (w) => w is Text && (w.data ?? '').contains('אינדוקס'),
  );
  _note('$label indexing texts=${idx.evaluate().length} '
      'progress=${find.byType(LinearProgressIndicator).evaluate().length}');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('commentary pane header in top-bar row (#6996)', timeout: Timeout.none, (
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
    _note('lib=$libPath');
    if (!libPath.endsWith('.local/share/otzaria/books')) {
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
    final labels = [
      for (final t in ['ספרייה', 'איתור', 'עיון', 'Library'])
        '$t=${find.text(t).evaluate().length}',
    ];
    _note('nav labels $labels');

    final books = library.getAllBooks();
    final berachot = books.whereType<TextBook>().firstWhere(
      (b) => b.title == 'ברכות',
    );
    await _resize(tester, 1536, 864);
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    final tab = TextBookTab(
      book: berachot,
      index: 30,
      commentators: const ['רש"י על ברכות', 'תוספות על ברכות'],
      splitedView: true,
      commentaryPaneOpen: true,
    );
    tabs.add(AddTab(tab));
    await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded);
    await _pumpFor(tester, const Duration(seconds: 4));
    // הרצה קודמת שמרה צורת דף לספר; מתחילים תמיד מהתצוגה הרגילה.
    tab.bloc.add(const TogglePageShapeView(false));
    tab.bloc.add(const ToggleLeftPane(false));
    await _pumpFor(tester, const Duration(seconds: 8));
    final st = tab.bloc.state as TextBookLoaded;
    _note('loaded ${st.book.title} split=${st.showSplitView} pageShape=${st.showPageShapeView} nav=${st.showLeftPane} '
        'paneOpen=${tab.commentaryPaneOpen} active=${st.activeCommentators}');
    _rects('pane_open');
    await _shot(tester, 'pane_open');

    tab.toggleCommentatorsPaneNotifier.value++;
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('paneOpen=${tab.commentaryPaneOpen}');
    _rects('pane_closed');
    await _shot(tester, 'pane_closed');

    await _resize(tester, 1000, 800);
    tab.toggleCommentatorsPaneNotifier.value++;
    tab.bloc.add(const ToggleLeftPane(true));
    await _pumpFor(tester, const Duration(seconds: 4));
    final st2 = tab.bloc.state as TextBookLoaded;
    _note('paneOpen=${tab.commentaryPaneOpen} showLeftPane=${st2.showLeftPane}');
    _rects('nav_and_pane_1000');
    await _shot(tester, 'nav_and_pane_1000');

    tab.bloc.add(const ToggleLeftPane(false));
    await _resize(tester, 400, 800);
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('paneOpen=${tab.commentaryPaneOpen}');
    _rects('narrow_400');
    await _shot(tester, 'narrow_400');

    await _resize(tester, 1536, 864);
    tab.bloc.add(const TogglePageShapeView(true));
    await _pumpFor(tester, const Duration(seconds: 8));
    final st3 = tab.bloc.state as TextBookLoaded;
    _note('pageShape=${st3.showPageShapeView}');
    _rects('page_shape');
    await _shot(tester, 'page_shape');
    tab.bloc.add(const TogglePageShapeView(false));
    await _pumpFor(tester, const Duration(seconds: 3));

    tabs.add(CloseAllTabs());
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
