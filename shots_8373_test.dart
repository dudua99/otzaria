// Local-only helper for the 8373s screenshots (never committed).

import 'dart:async';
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
import 'package:otzaria/navigation/view/main_window_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/app_report/view/app_report_dialog.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/error_report_dialog.dart';
import 'package:otzaria/text_book/view/text_book_screen.dart';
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
      if (RegExp('אינדוקס|Index').hasMatch((e.widget as RichText).text.toPlainText()))
        (e.widget as RichText).text.toPlainText().trim(),
  ];
  final prog =
      find.byType(CircularProgressIndicator).evaluate().length +
      find.byType(LinearProgressIndicator).evaluate().length;
  _note(
    '$label navRail he=$he en=$en '
    'englishUi=${en.values.where((c) => c > 0).length >= 5 && !he.values.any((c) => c > 0)} '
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





List<String> _dialogTexts(Type t) {
  final f = find.descendant(of: find.byType(t), matching: find.byType(Text));
  return [
    for (final e in f.evaluate())
      if (((e.widget as Text).data ?? '').trim().isNotEmpty)
        (e.widget as Text).data!.replaceAll('\n', ' / ')
  ];
}

String _keyText(String key) {
  final k = find.byKey(ValueKey(key));
  final f = find.descendant(of: k, matching: find.byType(Text));
  final r = k.evaluate().isEmpty
      ? ''
      : ' @${(k.evaluate().first.renderObject as RenderBox).localToGlobal(Offset.zero) & (k.evaluate().first.renderObject as RenderBox).size}';
  return [for (final e in f.evaluate()) (e.widget as Text).data].join('|') + r;
}

Future<void> _closeAppReport(WidgetTester tester) async {
  final leave = find.byKey(const ValueKey('app-report-save-draft'));
  if (leave.evaluate().isNotEmpty) {
    await tester.tap(leave.first);
  } else {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
  }
  await _pumpFor(tester, const Duration(seconds: 3));
  _note('app report open after close: ${find.byType(AppReportDialog).evaluate().length}');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  binding.shouldPropagateDevicePointerEvents = true;

  testWidgets('English save-for-later labels (8373s)', timeout: Timeout.none,
      (tester) async {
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
    await Settings.setValue<bool>(SettingsRepository.keyOfflineMode, false);
    await Settings.setValue<bool>(
        SettingsRepository.keyQueueErrorReportsWhenOffline, true);
    final libPath = await AppPaths.getLibraryPath();
    final home = Platform.environment['HOME'];
    final expected = '$home/.local/share/otzaria/books';
    _note('lib=$libPath');
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final settings = ctx.read<SettingsBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.textContaining('דלג');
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
    settings.add(const UpdateSettingsLanguageCode('en'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    settings.add(const UpdateOfflineMode(false));
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('env LANG=${Platform.environment['LANG']} '
        'platformLocale=${PlatformDispatcher.instance.locale} '
        'settingsLanguage=${settings.state.settingsLanguageCode} '
        'offline=${Settings.getValue<bool>(SettingsRepository.keyOfflineMode)} '
        'queueWhenOffline=${Settings.getValue<bool>(SettingsRepository.keyQueueErrorReportsWhenOffline)}');
    const phase = String.fromEnvironment('PHASE');
    _note('phase=$phase');
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('dialog-rect keys: send/queue logged with @rect');
    _note('home texts=${[for (final e in find.byType(Text).evaluate().take(12)) (e.widget as Text).data]}');

    BuildContext screenCtx() => tester.element(find.byType(MainWindowScreen).first);

    // 1. "Report an issue" online.
    unawaited(showAppReportDialog(screenCtx()));
    await _waitUntil(tester,
        () => find.byKey(const ValueKey('app-report-queue')).evaluate().isNotEmpty,
        timeout: const Duration(seconds: 30), throwOnTimeout: false);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('[online] dialogs=${find.byType(AppReportDialog).evaluate().length} '
        'queue="${_keyText('app-report-queue')}" send="${_keyText('app-report-send')}"');
    _note('[online] texts=${_dialogTexts(AppReportDialog)}');
    await _xMove(tester, const Offset(1260, 780));
    await _shot(tester, '${phase}_app_report_online');
    await _closeAppReport(tester);

    // 2. The same with offline mode ON.
    settings.add(const UpdateOfflineMode(true));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('[offline] offline=${Settings.getValue<bool>(SettingsRepository.keyOfflineMode)}');
    unawaited(showAppReportDialog(screenCtx()));
    await _waitUntil(tester,
        () => find.byType(AppReportDialog).evaluate().isNotEmpty,
        timeout: const Duration(seconds: 30), throwOnTimeout: false);
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('[offline] dialogs=${find.byType(AppReportDialog).evaluate().length} '
        'queue="${_keyText('app-report-queue')}" send="${_keyText('app-report-send')}"');
    _note('[offline] texts=${_dialogTexts(AppReportDialog)}');
    await _shot(tester, '${phase}_app_report_offline');
    await _closeAppReport(tester);

    // 3. Book error report in offline mode (book 6037, ToratEmet -> target Otzaria).
    final opened = await tester
        .state<MainWindowScreenState>(find.byType(MainWindowScreen).first)
        .handleInternalDeepLink('otzaria://open/book/6037?index=3');
    _note('[book] deep link handled=$opened');
    await _waitUntil(tester, () {
      for (final e in find.byType(TextBookViewerBloc).evaluate()) {
        if (e.read<TextBookBloc>().state is TextBookLoaded) return true;
      }
      return false;
    }, timeout: const Duration(seconds: 60), throwOnTimeout: false);
    await _pumpFor(tester, const Duration(seconds: 3));
    final viewer = find.byType(TextBookViewerBloc).evaluate().first;
    final state = viewer.read<TextBookBloc>().state as TextBookLoaded;
    _note('[book] title=${state.book.title} lines=${state.content.length}');
    unawaited(ErrorReportHelper.showErrorReportDialog(
      context: viewer,
      selectedText: '',
      state: state,
      fontSize: state.fontSize,
      bookTitle: state.book.title,
      savedSelectedIndex: 3,
    ));
    await _waitUntil(tester,
        () => find.textContaining('Save for later').evaluate().isNotEmpty ||
            find.textContaining('Queue for').evaluate().isNotEmpty,
        timeout: const Duration(seconds: 30), throwOnTimeout: false);
    await _pumpFor(tester, const Duration(seconds: 2));
    final buttons = [
      for (final e in find.byType(Text).evaluate())
        if (RegExp(r'Save for later|Queue|Send directly|Save draft|Discard')
            .hasMatch((e.widget as Text).data ?? ''))
          '${(e.widget as Text).data} @${tester.getRect(find.byWidget(e.widget).first)}'
    ];
    _note('[book] buttons=$buttons');
    _note('[book] dialogs=${find.byType(Dialog).evaluate().length}');
    await _shot(tester, '${phase}_book_report_offline');

    settings.add(const UpdateOfflineMode(false));
    settings.add(const UpdateSettingsLanguageCode('he'));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('done');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
    exit(0);
  });
}
