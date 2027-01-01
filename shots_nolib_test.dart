// Local-only harness for shotsnolib (never committed): the real app on an
// EMPTY data folder (no library), then a library installed in the same run.
// Run: flutter test integration_test/shots_nolib_test.dart -d linux --timeout none
//   --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=before|after --dart-define=LIBSRC=<seforim.db>
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/indexing/bloc/indexing_event.dart';
import 'package:otzaria/library/bloc/library_bloc.dart';
import 'package:otzaria/library/bloc/library_event.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tools/open_tool_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');
const _libSrc = String.fromEnvironment('LIBSRC');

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

String _plain(RenderParagraph p) => p.text
    .toPlainText()
    .replaceAll(RegExp(r'[\s\u00a0\u200f\u200e]+'), ' ')
    .trim();

List<String> _texts() {
  final out = <String>[];
  for (final e in find.byType(RichText).evaluate()) {
    final r = e.renderObject;
    if (r is RenderParagraph && r.attached) {
      final t = _plain(r);
      if (t.isNotEmpty && !out.contains(t)) out.add(t);
    }
  }
  return out;
}

final _bad = RegExp(
  r'שגיאה|נכשל|לא נמצא|Exception|ספרייה|תוצאות',
  caseSensitive: false,
);

void _dump(String where) {
  final t = _texts();
  _note('== $where texts=${t.length} '
      'snackbars=${find.byType(SnackBar).evaluate().length}');
  for (final s in t) {
    if (_bad.hasMatch(s)) {
      _note('  HIT: ${s.length > 200 ? s.substring(0, 200) : s}');
    }
  }
  // Icons shown in the main area: the fix changes the red error icon.
  final icons = <String>[];
  for (final e in find.byType(Icon).evaluate()) {
    final w = e.widget as Icon;
    final r = e.renderObject;
    if (r is RenderBox && r.attached && r.hasSize && r.size.width >= 40) {
      icons.add('U+${w.icon?.codePoint.toRadixString(16)} '
          'size=${r.size.width.round()} color=${w.color}');
    }
  }
  _note('  big icons: $icons');
  final shown = [
    for (final x in t)
      if (x.isNotEmpty) x.length > 80 ? x.substring(0, 80) : x,
  ];
  _note('  texts: ${shown.take(40).join(' | ')}');
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  final size = await windowManager.getSize();
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'indexing=${find.textContaining('אינדוקס').evaluate().length} '
    'snackbars=${find.byType(SnackBar).evaluate().length} '
    'dialogs=${find.byType(Dialog).evaluate().length}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

Future<void> _rail(WidgetTester tester, String label) async {
  final rail = find.widgetWithText(NavRailItem, label);
  _note('rail "$label" found=${rail.evaluate().length}');
  if (rail.evaluate().isEmpty) return;
  await tester.tap(rail.first, warnIfMissed: false);
  await _pumpFor(tester, const Duration(seconds: 3));
}

Future<void> _esc(WidgetTester tester, [int n = 2]) async {
  for (var i = 0; i < n; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(milliseconds: 400));
  }
}

Future<void> _clearSnacks(WidgetTester tester) async {
  final m = find.byType(ScaffoldMessenger);
  for (final e in m.evaluate()) {
    (e as StatefulElement).state is ScaffoldMessengerState
        ? (e.state as ScaffoldMessengerState).clearSnackBars()
        : null;
  }
  await _pumpFor(tester, const Duration(milliseconds: 500));
}

Future<void> _search(WidgetTester tester, String tag) async {
  await _rail(tester, 'חיפוש');
  final field = find.byType(EditableText);
  _note('search fields=${field.evaluate().length}');
  if (field.evaluate().isEmpty) {
    _dump('search $tag NO FIELD');
    for (final t in _texts()) {
      _note('  txt: $t');
    }
    await _shot(tester, 'search_$tag');
    await _esc(tester);
    return;
  }
  await tester.enterText(field.first, 'ברכות');
  await _pumpFor(tester, const Duration(seconds: 1));
  await tester.testTextInput.receiveAction(TextInputAction.done);
  await _pumpFor(tester, const Duration(seconds: 6));
  _dump('search $tag');
  await _shot(tester, 'search_$tag');
  await _clearSnacks(tester);
  await _esc(tester);
}

