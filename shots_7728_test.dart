// Local-only helper for the #7728 scrollbar target label screenshots (never committed).
// Run: flutter test integration_test/shots_7577s_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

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
import 'package:otzaria/models/books.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/widgets/feedback/scrollable_positioned_list_scrollbar.dart';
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
    await tester.pump(const Duration(milliseconds: 200));
  }
  return true;
}

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס') ||
        (e.widget as RichText).text.toPlainText().toLowerCase().contains(
          'index',
        ))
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
  return heOk && !enAny && busy.isEmpty && snacks == 0 && dialogs == 0;
}

String _r(Rect r) =>
    'L${r.left.toStringAsFixed(1)} T${r.top.toStringAsFixed(1)} R${r.right.toStringAsFixed(1)} B${r.bottom.toStringAsFixed(1)}';

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}


Rect? _labelRect;

Future<void> _closeMenus(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(milliseconds: 400));
  }
}

/// The floating label = the Container directly above a Text inside the root
/// Overlay that is not part of the app tree (Positioned in an OverlayEntry).
void _logLabel(String name) {
  Element? best;
  for (final e in find.byType(Container).evaluate()) {
    final c = e.widget as Container;
    if (c.constraints?.maxWidth == null) continue;
    final texts = find.descendant(of: find.byWidget(c), matching: find.byType(Text)).evaluate().toList();
    if (texts.length != 1) continue;
    final pos = find.ancestor(of: find.byWidget(c), matching: find.byType(FractionalTranslation));
    if (pos.evaluate().isEmpty) continue;
    best = e;
  }
  if (best == null) {
    _note('$name LABEL NOT FOUND');
    return;
  }
  final c = best.widget as Container;
  final t = find.descendant(of: find.byWidget(c), matching: find.byType(Text)).evaluate().single.widget as Text;
  final r = _rectOf(best)!;
  _labelRect = r;
  final theme = Theme.of(best);
  final d = c.decoration as BoxDecoration?;
  _note('$name label text="${t.data}" rect=${_r(r)} bg=${d?.color} border=${d?.border} textColor=${t.style?.color} '
      'themeInverseSurface=${theme.colorScheme.inverseSurface} themeSurfaceContainerHigh=${theme.colorScheme.surfaceContainerHigh} brightness=${theme.brightness}');
  File('$_dir/rect_$name.txt').writeAsStringSync('${r.left} ${r.top} ${r.right} ${r.bottom}\n');
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  var ok = _uiCheck('pre-shot $name');
  final until = DateTime.now().add(const Duration(minutes: 3));
  while (!ok && DateTime.now().isBefore(until)) {
    await _pumpFor(tester, const Duration(seconds: 5));
    ok = _uiCheck('pre-shot $name (waiting)');
  }
  if (!ok) _note('WARNING: UI not clean before shot $name (continuing)');
  _logLabel(name);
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


void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('scrollbar target label (#7728) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}\n${d.stack}');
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
    _note('phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    for (var i = 0; i < 10; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    await _closeMenus(tester);
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('env LANG=${Platform.environment['LANG']} GDK_SCALE=${Platform.environment['GDK_SCALE']} platformLocale=${PlatformDispatcher.instance.locale} settingsLanguage=${settings.state.settingsLanguageCode} dark=${settings.state.isDarkMode}');
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    final library = await DataRepository.instance.library;
    final books = library.getAllBooks().whereType<TextBook>().toList();
    final book = books.where((b) => b.title == 'בראשית').firstOrNull ?? books.firstWhere((b) => b.title.contains('בראשית'));
    _note('book="${book.title}"');
    final tab = TextBookTab(book: book, index: 0, commentators: const [], splitedView: false, showPageShapeView: false);
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded, timeout: const Duration(seconds: 90));
    await _pumpFor(tester, const Duration(seconds: 4));

    final g = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await g.addPointer(location: const Offset(640, 600));
    await g.moveTo(const Offset(640, 600));
    await _pumpFor(tester, const Duration(seconds: 1));

    Future<void> hover() async {
      final bars = find.byType(ScrollablePositionedListScrollbar).evaluate().toList();
      _note('scrollbars=${bars.length} rects=${bars.map(_rectOf).whereType<Rect>().map(_r).toList()}');
      Rect? track;
      for (final b in bars) {
        for (final m in find.descendant(of: find.byWidget(b.widget), matching: find.byType(MouseRegion)).evaluate()) {
          final mr = m.widget as MouseRegion;
          final r = _rectOf(m);
          if (mr.onHover != null && r != null && r.width < 30 && r.height > 200) {
            if (track == null || r.height > track.height) track = r;
          }
        }
      }
      if (track == null) _abort('no scrollbar track', 11);
      _note('track=${_r(track)}');
      final p = Offset(track.center.dx, track.top + track.height * 0.35);
      await g.moveTo(p - const Offset(0, 8));
      await tester.pump(const Duration(milliseconds: 100));
      await g.moveTo(p);
      await _pumpFor(tester, const Duration(seconds: 1));
      _note('hover at ${p.dx.toStringAsFixed(1)},${p.dy.toStringAsFixed(1)}');
    }

    await hover();
    await _shot(tester, '1_light');
    settings.add(const UpdateThemeMode(ThemeMode.dark));
    await g.moveTo(const Offset(640, 600));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('dark=${settings.state.isDarkMode}');
    await hover();
    await _shot(tester, '2_dark');
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 1));

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
  });
}
