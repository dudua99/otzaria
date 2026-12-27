// Local-only helper for the 8296s screenshots (never committed).
// Real Otzaria Linux app: a personal books folder with two .txt books and their
// '<name>.כותרות.csv' sidecars (one without a מבנה column, one with מבנה 'פרקים');
// each book opened in the reader with the left pane on the 'כותרות' tab.

import 'dart:io';
import 'dart:ui';


import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/gestures.dart';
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
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/widgets/navigation/app_top_bar.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');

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



const _pdfs = [
  ('pdf', 'קובץ שיעורים', 'פרק ג: בישול'),
  ('pdflong', 'קובץ שיעורים בהלכות שבת ומועדים, חלק ראשון', 'פרק שלישי: הלכות בישול בשבת'),
];

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  binding.shouldPropagateDevicePointerEvents = true;

  testWidgets('reader toolbar title, PDF and text (8296s)',
      timeout: Timeout.none, (tester) async {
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
    final home = Platform.environment['HOME'];
    final expected = '$home/.local/share/otzaria/books';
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
      'settingsLanguage=${settings.state.settingsLanguageCode}',
    );
    final phase = const String.fromEnvironment('PHASE');
    _note('phase=$phase');

    final library = await DataRepository.instance.library;
    final textBook = library
        .getAllBooks()
        .whereType<TextBook>()
        .where((b) => b.title == 'משנה ברורה')
        .firstOrNull;
    if (textBook == null) _abort('text book not found', 4);
    _note('text book "${textBook.title}" author=${textBook.author}');

    void logTitle(String shot) {
      final bars = find.byType(AppTopBarTitle);
      _note('[$shot] AppTopBarTitle=${bars.evaluate().length}');
      for (final e in bars.evaluate()) {
        final f = find.byElementPredicate((x) => x == e);
        final texts = [
          for (final t in find.descendant(of: f, matching: find.byType(Text)).evaluate())
            '"${(t.widget as Text).data}"',
        ];
        final rich = [
          for (final t in find.descendant(of: f, matching: find.byType(RichText)).evaluate())
            '${(t.renderObject as RenderParagraph).didExceedMaxLines ? 'CUT' : 'full'}'
            ' w=${t.size!.width.round()}',
        ];
        final tip = find.descendant(of: f, matching: find.byType(Tooltip)).evaluate().length;
        final sel = find.ancestor(of: f, matching: find.byType(SelectableRegion)).evaluate().length;
        final r = tester.getRect(f);
        _note('[$shot] title rect=${r.left.round()},${r.top.round()} ${r.width.round()}x${r.height.round()} '
            'texts=$texts paragraphs=$rich tooltip=$tip selectableAncestors=$sel');
      }
    }

    Future<void> closeAll() async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      tabs.add(RemoveTabs(List.of(tabs.state.tabs)));
      await _pumpFor(tester, const Duration(seconds: 2));
    }

    Future<void> atWidths(String base) async {
      for (final (name, size) in [
        ('1280', const Size(1280, 800)),
        if (base != 'pdflong') ...[
          ('1000', const Size(1000, 800)),
          ('900', const Size(900, 800)),
          ('760', const Size(760, 800)),
        ],
      ]) {
        await windowManager.setSize(size);
        await windowManager.setPosition(Offset.zero);
        await _pumpFor(tester, const Duration(seconds: 3));
        await _xMove(tester, Offset(size.width / 2, size.height - 10));
        await _pumpFor(tester, const Duration(seconds: 1));
        logTitle('${phase}_${base}_$name');
        await _shot(tester, '${phase}_${base}_$name');
      }
    }

    for (final (base, pdfTitle, heading) in _pdfs) {
      // A PDF of my own: two pages, the first under an outline heading.
      final pdfFile = File('$home/otzaria-8296s/$pdfTitle.pdf');
      await pdfFile.parent.create(recursive: true);
      final doc = pw.Document();
      doc.addPage(pw.Page(
        build: (_) => pw.Outline(
          name: 'h1',
          title: heading,
          child: pw.Text('Page 1', style: const pw.TextStyle(fontSize: 40)),
        ),
      ));
      doc.addPage(pw.Page(
        build: (_) => pw.Text('Page 2', style: const pw.TextStyle(fontSize: 40)),
      ));
      await pdfFile.writeAsBytes(await doc.save());
      _note('[$base] pdf ${pdfFile.path} bytes=${pdfFile.lengthSync()}');
      await closeAll();
      await windowManager.setSize(const Size(1280, 800));
      final pdfTab = PdfBookTab(
        book: PdfBook(title: pdfTitle, path: pdfFile.path),
        pageNumber: 1,
      );
      tabs.add(AddTab(pdfTab));
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await _waitUntil(tester, () => pdfTab.currentTitle.value.isNotEmpty,
          timeout: const Duration(seconds: 60), throwOnTimeout: false);
      await _pumpFor(tester, const Duration(seconds: 4));
      _note('[$base] page=${pdfTab.pageNumber} currentTitle="${pdfTab.currentTitle.value}"');
      await atWidths(base);
    }

    await closeAll();
    await windowManager.setSize(const Size(1280, 800));
    final textTab = TextBookTab(book: textBook!, index: 4000);
    tabs.add(AddTab(textTab));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _waitUntil(tester, () => textTab.bloc.state is TextBookLoaded);
    await _pumpFor(tester, const Duration(seconds: 6));
    final loaded = textTab.bloc.state as TextBookLoaded;
    _note('[text] lines=${loaded.content.length} currentTitle="${loaded.currentTitle}"');
    await atWidths('text');

    _note('done');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
    exit(0);
  });
}
