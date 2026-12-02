// Local-only helper for the #6511 screenshots (never committed).
// Sets up split view in the real app; an external PrintWindow script captures each state.
// Run: flutter test integration_test/shots_6511_test.dart -d windows --dart-define=SHOTS_DIR=<dir>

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
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tabs/models/tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/text_book/view/page_shape/utils/page_shape_settings_manager.dart';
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

  testWidgets('page shape category Tosafot (#6511)', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}\n${d.stack}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false; // no DEBUG ribbon in the shots
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    // The welcome tour would cover the screen: mark it skipped before it starts.
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    // Guard: the run must stay on the portable copy, never the shared library.
    final libPath = await AppPaths.getLibraryPath();
    final idxPath = await AppPaths.getIndexPath();
    _note(
      'paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath index=$idxPath',
    );
    if (!libPath.contains('otzaria_data') || !idxPath.contains('otzaria_data')) {
      _note('ABORT: not isolated');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final library = await DataRepository.instance.library;
    await _pumpFor(tester, const Duration(seconds: 10));
    // Dismiss the welcome tour if it already started.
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
    _note('closing tabs');
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('tabs closed');

    final books = library.getAllBooks();
    TextBook text(String title) =>
        books.whereType<TextBook>().firstWhere((b) => b.title == title);

    _note('books ${books.length}');
    final berachot = text('ברכות');
    await windowManager.setSize(const Size(1536, 864));
    await windowManager.setPosition(Offset.zero);
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    TextBookTab pageShapeTab() => TextBookTab(
      book: berachot,
      index: 30,
      commentators: const [],
      splitedView: false,
      showPageShapeView: true,
    );
    // First open: the app fills in the book's categories in the background.
    final first = pageShapeTab();
    tabs.add(AddTab(first));
    String? cats;
    for (var i = 0; i < 40 && cats == null; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
      final st = first.bloc.state;
      if (st is TextBookLoaded) cats = st.book.heCategories;
    }
    _note('berachot cats=$cats');
    final category = PageShapeSettingsManager.parseCategories(cats).first;
    _note('category=$category');
    await PageShapeSettingsManager.resetBookCommentatorConfig('ברכות');
    // As the settings panel saves a category choice: the reader picked
    // "תוספות על ברכות" for the second column and saved it for the category.
    await PageShapeSettingsManager.saveConfiguration('ברכות', {
      'left': 'רש"י על ברכות',
      'right': 'תוספות על ברכות',
      'bottom': null,
      'bottomRight': null,
    }, saveToCategory: category);
    _note(
      'bookSpecific=${PageShapeSettingsManager.hasBookSpecificSettings('ברכות')} '
      'stored=${PageShapeSettingsManager.loadConfiguration('ברכות', heCategories: cats)}',
    );
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    final tab = pageShapeTab();
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    for (var i = 0; i < 25; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    final shown = <String>{
      for (final e in find.byType(Text).evaluate())
        if (RegExp('תוספות|רש"י').hasMatch((e.widget as Text).data ?? '') &&
            ((e.widget as Text).data ?? '').length < 40)
          (e.widget as Text).data!,
    };
    _note('commentator texts: $shown');
    await _shot(tester, 'page_shape');
    tabs.add(CloseAllTabs());
    await PageShapeSettingsManager.saveConfiguration('ברכות', {
      'left': null,
      'right': null,
      'bottom': null,
      'bottomRight': null,
    }, saveToCategory: category);
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
