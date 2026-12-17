// Local-only helper for the #7673 plugin install dialog screenshots (never committed).
// Drives the real Otzaria Linux app: builds a real .otzplugin from
// docs/plugin-sdk/examples/design-gallery, dispatches InstallPluginRequested
// (user initiated) and captures the PluginInstallScreen dialog.
// Run: flutter test integration_test/shots_7673c_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after> --dart-define=ARCHIVE=<path>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/bloc/plugin_system_event.dart';
import 'package:otzaria/plugins/services/plugin_installer_service.dart';
import 'package:otzaria/plugins/view/plugin_install_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _archive = String.fromEnvironment('ARCHIVE');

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

bool _uiCheck(String label, {int expectDialogs = 0}) {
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
  return heOk && !enAny && busy.isEmpty && snacks == 0 &&
      dialogs == expectDialogs;
}

String _r(Rect r) =>
    'L${r.left.toStringAsFixed(1)} T${r.top.toStringAsFixed(1)} R${r.right.toStringAsFixed(1)} B${r.bottom.toStringAsFixed(1)}';

Rect? _rectOfEl(Element e) {
  final ro = e.renderObject;
  if (ro is! RenderBox || !ro.hasSize || !ro.attached) return null;
  return ro.localToGlobal(Offset.zero) & ro.size;
}

final _screen = find.byType(PluginInstallScreen);

Rect? _dialogRect(Size win) {
  // The dialog card: the outermost Material above the title that is smaller
  // than the window (the Dialog widget itself spans the whole window).
  final title = find.descendant(
    of: _screen,
    matching: find.textContaining('התקנת תוסף:', findRichText: true),
  );
  if (title.evaluate().isEmpty) return null;
  Rect? best;
  for (final m in find
      .ancestor(of: title.first, matching: find.byType(Material))
      .evaluate()) {
    final r = _rectOfEl(m);
    if (r == null) continue;
    if (r.width < win.width - 1 && r.height < win.height - 1) {
      if (best == null || r.width * r.height > best.width * best.height) {
        best = r;
      }
    }
  }
  return best;
}

