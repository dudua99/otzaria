// Local-only helper for the #7925 screenshots (never committed).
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
import 'package:otzaria/library/services/parallel_editions_service.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/widgets/controls/bar_button.dart';
import 'package:otzaria_icons/otzaria_icons.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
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


String _iconName(IconData? i) => i == null
    ? 'null'
    : i == FluentIcons.document_pdf_24_regular
    ? 'document_pdf'
    : i == OtzariaIcons.book_24_regular
    ? 'book_24'
    : 'U+${i.codePoint.toRadixString(16)}';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('parallel edition icon (#7925) $_phase', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    // HARNESS ONLY: the external (hebrewbooks) mapping + a locally available
    // edition, through the service's @visibleForTesting hooks (no app code).
    ParallelEditionsService.builtInExternalIdsFor = (ids) async => [990001];
    ParallelEditionsService.externalBooksLoader = (provider, ids) async => [
      PdfBook(
        title: 'תשובות הרמב"ם — מהדורה חיצונית',
        path: '/root/shots/sample.pdf',
        externalLibraryId: 'hb:990001',
      ),
    ];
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
      (b) => b.title == 'תשובות הרמב"ם',
    );
    _note('book id=${book.id} cat=${book.categoryId}');
    final tab = TextBookTab(book: book, index: 0);
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    for (var i = 0; i < 60; i++) {
      await _pumpFor(tester, const Duration(milliseconds: 500));
      if (tab.bloc.state is TextBookLoaded) break;
    }
    // the editions are looked up after the book opens
    final btn = find.byWidgetPredicate(
      (w) => w is BarButton && w.tooltip == 'פתח מהדורה מקבילה',
    );
    await _waitUntil(tester, () => btn.evaluate().isNotEmpty,
        timeout: const Duration(seconds: 60));
    await _pumpFor(tester, const Duration(seconds: 2));
    final b = btn.evaluate().first.widget as BarButton;
    final pdfButtons = find.byWidgetPredicate(
      (w) => w is BarButton && w.icon == FluentIcons.document_pdf_24_regular,
    ).evaluate().length;
    _note('toolbar parallel-edition button tooltip="${b.tooltip}" icon=${_iconName(b.icon)} '
        'otherPdfIconButtons=$pdfButtons loaded=${tab.bloc.state is TextBookLoaded}');
    await _shot(tester, '${_phase}_toolbar');
    _note('DONE $_phase');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
  });
}
