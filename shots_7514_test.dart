
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:window_manager/window_manager.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/pdf_book/view/pdf_scrollbar.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:flutter/rendering.dart';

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
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(),
      timeout: const Duration(seconds: 90));
}

void _logPdf(WidgetTester tester, String name) {
  final bars = find.byType(PdfScrollbar);
  _note('$name pdfScrollbars=${bars.evaluate().length}');
  for (final e in bars.evaluate()) {
    final w = e.widget as PdfScrollbar;
    final box = e.renderObject as RenderBox;
    final r = box.localToGlobal(Offset.zero) & box.size;
    _note('$name pdfTrack rect=$r trackThickness=${w.trackThickness}');
    for (final c in find
        .descendant(of: find.byWidget(w), matching: find.byType(Container))
        .evaluate()) {
      final cw = c.widget as Container;
      final d = cw.decoration;
      if (d is! BoxDecoration || d.color == null) continue;
      final cb = c.renderObject as RenderBox;
      _note('$name  thumb rect=${cb.localToGlobal(Offset.zero) & cb.size} color=${d.color}');
    }
    final texts = [
      for (final t in find
          .descendant(of: find.byWidget(w), matching: find.byType(Text))
          .evaluate())
        (t.widget as Text).data,
    ];
    _note('$name  texts on thumb=$texts');
  }
}

void _common(String name) {
  final busy = [
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').contains('אינדוקס'))
        (e.widget as Text).data!,
  ];
  _note('$name indexing=$busy progress=${find.byType(LinearProgressIndicator).evaluate().length + find.byType(CircularProgressIndicator).evaluate().length} snackbars=${find.byType(SnackBar).evaluate().length} rail=${[
    for (final l in ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות', 'Library'])
      if (find.text(l).evaluate().isNotEmpty) l,
  ]}');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('pdf scrollbar (#7514)', timeout: Timeout.none, (tester) async {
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
    _note('paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath !=
        '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    final library = await DataRepository.instance.library;
    settings.add(const UpdateFollowSystemTheme(false));
    settings.add(const UpdateDarkMode(false));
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
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    final pdf = File('/root/shots/pdf7514/מסמך לדוגמה.pdf');
    pdf.parent.createSync(recursive: true);
    final doc = pw.Document();
    for (var i = 1; i <= 40; i++) {
      doc.addPage(pw.Page(
        build: (_) => pw.Center(
          child: pw.Text('Page $i', style: const pw.TextStyle(fontSize: 48)),
        ),
      ));
    }
    await pdf.writeAsBytes(await doc.save());
    final bereshit = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == 'בראשית',
    );
    _note('pdf=${pdf.path} pages=40; text book=${bereshit.title}');

    Future<void> openPdf() async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      tabs.add(AddTab(PdfBookTab(
        book: PdfBook(title: 'מסמך לדוגמה', path: pdf.path),
        pageNumber: 12,
      )));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 10));
      // העכבר מחוץ לפס, כדי שלא תוצג תווית ריחוף.
      final g = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await g.addPointer(location: const Offset(640, 400));
      await g.moveTo(const Offset(640, 400));
      await g.removePointer();
    }

    Future<void> openText() async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      tabs.add(AddTab(TextBookTab(book: bereshit, index: 0, commentators: const [])));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 10));
    }

    for (final dark in [false, true]) {
      final theme = dark ? 'dark' : 'light';
      settings.add(UpdateDarkMode(dark));
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('theme=$theme brightness=${Theme.of(tester.element(find.byType(Scaffold).first)).brightness}');
      await openPdf();
      _logPdf(tester, 'pdf_$theme');
      _common('pdf_$theme');
      await _shot(tester, 'pdf_$theme');
      await openText();
      _common('text_$theme');
      await _shot(tester, 'text_$theme');
    }

    settings.add(const UpdateDarkMode(false));
    await openPdf();
    final bar = find.byType(PdfScrollbar).evaluate().first;
    Rect? thumb;
    for (final c in find
        .descendant(of: find.byWidget(bar.widget), matching: find.byType(Container))
        .evaluate()) {
      final d = (c.widget as Container).decoration;
      if (d is BoxDecoration && d.color != null) {
        final cb = c.renderObject as RenderBox;
        thumb = cb.localToGlobal(Offset.zero) & cb.size;
      }
    }
    _note('drag from thumb=$thumb');
    // גרירה בעכבר האמיתי של X (xdotool), בלי סמן הבדיקה הירוק.
    binding.shouldPropagateDevicePointerEvents = true;
    File('$_dir/drag_req.txt').writeAsStringSync(
        '${thumb!.center.dx.round()} ${thumb.center.dy.round()}');
    await _waitUntil(tester, () => File('$_dir/drag_down.txt').existsSync(),
        timeout: const Duration(seconds: 60));
    await _pumpFor(tester, const Duration(seconds: 1));
    _logPdf(tester, 'pdf_drag');
    final labels = [
      for (final e in find.byType(Text).evaluate())
        if (((e.widget as Text).data ?? '').contains('עמוד'))
          (e.widget as Text).data!,
    ];
    _note('pdf_drag labels with "עמוד": $labels');
    _common('pdf_drag');
    await _shot(tester, 'pdf_drag_light');
    File('$_dir/drag_release.txt').writeAsStringSync('up');
    await _waitUntil(tester, () => File('$_dir/drag_up.txt').existsSync(),
        timeout: const Duration(seconds: 60));
    await _pumpFor(tester, const Duration(seconds: 2));
    final after = [
      for (final e in find.byType(Text).evaluate())
        if (((e.widget as Text).data ?? '').contains('עמוד'))
          (e.widget as Text).data!,
    ];
    _note('after release labels with "עמוד": $after');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