void _logDialog(String name, Size win) {
  final texts = <String>[];
  for (final e in find
      .descendant(of: _screen, matching: find.byType(RichText))
      .evaluate()) {
    final t = (e.widget as RichText).text.toPlainText().trim();
    if (t.isEmpty || t.length == 1 && t.codeUnitAt(0) > 0xE000) continue;
    texts.add(t.replaceAll('\n', ' / '));
  }
  _note('$name dialog texts(${texts.length})=$texts');
  String has(String s) {
    final f = find.descendant(
      of: _screen,
      matching: find.textContaining(s, findRichText: true),
    );
    final els = f.evaluate().toList();
    if (els.isEmpty) return 'absent';
    final r = _rectOfEl(els.first);
    final onScreen = r != null &&
        r.top >= 0 &&
        r.bottom <= win.height &&
        r.left >= 0 &&
        r.right <= win.width;
    return 'count=${els.length} rect=${r == null ? '?' : _r(r)} '
        'insideWindow=$onScreen';
  }

  _note('$name title "התקנת תוסף: גלריית עיצוב" ${has('התקנת תוסף: גלריית עיצוב')}');
  _note('$name "מחבר:" ${has('מחבר:')}');
  _note('$name "מפתח:" ${has('מפתח:')}');
  _note('$name "לתשומת ליבכם!" ${has('לתשומת ליבכם!')}');
  _note('$name "אינם חלק רשמי" ${has('אינם חלק רשמי')}');
  _note('$name "דיווח על תקלות ופנייה למפתח" ${has('דיווח על תקלות ופנייה למפתח')}');
  _note('$name homepage url ${has('https://github.com/Otzaria/otzaria/tree/dev/docs/plugin-sdk/examples/design-gallery')}');
  _note('$name "המפתח לא ציין כתובת לפנייה" ${has('המפתח לא ציין כתובת לפנייה')}');
  _note('$name buttons ביטול=${find.text('ביטול').evaluate().length} התקן=${find.text('התקן').evaluate().length}');
  final scrollables = find
      .descendant(of: _screen, matching: find.byType(Scrollable))
      .evaluate()
      .map((e) {
    final p = (e as StatefulElement).state as ScrollableState;
    final pos = p.position;
    return 'pixels=${pos.pixels.toStringAsFixed(0)} max=${pos.hasContentDimensions ? pos.maxScrollExtent.toStringAsFixed(0) : '?'} viewport=${pos.hasViewportDimension ? pos.viewportDimension.toStringAsFixed(0) : '?'}';
  }).toList();
  _note('$name scrollables=$scrollables');
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(milliseconds: 1200));
  final ok = _uiCheck('pre-shot $name', expectDialogs: 1);
  final size = await windowManager.getSize();
  final dpr = tester.view.devicePixelRatio;
  final view = tester.view.physicalSize;
  _logDialog(name, Size(view.width / dpr, view.height / dpr));
  final d = _dialogRect(Size(view.width / dpr, view.height / dpr));
  _note('$name errorWidgets=${find.byType(ErrorWidget).evaluate().length}');
  _note('$name dialogRect=${d == null ? 'none' : _r(d)} ok=$ok');
  if (d != null) {
    File('$_dir/crop_$name.txt').writeAsStringSync(
      '${(d.width * dpr).round()}x${(d.height * dpr).round()}+${(d.left * dpr).round()}+${(d.top * dpr).round()}',
    );
  }
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'view=${view.width.round()}x${view.height.round()} dpr=$dpr '
    'brightness=${Theme.of(tester.element(_screen)).brightness}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(),
      timeout: const Duration(seconds: 90));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('plugin install dialog (#7673) $_phase',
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
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase paths portable=${AppPaths.isPortable} lib=$libPath archive=$_archive exists=${File(_archive).existsSync()}');
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    final plugins = ctx.read<PluginSystemBloc>();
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
    _note('env LANG=${Platform.environment['LANG']} platformLocale=${PlatformDispatcher.instance.locale} settingsLanguage=${settings.state.settingsLanguageCode} platform=$defaultTargetPlatform');
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1400, 900));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 3));
    _uiCheck('$_phase/startup');
    _note('pluginState=${plugins.state.runtimeType}');
    plugins.stream.listen((s) => _note('pluginState -> ${s.runtimeType}'));
    try {
      final info = await PluginInstallerService().prepareInstall(_archive);
      _note('diag prepareInstall ok id=${info.manifest.id} prev=${info.previousVersion}');
      await PluginInstallerService().cancelInstall(info.tempDirPath);
    } catch (e, st) {
      _note('diag prepareInstall FAILED: $e\n$st');
    }

    Future<void> openDialog(String name) async {
      plugins.add(InstallPluginRequested(_archive, isUserInitiated: true));
      final ok = await _waitUntil(
        tester,
        () => _screen.evaluate().isNotEmpty,
        timeout: const Duration(seconds: 60),
        throwOnTimeout: false,
      );
      _note('$name dialog opened=$ok pluginState=${plugins.state.runtimeType}');
      if (!ok) {
        final texts = [
          for (final e in find.byType(RichText).evaluate())
            (e.widget as RichText).text.toPlainText().trim(),
        ].where((t) => t.isNotEmpty).toList();
        _note('$name visible texts=$texts');
        _abort('install dialog did not open', 4);
      }
      await _pumpFor(tester, const Duration(seconds: 2));
    }

    Future<void> closeDialog(String name) async {
      await tester.tap(find.descendant(of: _screen, matching: find.text('ביטול')).first);
      await _waitUntil(tester, () => _screen.evaluate().isEmpty,
          timeout: const Duration(seconds: 30));
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('$name closed with ביטול; dialogs=${find.byType(Dialog).evaluate().length} pluginState=${plugins.state.runtimeType}');
    }

    Future<void> state(String name, ThemeMode mode, Size win) async {
      settings.add(UpdateThemeMode(mode));
      await windowManager.setSize(win);
      await windowManager.setPosition(Offset.zero);
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('$name requested window=${win.width.round()}x${win.height.round()} theme=$mode');
      await openDialog(name);
      await _shot(tester, name);
      await closeDialog(name);
    }

    await state('install_light_wide', ThemeMode.light, const Size(1400, 900));
    await state('install_dark_wide', ThemeMode.dark, const Size(1400, 900));
    await state('install_light_narrow', ThemeMode.light, const Size(600, 900));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
