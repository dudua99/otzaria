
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
import 'package:otzaria/pdf_book/view/pdf_page_number_display.dart';
import 'package:otzaria/widgets/navigation/reader_nav_center.dart';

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

  testWidgets('forward vs page field r3 (#7665)', timeout: Timeout.none, (tester) async {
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

    await windowManager.setSize(const Size(1000, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    final available = await measureAvailable();
    for (final scale in [1.3, 1.0]) {
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      // רוחב הסרגל בחלונית המפוצלת: 256 (כמו המדידה של המתחזק).
      var ratio = 259 / available;
      for (var attempt = 0; attempt < 3; attempt++) {
        tabs.add(CloseAllTabs());
        await _pumpFor(tester, const Duration(seconds: 1));
        final pdfTab = PdfBookTab(
          book: PdfBook(title: 'מסמך לדוגמה', path: pdf.path),
          pageNumber: 12,
        );
        tabs.add(AddTab(pdfTab));
        ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
        await _pumpFor(tester, const Duration(seconds: 8));
        tabs.add(OpenTabInSidePane(
          TextBookTab(book: shemot, index: 0, commentators: const []),
          fromTab: pdfTab,
          splitRatio: ratio,
        ));
        await _pumpFor(tester, const Duration(seconds: 6));
        final bar = find.ancestor(
          of: find.byKey(const ValueKey('pdf-back-location')),
          matching: find.byType(AppTopBar),
        ).first;
        final barW = tester.getSize(bar).width;
        _note('scale=$scale attempt=$attempt ratio=$ratio pdf bar width=$barW');
        if ((barW - 256).abs() > 0.5 && attempt < 2) {
          ratio = ratio * 256 / barW;
          continue;
        }
        final label = 'pdf_256_x$scale';
        final field = find.descendant(of: bar, matching: find.byTooltip('הזן מספר דף'));
        _note('$label no-history field=${_rect(field)} hittable=${field.hitTestable().evaluate().length}');
        void diag(String when) {
          final pnd = find.descendant(of: bar, matching: find.byType(PageNumberDisplay));
          final rnc = find.descendant(of: bar, matching: find.byType(ReaderNavCenter));
          final tips = [
            for (final e in find.descendant(of: bar, matching: find.byType(Tooltip)).evaluate())
              (e.widget as Tooltip).message,
          ];
          _note('$label $when textScale=${MediaQuery.textScalerOf(tester.element(bar)).scale(10) / 10} '
              'pageNumberDisplay=${pnd.evaluate().isEmpty ? null : tester.getRect(pnd.first)} '
              'navCenter=${rnc.evaluate().isEmpty ? null : tester.getRect(rnc.first)} tips=$tips');
        }
        diag('no-history');
        final start = PdfReadingLocation.capture(pdfTab.pdfViewerController)!;
        pdfTab.navigationHistory.remember(start);
        pdfTab.navigationHistory.takePrevious(PdfReadingLocation(
          pageNumber: 20,
          pageOffset: start.pageOffset,
          zoom: start.zoom,
        ));
        await _pumpFor(tester, const Duration(seconds: 2));
        final g = await tester.createGesture(kind: PointerDeviceKind.mouse);
        await g.addPointer(location: const Offset(500, 400));
        await g.removePointer();
        _note('$label page=${pdfTab.pdfViewerController.pageNumber} next=${pdfTab.navigationHistory.next?.pageNumber}');
        _note('$label with-forward field=${_rect(field)} hittable=${field.hitTestable().evaluate().length}');
        diag('with-forward');
        _logNav(label, 'pdf', 'pdf_actions');
        _common(label);
        await _shot(tester, label);
        await logPaneAndMenu(label, 'pdf', 'מסמך לדוגמה');
        break;
      }
    }
    // בלי פיצול, בחלון ברוחב המזערי (420): שדה מספר הדף קיים.
    await windowManager.setSize(const Size(420, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    for (final scale in [1.3, 1.0]) {
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      final pdfTab = PdfBookTab(
        book: PdfBook(title: 'מסמך לדוגמה', path: pdf.path),
        pageNumber: 12,
      );
      tabs.add(AddTab(pdfTab));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 8));
      final win = await windowManager.getSize();
      final bar = find.ancestor(
        of: find.byKey(const ValueKey('pdf-back-location')),
        matching: find.byType(AppTopBar),
      ).first;
      final label = 'pdf_single_x$scale';
      final field = find.descendant(of: bar, matching: find.byTooltip('הזן מספר דף'));
      _note('$label window=${win.width}x${win.height} bar=${tester.getRect(bar)} no-history field=${_rect(field)}');
      final start = PdfReadingLocation.capture(pdfTab.pdfViewerController)!;
      pdfTab.navigationHistory.remember(start);
      pdfTab.navigationHistory.takePrevious(PdfReadingLocation(
        pageNumber: 20,
        pageOffset: start.pageOffset,
        zoom: start.zoom,
      ));
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('$label with-forward field=${_rect(field)}');
      _logNav(label, 'pdf', 'pdf_actions');
      _common(label);
      await _shot(tester, label);
      await logPaneAndMenu(label, 'pdf', 'מסמך לדוגמה');
    }
    tester.platformDispatcher.clearTextScaleFactorTestValue();
    tabs.add(CloseAllTabs());
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
