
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
import 'package:otzaria/widgets/navigation/app_top_bar.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:flutter/rendering.dart';
import 'package:otzaria/tabs/view/split_pane_view.dart';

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

  testWidgets('forward next to back r2 (#7665)', timeout: Timeout.none, (tester) async {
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

    final shemot = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == 'שמות',
    );

    // רוחב הפיצול הזמין בחלון הנוכחי, נמדד בפיצול זמני.
    Future<double> measureAvailable() async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      final a = TextBookTab(book: shemot, index: 0, commentators: const []);
      tabs.add(AddTab(a));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 4));
      tabs.add(OpenTabInSidePane(
        TextBookTab(book: shemot, index: 5, commentators: const []),
        fromTab: a,
      ));
      await _pumpFor(tester, const Duration(seconds: 4));
      final width = tester.getSize(find.byType(SplitPaneView).first).width;
      _note('split width=$width');
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      return width - kPaneDividerThickness;
    }

    // הסרגל של החלונית שבה הספר שנבדק (לפי הכותרת שבסרגל).
    Finder barOf(String titlePart, String prefix) {
      final byTitle = find.ancestor(
        of: find.textContaining(titlePart),
        matching: find.byType(AppTopBar),
      );
      if (byTitle.evaluate().isNotEmpty) {
        _note('bar by title "$titlePart"');
        return byTitle.first;
      }
      _note('bar by back button (title "$titlePart" not found)');
      return find
          .ancestor(
            of: find.byKey(ValueKey('$prefix-back-location')),
            matching: find.byType(AppTopBar),
          )
          .first;
    }

    Future<void> logPaneAndMenu(
      String name,
      String prefix,
      String titlePart,
    ) async {
      final bar = barOf(titlePart, prefix);
      final back = find.descendant(
        of: bar,
        matching: find.byKey(ValueKey('$prefix-back-location')),
      );
      final fwd = find.descendant(
        of: bar,
        matching: find.byKey(ValueKey('$prefix-forward-location')),
      );
      _note('$name bar=${tester.getRect(bar)} back=${_rect(back)} '
          'forward=${_rect(fwd)}');
      final more = find
          .descendant(of: bar, matching: find.byTooltip('עוד פעולות'))
          .hitTestable();
      _note('$name moreButtons=${more.evaluate().length}');
      if (_rect(fwd) != null || more.evaluate().isEmpty) return;
      await tester.tap(more.first);
      await _pumpFor(tester, const Duration(seconds: 2));
      final rows = [
        for (final e in find.byType(Text).evaluate())
          if (((e.widget as Text).data ?? '').contains('קדימה'))
            (e.widget as Text).data!,
      ];
      _note('${name}_menu rows with "קדימה": $rows');
      _common('${name}_menu');
      await _shot(tester, '${name}_menu');
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(seconds: 1));
    }

    for (final (label, winW, pane) in [
      ('210', 1000.0, 210.0),
      ('360', 1000.0, 360.0),
      ('1200', 1280.0, null),
    ]) {
      await windowManager.setSize(Size(winW, 800));
      await windowManager.setPosition(Offset.zero);
      await _pumpFor(tester, const Duration(seconds: 2));
      final ratio = pane == null ? null : pane / await measureAvailable();
      _note('$label ratio=$ratio');

      // טקסט: קפיצה לפסקה 60 וחזרה, כך שיש לאן להתקדם.
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      final textTab =
          TextBookTab(book: bereshit, index: 0, commentators: const []);
      tabs.add(AddTab(textTab));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 8));
      if (pane != null) {
        tabs.add(OpenTabInSidePane(
          TextBookTab(book: shemot, index: 0, commentators: const []),
          fromTab: textTab,
          splitRatio: ratio!,
        ));
        await _pumpFor(tester, const Duration(seconds: 6));
      }
      textTab.lines.reportExternalLine(0);
      await textTab.lines.jumpToLine(60);
      await _pumpFor(tester, const Duration(seconds: 2));
      await textTab.lines.goBack();
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('text_$label history back=${textTab.lines.history.value.back?.line} forward=${textTab.lines.history.value.forward?.line}');
      _logNav('text_$label', 'reader', 'responsive_actions');
      _common('text_$label');
      await _shot(tester, 'text_$label');
      await logPaneAndMenu('text_$label', 'reader', 'בראשית');

      // PDF: עמוד 12, ומיקום "קדימה" בעמוד 20 (כמו אחרי "חזרה").
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      final pdfTab = PdfBookTab(
        book: PdfBook(title: 'מסמך לדוגמה', path: pdf.path),
        pageNumber: 12,
      );
      tabs.add(AddTab(pdfTab));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 8));
      if (pane != null) {
        tabs.add(OpenTabInSidePane(
          TextBookTab(book: shemot, index: 0, commentators: const []),
          fromTab: pdfTab,
          splitRatio: ratio!,
        ));
        await _pumpFor(tester, const Duration(seconds: 6));
      }
      final start = PdfReadingLocation.capture(pdfTab.pdfViewerController)!;
      pdfTab.navigationHistory.remember(start);
      pdfTab.navigationHistory.takePrevious(PdfReadingLocation(
        pageNumber: 20,
        pageOffset: start.pageOffset,
        zoom: start.zoom,
      ));
      await _pumpFor(tester, const Duration(seconds: 2));
      final g = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await g.addPointer(location: Offset(winW / 2, 400));
      await g.removePointer();
      _note('pdf_$label page=${pdfTab.pdfViewerController.pageNumber} next=${pdfTab.navigationHistory.next?.pageNumber} last=${pdfTab.navigationHistory.last?.pageNumber}');
      _logNav('pdf_$label', 'pdf', 'pdf_actions');
      _common('pdf_$label');
      await _shot(tester, 'pdf_$label');
      await logPaneAndMenu('pdf_$label', 'pdf', 'מסמך לדוגמה');
    }
    tabs.add(CloseAllTabs());
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
