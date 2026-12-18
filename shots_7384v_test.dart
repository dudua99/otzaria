// Local-only helper for the 7384v screenshots (never committed).
// Saves a page-shape category choice from שולחן ערוך אורח חיים (מגן אברהם,
// משנה ברורה, ביאור הלכה), shows או"ח with it, then opens אבן העזר in page
// shape; shot_watch.sh captures both in light and dark.
// Run: flutter test integration_test/shots_7699_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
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
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';
import 'package:otzaria/text_book/view/page_shape/utils/page_shape_settings_manager.dart';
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

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס'))
      (e.widget as RichText).text.toPlainText().trim(),
];

int _progressCount() =>
    find.byType(CircularProgressIndicator).evaluate().length +
    find.byType(LinearProgressIndicator).evaluate().length;

bool _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final heOk = he.values.where((c) => c > 0).length >= 5;
  final enAny = en.values.any((c) => c > 0);
  final busy = _busyTexts();
  final prog = _progressCount();
  final snacks = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(Dialog).evaluate().length;
  _note(
    '$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
    'indexingTexts=$busy progressIndicators=$prog '
    'snackbars=$snacks dialogs=$dialogs',
  );
  return heOk && !enAny && busy.isEmpty && prog == 0 && snacks == 0 &&
      dialogs == 0;
}

/// The shot is taken while the pointer stays where it is (on the thumb).
Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(milliseconds: 600));
  _uiCheck('pre-shot $name');
  final size = await windowManager.getSize();
  final view = tester.view;
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}


List<String> _columnTitles() => [
  for (final e in find.byType(SimpleTextViewer).evaluate())
    if (!(e.widget as SimpleTextViewer).isMainText)
      (e.widget as SimpleTextViewer).bookTitle ?? '?',
];

List<String> _rotatedLabels() => [
  for (final e in find.byType(RotatedBox).evaluate())
    for (final t in find
        .descendant(of: find.byWidget(e.widget), matching: find.byType(Text))
        .evaluate())
      (t.widget as Text).data ?? '',
];


List<String> _menuTexts() {
  final out = <String>[];
  for (final e in find.byType(Text).evaluate()) {
    final w = e.widget as Text;
    final t = w.data;
    if (t == null) continue;
    if (t.contains('דווח') || t.startsWith('על ') || t == 'העתק את כל הפסקה') {
      final r = tester0!.getRect(find.byWidget(w).first);
      out.add('$t@${r.left.round()},${r.top.round()}');
    }
  }
  return out;
}

WidgetTester? tester0;

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('page shape report menu (7384v) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
    tester0 = tester;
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
    _note('phase=$_phase lib=$libPath LANG=${Platform.environment['LANG']}');
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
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
    await _pumpFor(tester, const Duration(seconds: 2));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1600, 1000));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    final library = await DataRepository.instance.library;
    final oc = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == 'שולחן ערוך, אורח חיים',
    );
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: const Offset(800, 5));
    await _pumpFor(tester, const Duration(milliseconds: 600));

    for (final dark in [false, true]) {
      final theme = dark ? 'dark' : 'light';
      settings.add(UpdateThemeMode(dark ? ThemeMode.dark : ThemeMode.light));
      await _pumpFor(tester, const Duration(seconds: 2));
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      final tab = TextBookTab(book: oc, index: 20, splitedView: false, showPageShapeView: true);
      tabs.add(AddTab(tab));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      await _waitUntil(
        tester,
        () => tab.bloc.state is TextBookLoaded && (tab.bloc.state as TextBookLoaded).commentatorsLoaded,
        timeout: const Duration(minutes: 2),
      );
      await _pumpFor(tester, const Duration(seconds: 12));
      final closeIndexing = find.byTooltip('סגור את החלונית: האינדקס ימשיך לפעול');
      if (closeIndexing.evaluate().isNotEmpty) {
        await tester.tap(closeIndexing.first);
        await _pumpFor(tester, const Duration(seconds: 1));
      }
      final st = tab.bloc.state as TextBookLoaded;
      _note('$theme book "${st.book.title}" official=${st.book.isOfficialLibraryBook} pageShape=${st.showPageShapeView} columns=${_columnTitles()}');
      // first commentary column (not main, not notes) with visible text
      final viewers = find.byWidgetPredicate(
        (w) => w is SimpleTextViewer && !w.isMainText && !w.isBookNotesColumn,
      );
      _note('commentary viewers=${viewers.evaluate().length}');
      if (viewers.evaluate().isEmpty) _abort('no commentary column', 4);
      Finder? target;
      Offset? clickAt;
      String? targetTitle;
      for (var i = 0; i < viewers.evaluate().length && target == null; i++) {
        final vw = viewers.evaluate().elementAt(i).widget as SimpleTextViewer;
        final paras = find.descendant(
          of: viewers.at(i),
          matching: find.byElementPredicate((e) => e.renderObject is RenderParagraph),
        );
        _note('viewer ${vw.bookTitle} paragraphs=${paras.evaluate().length} rect=${tester.getRect(viewers.at(i))}');
        for (final e in paras.evaluate()) {
          final ro = e.renderObject as RenderParagraph;
          final s = ro.text.toPlainText().trim();
          final vr = tester.getRect(viewers.at(i));
          final pr = tester.getRect(find.byElementPredicate((x) => identical(x, e)));
          final top = pr.top > vr.top ? pr.top : vr.top;
          final bottom = pr.bottom < vr.bottom ? pr.bottom : vr.bottom;
          if (s.length > 40 && bottom - top > 30) {
            clickAt = Offset(pr.center.dx, (top + bottom) / 2);
            target = find.byElementPredicate((x) => identical(x, e));
            targetTitle = vw.bookTitle;
            _note('target text: ${s.substring(0, 40)}');
            break;
          }
        }
      }
      if (target == null) _abort('no text line in commentary', 5);
      final r = tester.getRect(target.first);
      final p = clickAt!;
      _note('$theme right-click in "$targetTitle" at $p rect=$r');
      await mouse.moveTo(p);
      await _pumpFor(tester, const Duration(milliseconds: 400));
      final rc = await tester.createGesture(kind: PointerDeviceKind.mouse, buttons: kSecondaryMouseButton);
      await rc.down(p);
      await _pumpFor(tester, const Duration(milliseconds: 120));
      await rc.up();
      await rc.removePointer();
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('$theme menu=${_menuTexts()}');
      final unified = find.text('דווח על שגיאה');
      _note('$theme unified=${unified.evaluate().length} bookErr=${find.text('דווח על טעות בספר').evaluate().length} linkTarget=${find.text('דווח על יעד הקישור').evaluate().length}');
      if (unified.evaluate().isNotEmpty) {
        final ur = tester.getRect(unified.last);
        await mouse.moveTo(ur.center);
        await _pumpFor(tester, const Duration(seconds: 2));
        if (find.text('על יעד הקישור').evaluate().isEmpty) {
          await tester.tap(unified.last, warnIfMissed: false);
          await _pumpFor(tester, const Duration(seconds: 2));
        }
        final sub = find.text('על יעד הקישור');
        bool? enabled;
        if (sub.evaluate().isNotEmpty) {
          final mi = find.ancestor(of: sub.last, matching: find.byType(MenuItemButton));
          if (mi.evaluate().isNotEmpty) {
            enabled = (mi.evaluate().first.widget as MenuItemButton).onPressed != null;
          }
        }
        _note('$theme submenu=${_menuTexts()} linkTargetEnabled=$enabled');
      }
      _uiCheck('$_phase/$theme');
      await _shot(tester, 'menu_$theme');
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
