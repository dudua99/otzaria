// Local-only real-app shots for #7514 (never committed).
import 'dart:io';
import 'dart:ui';

import 'package:flutter/gestures.dart';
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
import 'package:otzaria/pdf_book/view/pdf_scrollbar.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/feedback/scrollable_positioned_list_scrollbar.dart';
import 'package:pdf/pdf.dart' as pdf;
import 'package:pdf/widgets.dart' as pw;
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
  await _pumpFor(tester, const Duration(seconds: 2));
  final size = await windowManager.getSize();
  final busy =
      find.byType(CircularProgressIndicator).evaluate().length +
      find.byType(LinearProgressIndicator).evaluate().length;
  final idx = find.textContaining('אינדוקס').evaluate().length;
  final snacks = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(Dialog).evaluate().length;
  final he = {
    for (final l in ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'])
      l: find.text(l).evaluate().length,
  };
  final en = {
    for (final l in ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'])
      l: find.text(l).evaluate().length,
  };
  _note(
    'pre-shot $name navRail he=$he en=$en indexingTexts=$idx '
    'progressIndicators=$busy snackbars=$snacks dialogs=$dialogs',
  );
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

void _logPdfThumb(WidgetTester tester, String tag) {
  final sb = find.byType(PdfScrollbar);
  if (sb.evaluate().isEmpty) {
    _note('$tag PdfScrollbar not found');
    return;
  }
  final track = tester.getRect(
    find.descendant(of: sb, matching: find.byType(GestureDetector)).first,
  );
  final boxes = find.descendant(
    of: sb,
    matching: find.byWidgetPredicate(
      (w) => w is Container && w.decoration is BoxDecoration,
    ),
  );
  for (final e in boxes.evaluate()) {
    final c = e.widget as Container;
    final r = tester.getRect(find.byWidget(c));
    _note(
      '$tag pdf track=${track.width}x${track.height.round()} L${track.left} '
      'thumb L${r.left} R${r.right} w=${r.width} h=${r.height.round()} '
      'color=${(c.decoration! as BoxDecoration).color} '
      'texts=${find.descendant(of: sb, matching: find.byType(Text)).evaluate().map((e) => (e.widget as Text).data).toList()}',
    );
  }
}

void _logTextThumb(WidgetTester tester, String tag) {
  final t = find.byKey(ScrollablePositionedListScrollbar.thumbKey);
  final tr = find.byKey(ScrollablePositionedListScrollbar.trackKey);
  if (t.evaluate().isEmpty) {
    _note('$tag text thumb not found');
    return;
  }
  final r = tester.getRect(t.first);
  final c = tester.widget<Container>(t.first);
  _note(
    '$tag text track w=${tester.getRect(tr.first).width} thumb L${r.left} '
    'R${r.right} w=${r.width} color=${(c.decoration! as BoxDecoration).color}',
  );
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('pdf scrollbar look (#7514)', timeout: Timeout.none, (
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
    _note('paths lib=$libPath');
    if (libPath !=
        '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: wrong library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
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
    settings.add(const UpdateFollowSystemTheme(false));
    settings.add(const UpdateDarkMode(false));
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);

    // PDF לדוגמה: 40 עמודים.
    final pdfPath = '${Directory.systemTemp.path}/otzaria-7514-sample.pdf';
    final doc = pw.Document();
    for (var i = 1; i <= 40; i++) {
      doc.addPage(
        pw.Page(
          pageFormat: pdf.PdfPageFormat.a4,
          build: (_) => pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('Page $i', style: pw.TextStyle(fontSize: 28)),
              pw.SizedBox(height: 12),
              for (var l = 0; l < 30; l++)
                pw.Text(
                  'Line ${l + 1} of a sample PDF page for the scrollbar '
                  'comparison (issue 7514).',
                  style: const pw.TextStyle(fontSize: 12),
                ),
            ],
          ),
        ),
      );
    }
    File(pdfPath).writeAsBytesSync(await doc.save());

    final bereshit = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == 'בראשית',
    );
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));

    // ספר טקסט להשוואה.
    final textTab = TextBookTab(
      book: bereshit,
      index: 40,
      commentators: const [],
      splitedView: false,
    );
    tabs.add(AddTab(textTab));
    for (var i = 0; i < 60; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
      if (textTab.bloc.state is TextBookLoaded) break;
    }
    await _pumpFor(tester, const Duration(seconds: 4));
    _note('text book ${bereshit.title} loaded=${textTab.bloc.state is TextBookLoaded}');

    final pdfTab = PdfBookTab(
      book: PdfBook(title: 'ספר PDF לדוגמה', path: pdfPath),
      pageNumber: 12,
    );
    tabs.add(AddTab(pdfTab));
    await _waitUntil(
      tester,
      () => find.byType(PdfScrollbar).evaluate().isNotEmpty &&
          pdfTab.pdfViewerController.isReady,
    );
    await _pumpFor(tester, const Duration(seconds: 6));
    _note('pdf page=${pdfTab.pdfViewerController.pageNumber} '
        'pages=${pdfTab.pdfViewerController.document.pages.length}');

    for (final dark in [false, true]) {
      final theme = dark ? 'dark' : 'light';
      settings.add(UpdateDarkMode(dark));
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('theme=$theme brightness=${Theme.of(tester.element(find.byType(PdfScrollbar))).brightness}');
      // PDF במנוחה.
      tabs.add(const SetCurrentTab(1));
      await _pumpFor(tester, const Duration(seconds: 3));
      _logPdfThumb(tester, '${theme}_pdf');
      await _shot(tester, 'pdf_$theme');
      // ספר טקסט.
      tabs.add(const SetCurrentTab(0));
      await _pumpFor(tester, const Duration(seconds: 3));
      _logTextThumb(tester, '${theme}_text');
      await _shot(tester, 'text_$theme');
    }

    // גרירה ב-PDF (בהיר): האגודל בצבע הגרירה ומספר העמוד ליד הסמן.
    settings.add(const UpdateDarkMode(false));
    tabs.add(const SetCurrentTab(1));
    await _pumpFor(tester, const Duration(seconds: 3));
    final sb = find.byType(PdfScrollbar);
    final thumbs = find.descendant(
      of: sb,
      matching: find.byWidgetPredicate(
        (w) => w is Container && w.decoration is BoxDecoration,
      ),
    );
    final start = tester.getCenter(thumbs.first);
    final g = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await g.addPointer(location: start);
    await g.down(start);
    for (var i = 0; i < 8; i++) {
      await g.moveBy(const Offset(0, 15));
      await tester.pump(const Duration(milliseconds: 50));
    }
    await _pumpFor(tester, const Duration(seconds: 1));
    _logPdfThumb(tester, 'drag');
    final labels = find
        .textContaining('עמוד')
        .evaluate()
        .map((e) => (e.widget as Text).data)
        .toList();
    _note('drag labels=$labels page=${pdfTab.pdfViewerController.pageNumber}');
    await _shot(tester, 'pdf_drag_light');
    await g.up();
    await _pumpFor(tester, const Duration(seconds: 1));

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
