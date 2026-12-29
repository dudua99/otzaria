// Local-only harness for the re8307s screenshots (from #8234's) (never committed).
// Real Otzaria Linux app, PDF book: back button with/without the previous
// locations arrow, the arrow menu, and a split pane ~320 wide with forward.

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
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/pdf_book/models/pdf_reading_location.dart';
import 'package:otzaria/pdf_book/view/pdf_book_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/combined_tab.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');
const _narrow = bool.fromEnvironment('NARROW');
const _shotW = int.fromEnvironment('SHOT_W');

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
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<bool> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
  bool throwOnTimeout = true,
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) {
      if (throwOnTimeout) throw StateError('timeout');
      return false;
    }
    await tester.pump(const Duration(milliseconds: 100));
  }
  return true;
}

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

void _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final busy = [
    for (final e in find.byType(RichText).evaluate())
      if ((e.widget as RichText).text.toPlainText().contains('אינדוקס'))
        (e.widget as RichText).text.toPlainText().trim(),
  ];
  final prog =
      find.byType(CircularProgressIndicator).evaluate().length +
      find.byType(LinearProgressIndicator).evaluate().length;
  _note(
    '$label navRail he=$he en=$en '
    'hebrewUi=${he.values.where((c) => c > 0).length >= 5 && !en.values.any((c) => c > 0)} '
    'indexingTexts=$busy progressIndicators=$prog '
    'snackbars=${find.byType(SnackBar).evaluate().length} '
    'dialogs=${find.byType(Dialog).evaluate().length}',
  );
}

Future<void> _shot(WidgetTester tester, String name) async {
  _uiCheck('pre-shot $name');
  final size = await windowManager.getSize();
  final view = tester.view;
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'view=${(view.physicalSize.width / view.devicePixelRatio).round()}x'
    '${(view.physicalSize.height / view.devicePixelRatio).round()} '
    'dpr=${view.devicePixelRatio}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}



Offset? _winOrigin;
Future<void> _x(List<String> args) async {
  final r = await Process.run('xdotool', args);
  if (r.exitCode != 0) _note('xdotool $args -> ${r.exitCode} ${r.stderr}');
}

Future<Offset> _origin() async {
  if (_winOrigin != null) return _winOrigin!;
  final r = await Process.run('bash', [
    '-c',
    'for w in \$(xdotool search --onlyvisible --classname otzaria); do '
        'xwininfo -id \$w | grep -E "Absolute|Width|Height" | tr "\\n" " "; echo; done',
  ]);
  final out = r.stdout as String;
  _note('xwininfo: ${out.replaceAll(RegExp(r'\s+'), ' ')}');
  // The largest window is the app's client area.
  var best = 0;
  var x = 0, y = 0;
  for (final line in out.split('\n')) {
    final ax = RegExp(r'Absolute upper-left X:\s+(-?\d+)').firstMatch(line);
    final ay = RegExp(r'Absolute upper-left Y:\s+(-?\d+)').firstMatch(line);
    final w = RegExp(r'Width:\s+(\d+)').firstMatch(line);
    final h = RegExp(r'Height:\s+(\d+)').firstMatch(line);
    if (ax == null || ay == null || w == null || h == null) continue;
    final area = int.parse(w.group(1)!) * int.parse(h.group(1)!);
    if (area > best) {
      best = area;
      x = int.parse(ax.group(1)!);
      y = int.parse(ay.group(1)!);
    }
  }
  _note('window origin x=$x y=$y');
  return _winOrigin = Offset(x.toDouble(), y.toDouble());
}

Future<void> _xMove(WidgetTester tester, Offset p) async {
  final o = await _origin();
  await _x(['mousemove', '${(o.dx + p.dx).round()}', '${(o.dy + p.dy).round()}']);
  await _pumpFor(tester, const Duration(milliseconds: 250));
}

Future<void> _xClick(WidgetTester tester, Offset p, {int button = 1}) async {
  await _xMove(tester, p);
  await _x(['click', '$button']);
  await _pumpFor(tester, const Duration(milliseconds: 400));
}

Future<File> _makePdf() async {
  final file = File('/root/otzaria_shots_pdf/ספר לדוגמה.pdf');
  await file.parent.create(recursive: true);
  final pdf = pw.Document();
  for (var i = 1; i <= 12; i++) {
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (_) => pw.Center(
          child: pw.Text('Page $i', style: pw.TextStyle(fontSize: 64)),
        ),
      ),
    );
  }
  await file.writeAsBytes(await pdf.save());
  return file;
}

