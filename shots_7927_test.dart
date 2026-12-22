// Local-only helper for the #7927 screenshots (never committed).
// Real Otzaria Linux app: open the Aramaic dictionary tool with an empty query;
// shot_watch.sh captures. Run:
// flutter test integration_test/shots_7872_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/widgets/misc/commentators_filter_button.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/widgets/lists/commentators_selection_panel.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Never _abort(String why, int code) {
  _note('ABORT: $why');
  File('$_dir/finished.txt').writeAsStringSync('fail');
  exit(code);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<bool> _waitUntil(WidgetTester tester, bool Function() ok,
    {Duration timeout = const Duration(minutes: 3)}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 20));
  }
  return true;
}

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס'))
      (e.widget as RichText).text.toPlainText().trim(),
];

bool _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final heOk = he.values.where((c) => c > 0).length >= 5;
  final enAny = en.values.any((c) => c > 0);
  final busy = _busyTexts();
  final prog = find.byType(CircularProgressIndicator).evaluate().length +
      find.byType(LinearProgressIndicator).evaluate().length;
  final snacks = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(Dialog).evaluate().length;
  _note('$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
      'indexingTexts=$busy progressIndicators=$prog snackbars=$snacks dialogs=$dialogs');
  return heOk && !enAny && busy.isEmpty && prog == 0 && snacks == 0 && dialogs == 0;
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  var ok = _uiCheck('pre-shot $name');
  final until = DateTime.now().add(const Duration(minutes: 3));
  while (!ok && DateTime.now().isBefore(until)) {
    await _pumpFor(tester, const Duration(seconds: 5));
    ok = _uiCheck('pre-shot $name (waiting)');
  }
  if (!ok) _abort('UI not clean before shot $name', 5);
  final size = await windowManager.getSize();
  final view = tester.view;
  _note('ready $name window=${size.width.round()}x${size.height.round()} '
      'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}


void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('parallel edition icon (#7927) $_phase', timeout: Timeout.none, (tester) async {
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
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase lib=$libPath');
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    for (var i = 0; i < 10; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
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
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    _uiCheck('$_phase/startup');
    final library = await DataRepository.instance.library;
    final book = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.id == 5795,
    );
    _note('book id=${book.id} title=${book.title} cat=${book.categoryId}');
    final tab = TextBookTab(book: book, index: 0, commentaryPaneOpen: true);
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    for (var i = 0; i < 60; i++) {
      await _pumpFor(tester, const Duration(milliseconds: 500));
      if (tab.bloc.state is TextBookLoaded) break;
    }
    tab.bloc.add(const ToggleSplitView(true, remember: false));
    await _pumpFor(tester, const Duration(seconds: 4));
    final st = tab.bloc.state as TextBookLoaded;
    _note('loaded split=${st.showSplitView} available=${st.availableCommentators.length} '
        'rare=${st.rareCommentators.length} selected=${st.activeCommentators.length}');
    Set<String> types() => {
      for (final e in find.byWidgetPredicate((w) {
        final n = w.runtimeType.toString();
        return n.contains('Commentar') || n.contains('PanelTab') || n.contains('Split');
      }).evaluate())
        e.widget.runtimeType.toString(),
    };
    _note('split widgets: ${types()}');
    var filter = find.byType(CommentatorsFilterButton);
    _note('filter buttons=${filter.evaluate().length}');
    if (filter.evaluate().isEmpty) {
      // the reader may show its panel only outside split mode: try the tab "סינון מפרשים"
      tab.bloc.add(const ToggleSplitView(false, remember: false));
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('non-split widgets: ${types()} tabs "סינון מפרשים"=${find.text('סינון מפרשים').evaluate().length} "מפרשים"=${find.text('מפרשים').evaluate().length}');
      final sinun = find.text('סינון מפרשים');
      if (sinun.evaluate().isNotEmpty) {
        await tester.tap(sinun.first);
        await _pumpFor(tester, const Duration(seconds: 3));
      }
      for (final tip in ['מפרשים בצד', 'מפרשים מתחת']) {
        if (find.byType(CommentatorsSelectionPanel).evaluate().isNotEmpty) break;
        final t = find.byTooltip(tip);
        _note('tooltip "$tip" found=${t.evaluate().length}');
        if (t.evaluate().isNotEmpty) {
          await tester.tap(t.first);
          await _pumpFor(tester, const Duration(seconds: 3));
          _note('after tap "$tip": ${types()}');
          filter = find.byType(CommentatorsFilterButton);
          if (filter.evaluate().isNotEmpty) {
            await tester.tap(filter.first);
            await _pumpFor(tester, const Duration(seconds: 3));
          }
        }
      }
    } else {
      await tester.tap(filter.first);
      await _pumpFor(tester, const Duration(seconds: 3));
    }
    final panel = find.byType(CommentatorsSelectionPanel);
    String texts(String s) => find.textContaining(s).evaluate().length.toString();
    _note('panel=${panel.evaluate().length} '
        '"אין מפרשים לשורה זו"=${texts('אין מפרשים לשורה זו')} '
        '"לא נמצאו מפרשים תואמים"=${texts('לא נמצאו מפרשים תואמים')} '
        '"מפרשים עם קישורים מעטים"=${texts('מפרשים עם קישורים מעטים')} '
        'panelTexts=${[for (final e in find.descendant(of: panel, matching: find.byType(Text)).evaluate()) (e.widget as Text).data ?? '']} '
        'checkboxes=${find.descendant(of: panel, matching: find.byType(Checkbox)).evaluate().length}');
    await _shot(tester, '${_phase}_panel');
    _note('DONE $_phase');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
  });
}
