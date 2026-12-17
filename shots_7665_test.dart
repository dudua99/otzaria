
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
import 'package:otzaria/pdf_book/models/pdf_reading_location.dart';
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


Rect? _rect(Finder f) {
  final els = f.hitTestable().evaluate();
  if (els.isEmpty) return null;
  final box = els.first.renderObject as RenderBox;
  return box.localToGlobal(Offset.zero) & box.size;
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

void _logNav(String name, String prefix, String actionsKey) {
  final back = find.byKey(ValueKey('$prefix-back-location'));
  final fwd = find.byKey(ValueKey('$prefix-forward-location'));
  final inActions = find
      .descendant(of: find.byKey(ValueKey(actionsKey)), matching: fwd)
      .evaluate()
      .length;
  _note('$name back=${_rect(back)} forward=${_rect(fwd)} forwardInTrailingActions=$inActions');
  for (final e in find.byType(Tooltip).evaluate()) {
    final m = (e.widget as Tooltip).message ?? '';
    if (m.contains('קדימה') || m.contains('חזרה')) _note('$name tooltip "$m"');
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('forward next to back (#7665)', timeout: Timeout.none, (tester) async {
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
    await _pumpFor(tester, const Duration(seconds: 2));

    final pdf = File('/root/shots/pdf7665/מסמך לדוגמה.pdf');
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

    for (final (label, w) in [('wide', 1280.0), ('narrow', 640.0)]) {
      await windowManager.setSize(Size(w, 800));
      await windowManager.setPosition(Offset.zero);
      await _pumpFor(tester, const Duration(seconds: 2));

      // טקסט: קפיצה לפסקה 60 וחזרה, כך שיש לאן להתקדם.
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      final textTab =
          TextBookTab(book: bereshit, index: 0, commentators: const []);
      tabs.add(AddTab(textTab));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 10));
      textTab.lines.reportExternalLine(0);
      await textTab.lines.jumpToLine(60);
      await _pumpFor(tester, const Duration(seconds: 2));
      await textTab.lines.goBack();
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('text_$label history back=${textTab.lines.history.value.back?.line} forward=${textTab.lines.history.value.forward?.line}');
      _logNav('text_$label', 'reader', 'responsive_actions');
      _common('text_$label');
      await _shot(tester, 'text_$label');

      // PDF: עמוד 12, ומיקום "קדימה" בעמוד 20 (כמו אחרי "חזרה").
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      final pdfTab = PdfBookTab(
        book: PdfBook(title: 'מסמך לדוגמה', path: pdf.path),
        pageNumber: 12,
      );
      tabs.add(AddTab(pdfTab));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 10));
      final start = PdfReadingLocation.capture(pdfTab.pdfViewerController)!;
      pdfTab.navigationHistory.remember(start);
      pdfTab.navigationHistory.takePrevious(PdfReadingLocation(
        pageNumber: 20,
        pageOffset: start.pageOffset,
        zoom: start.zoom,
      ));
      await _pumpFor(tester, const Duration(seconds: 2));
      final g = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await g.addPointer(location: Offset(w / 2, 400));
      await g.removePointer();
      _note('pdf_$label page=${pdfTab.pdfViewerController.pageNumber} next=${pdfTab.navigationHistory.next?.pageNumber} last=${pdfTab.navigationHistory.last?.pageNumber}');
      _logNav('pdf_$label', 'pdf', 'pdf_actions');
      _common('pdf_$label');
      await _shot(tester, 'pdf_$label');
    }
    tabs.add(CloseAllTabs());
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