Finder get _back => find.byKey(const ValueKey('pdf-back-location'));
Finder get _chevron => find.descendant(
  of: _back,
  matching: find.byIcon(FluentIcons.chevron_down_16_regular),
);
Finder get _forward =>
    find.byKey(const ValueKey('pdf-forward-location')).hitTestable();

void _barState(WidgetTester tester, String label) {
  final screen = find.byType(PdfBookScreen);
  _note(
    '[$label] pdfScreens=${screen.evaluate().length} '
    'paneWidth=${screen.evaluate().isEmpty ? '-' : tester.getSize(screen.first).width.toStringAsFixed(1)} '
    'back=${_back.evaluate().length} '
    'backRect=${_back.evaluate().isEmpty ? '-' : tester.getRect(_back.first)} '
    'chevron=${_chevron.evaluate().length} '
    'forwardVisible=${_forward.evaluate().length}',
  );
}

Future<void> _waitPdf(WidgetTester tester, PdfBookTab tab) async {
  await _waitUntil(
    tester,
    () => tab.pdfViewerController.isReady && _back.evaluate().isNotEmpty,
  );
  await _pumpFor(tester, const Duration(seconds: 4));
}

PdfReadingLocation _at(PdfBookTab tab, int page) {
  final start = PdfReadingLocation.capture(tab.pdfViewerController)!;
  return PdfReadingLocation(
    pageNumber: page,
    pageOffset: start.pageOffset,
    zoom: start.zoom,
  );
}