Future<void> _tool(WidgetTester tester, String id, String tag,
    {String? type}) async {
  final ctx = tester.element(find.byType(App));
  ctx.read<TabsBloc>().add(CloseAllTabs());
  await _pumpFor(tester, const Duration(seconds: 1));
  final scaffoldCtx = tester.element(find.byType(Scaffold).first);
  openToolTabById(scaffoldCtx, id);
  await _pumpFor(tester, const Duration(seconds: 6));
  if (type != null) {
    final f = find.byType(EditableText);
    _note('$id fields=${f.evaluate().length}');
    await tester.enterText(f.first, type);
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await _pumpFor(tester, const Duration(seconds: 6));
  }
  final name = id.replaceFirst('builtin.', '');
  int spinners() =>
      find.byType(CircularProgressIndicator).evaluate().length +
      find.byType(LinearProgressIndicator).evaluate().length;
  final t0 = DateTime.now();
  _note('$name $tag spinners at 6s=${spinners()}');
  while (spinners() > 0 &&
      DateTime.now().difference(t0) < const Duration(seconds: 90)) {
    await tester.pump(const Duration(milliseconds: 200));
  }
  _note('$name $tag spinners=${spinners()} after extra '
      '${DateTime.now().difference(t0).inMilliseconds}ms');
  _dump('$name $tag');
  await _shot(tester, '${name}_$tag');
  await _clearSnacks(tester);
}

Future<void> _all(WidgetTester tester, String tag) async {
  await _search(tester, tag);
  await _tool(tester, 'builtin.tikkun_korim', tag);
  await _tool(tester, 'builtin.shamor_zachor', tag);
  await _tool(tester, 'builtin.gematria', tag, type: '26');
  tester.element(find.byType(App)).read<TabsBloc>().add(CloseAllTabs());
  await _pumpFor(tester, const Duration(seconds: 1));
}

Future<void> _skipTour(WidgetTester tester) async {
  for (final l in ['דלג — אגלה לבד', 'דלג']) {
    if (find.text(l).evaluate().isNotEmpty) {
      await tester.tap(find.text(l).first, warnIfMissed: false);
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('tour skipped via "$l"');
      break;
    }
  }
  await _esc(tester);
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('shotsnolib $_phase', timeout: Timeout.none, (tester) async {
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
    final home = Platform.environment['HOME'];
    _note('phase=$_phase lib=$libPath exists=${Directory(libPath).existsSync()} '
        'db=${File('$libPath/seforim.db').existsSync()}');
    if (libPath != '$home/.local/share/otzaria/books' ||
        File('$libPath/seforim.db').existsSync()) {
      _note('ABORT: unexpected library path or a library is already there');
      exit(3);
    }
    await windowManager.setSize(const Size(1280, 800));
    await _pumpFor(tester, const Duration(seconds: 8));
    await _skipTour(tester);
    final rails = [
      for (final e in find.byType(NavRailItem).evaluate())
        for (final t in find
            .descendant(of: find.byWidget(e.widget), matching: find.byType(Text))
            .evaluate())
          (t.widget as Text).data ?? '',
    ];
    _note('rail labels: $rails');
    _dump('start');

    await _all(tester, 'nolib');

    // Install the library in the same session, as the setup screen does
    // after a download (LibrarySetupHost.onLibraryLoaded).
    Directory(libPath).createSync(recursive: true);
    final r = await Process.run('cp', [_libSrc, '$libPath/seforim.db']);
    _note('copied library rc=${r.exitCode} '
        'size=${File('$libPath/seforim.db').lengthSync()}');
    final ctx = tester.element(find.byType(App));
    await ctx.read<NavigationBloc>().refreshLibrary();
    ctx.read<LibraryBloc>().add(const RefreshLibrary());
    await _pumpFor(tester, const Duration(seconds: 15));
    ctx.read<IndexingBloc>().add(CancelIndexing());
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('nav empty=${ctx.read<NavigationBloc>().state.isLibraryEmpty}');
    await _skipTour(tester);
    _dump('after install');

    await _all(tester, 'lib');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('x');
    await _pumpFor(tester, const Duration(seconds: 2));
  });
}