Future<void> _history(WidgetTester tester, PdfBookTab tab) async {
  for (final page in [3, 5, 7]) {
    tab.navigationHistory.remember(_at(tab, page));
  }
  await tab.pdfViewerController.goToPage(pageNumber: 9);
  await _pumpFor(tester, const Duration(seconds: 3));
  _note(
    'history previous=${tab.navigationHistory.toJson(() => null)} '
    'page=${tab.pdfViewerController.pageNumber} '
    'forward=${tab.navigationHistory.next?.pageNumber}',
  );
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  binding.shouldPropagateDevicePointerEvents = true;

  testWidgets('pdf back history menu (#8234)', timeout: Timeout.none, (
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
    await Settings.setValue<String>(
      SettingsRepository.keySettingsLanguage,
      'he',
    );
    final libPath = await AppPaths.getLibraryPath();
    final expected =
        '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('lib=$libPath');
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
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
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} '
      'platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${settings.state.settingsLanguageCode} '
      'textScale=${MediaQuery.textScalerOf(ctx).scale(10) / 10}',
    );
    Future<void> clearTabs() async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      tabs.add(RemoveTabs(List.of(tabs.state.tabs)));
      await _pumpFor(tester, const Duration(seconds: 2));
    }

    await clearTabs();
    _note('tabs at start: ${tabs.state.tabs.length}');
    await windowManager.setSize(_narrow ? const Size(1100, 1000) : const Size(1600, 1000));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('phase=$_phase');

    final file = await _makePdf();
    final book = PdfBook(title: 'ספר לדוגמה', path: file.path);

    // 1. Single PDF tab, history 3 -> 5 -> 7, now on page 9.
    if (!_narrow) {
    final tab = PdfBookTab(book: book, pageNumber: 1);
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _waitPdf(tester, tab);
    _uiCheck('[$_phase] pdf open');
    await _history(tester, tab);
    await _xMove(tester, const Offset(900, 700));
    _barState(tester, '$_phase/bar');
    await _shot(tester, 'bar');

    // 2. The arrow menu (exists only after the fix).
    if (_chevron.evaluate().isNotEmpty) {
      await _xClick(tester, tester.getCenter(_chevron.first));
      await _pumpFor(tester, const Duration(seconds: 2));
      final labels = ['עמוד 7', 'עמוד 5', 'עמוד 3'];
      _note(
        '[$_phase/menu] title="מיקומים קודמים בספר" '
        'entries=${{for (final l in labels) l: find.text(l).evaluate().length}} '
        'tops=${[for (final l in labels) if (find.text(l).evaluate().isNotEmpty) tester.getTopLeft(find.text(l).last).dy]}',
      );
      final entry = find.text('עמוד 5');
      if (entry.evaluate().isNotEmpty) {
        await _xMove(tester, tester.getCenter(entry.last));
      }
      await _shot(tester, 'menu');
      if (entry.evaluate().isNotEmpty) {
        await _xClick(tester, tester.getCenter(entry.last));
        await _pumpFor(tester, const Duration(seconds: 3));
        _note(
          '[$_phase/menu] after picking עמוד 5: page=${tab.pdfViewerController.pageNumber} '
          'previous=${tab.navigationHistory.toJson(() => null)} '
          'forward next=${tab.navigationHistory.next?.pageNumber}',
        );
      }
    } else {
      _note('[$_phase/menu] no arrow on the back button');
    }

    }
    // 3. Split tab: בראשית + the PDF, PDF pane ~320 wide, with forward.
    await clearTabs();
    final library = await DataRepository.instance.library;
    final text = library
        .getAllBooks()
        .whereType<TextBook>()
        .where((b) => b.title == 'בראשית' && !b.isUserBook)
        .first;
    final textTab = TextBookTab(book: text, index: 0);
    final splitTab = PdfBookTab(book: book, pageNumber: 1);
    tabs.add(AddTab(CombinedTab(rightTab: textTab, leftTab: splitTab)));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    final shown = await _waitUntil(
      tester,
      () => find.byType(PdfBookScreen).evaluate().isNotEmpty,
      timeout: const Duration(seconds: 60),
      throwOnTimeout: false,
    );
    final current = tabs.state.currentTab;
    _note('[$_phase/split] shown=$shown currentTab=${current.runtimeType} '
        'pdfScreens=${find.byType(PdfBookScreen).evaluate().length}');
    if (!shown) _abort('split pdf not shown', 8);
    final split = tester.widget<PdfBookScreen>(find.byType(PdfBookScreen).first).tab;
    _note('[$_phase/split] same tab object=${identical(split, splitTab)}');
    await _waitPdf(tester, split);
    await _history(tester, split);
    await _xClick(tester, tester.getCenter(find.descendant(of: _back, matching: find.byIcon(FluentIcons.bookmark_24_regular)).first));
    await _pumpFor(tester, const Duration(seconds: 3));
    _note(
      '[$_phase/split] after back click: page=${split.pdfViewerController.pageNumber} '
      'forward=${split.navigationHistory.next?.pageNumber}',
    );
    Future<double> setPane(double width) async {
      // Real drag of the split divider (RTL: the PDF is the left pane, the
      // divider is right of it).
      for (var attempt = 0; attempt < 3; attempt++) {
        final rect = tester.getRect(find.byType(PdfBookScreen).first);
        if ((rect.width - width).abs() < 1.5) break;
        final o = await _origin();
        final y = (o.dy + rect.center.dy).round();
        var x = o.dx + rect.right + 6;
        final target = x + (width - rect.width);
        await _x(['mousemove', '${x.round()}', '$y']);
        await _pumpFor(tester, const Duration(milliseconds: 300));
        await _x(['mousedown', '1']);
        await _pumpFor(tester, const Duration(milliseconds: 150));
        final steps = 12;
        for (var i = 1; i <= steps; i++) {
          final xi = x + (target - x) * i / steps;
          await _x(['mousemove', '${xi.round()}', '$y']);
          await _pumpFor(tester, const Duration(milliseconds: 60));
        }
        await _x(['mouseup', '1']);
        await _pumpFor(tester, const Duration(milliseconds: 1200));
      }
      return tester.getSize(find.byType(PdfBookScreen).first).width;
    }

    // Real thresholds in this app (text scale 1.0): sweep the PDF pane.
    final sweep = <String>[];
    for (final w in _narrow ? const [240.0, 256.0, 272.0, 288.0] : const [304.0, 336.0]) {
      final got = await setPane(w);
      sweep.add('${got.toStringAsFixed(0)}:${_forward.evaluate().length}');
    }
    _note('[$_phase/sweep] paneWidth:forwardVisible $sweep');
    final got = await setPane(_narrow ? _shotW.toDouble() : 320);
    if (_narrow && _shotW == 0) _abort('sweep only', 0);
    await _xMove(tester, const Offset(1400, 700));
    _uiCheck('[$_phase] split');
    _barState(tester, '$_phase/split320');
    await _shot(tester, _narrow ? 'narrow$_shotW' : 'split320');

    // The ⋮ menu of the PDF pane: forward is there when it folded.
    final more = find.descendant(
      of: find.byType(PdfBookScreen).first,
      matching: find.byIcon(FluentIcons.more_vertical_24_regular),
    ).hitTestable();
    _note('[$_phase/split320] more buttons=${more.evaluate().length} pane=$got');
    if (more.evaluate().isNotEmpty) {
      await _xClick(tester, tester.getCenter(more.first));
      await _pumpFor(tester, const Duration(seconds: 2));
      final fwd = find.textContaining('מעבר קדימה');
      _note('[$_phase/split320] menu forward entries=${[for (final e in fwd.evaluate()) (e.widget as Text).data]}');
      await _shot(tester, _narrow ? 'narrow${_shotW}_more' : 'split320_more');
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(seconds: 1));
    }

    _note('done');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
    exit(0);
  });
}
