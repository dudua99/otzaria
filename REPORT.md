DONE

# Real-app screenshots for issue #6754 (attachments hint without the bytes equation)

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
arch=x86_64 nproc=4 uid=0 sudo-ok
Mem:              15           0           5           0           9          14
/dev/vda        252G   27G   43G  38% /
native build (no chroot), Ubuntu 24.04 + bookworm sonames for the WPE SDK (procedure of SHOTS.md section 1)
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
rustc 1.100.1 (20ddd0171 2026-11-25)
Ubuntu clang version 14.0.6
cmake version 3.28.3
WPE runtime SDK 2.48.7 (sha256 ca7e706c0ec2f66623fede2c369e3e13339448843e125f2ccd1553f4a3c4bcaf, release-URL fallback; api.github.com 403)
Extra libs in /opt/wpe-sdk/lib: libicu72 72.1-3ubuntu2, libavif15 0.11.1-1ubuntu2, libdav1d6 1.0.0-2 (lunar, old-releases; avif/dav1d are in pool/universe, not main), libjpeg.so.62 from libjpeg-turbo 2.1.5 -DWITH_SIMD=OFF
Xvfb :99 1920x1080x24 + openbox; fc-match: NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"; LANG/LC_ALL=he_IL.UTF-8 LANGUAGE=he; RUST_BACKTRACE unset
```

## Code
- BEFORE = upstream/dev e5a695d0cdb46439cf741de1d21928b116fd9dc9 ("פתיחת אתר שליחת טפסים").
- AFTER = BEFORE + cherry-picks of 3188ceafe and 2e4551388 = local branch shots6754-after 1f0bd6a31e00e9312c02b45e698905bea2d3ed08 (never pushed). Cherry-pick was clean.
- Note: the task named 16521c1fc as upstream/dev, but upstream/dev is now e5a695d0c, which is the actual parent of 3188ceafe (16521c1fc is an ancestor of it). BEFORE was therefore taken as e5a695d0c so that BEFORE/AFTER differ only by the PR commits.
- Library: SeforimLibrary v41-20261126162443, seforim-schema7.db (all sha256 verified) at /root/.local/share/otzaria/books/seforim.db. No search index (skipped by instruction).
- Window 1920x1080, DPR 1.0, light theme, Hebrew locale he_IL. Dialog opened via showAppReportDialog(context of MainWindowScreen), the same call MainWindowScreen._showAppReport makes.

## Hint text (Text widget containing 'MiB לקובץ')
- BEFORE: hint text: "עד 10 MiB לקובץ, ועד 20 MiB לכל הצרופות יחד (1 MiB = 1,048,576 בתים)."
- AFTER:  hint text: "עד 10 MiB לקובץ, ועד 20 MiB לכל הצרופות יחד."
- Hint global rect (logical = physical, DPR 1): l=624 t=671 w=672 h=16. Compare crop = images section + 10px padding: 692x164+614+565 from each shot, joined with +append (BEFORE left, AFTER right, 12px grey separator).
- Pixel diff of the two full screenshots (convert -compose difference -threshold 0 -trim): only a 154x12 box at +879+674, i.e. inside the hint line; the rest of the frame is identical.

## PNGs
```
6754-before.png PNG 1920x1080 1920x1080+0+0 8-bit sRGB 132074B 0.000u 0:00.000
6754-after.png PNG 1920x1080 1920x1080+0+0 8-bit sRGB 130061B 0.000u 0:00.000
6754-compare.png PNG 1396x164 1396x164+0+0 8-bit sRGB 12272B 0.000u 0:00.000
```

## [SHOTS] log BEFORE
```
paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
dark=false brightness=Brightness.light locale=he_IL dpr=1.0
nav hebrew labels found: {ספרייה, איתור, עיון, חיפוש, כלים, הגדרות}
nav english labels found: {}
hint widgets: 1
hint text: "עד 10 MiB לקובץ, ועד 20 MiB לכל הצרופות יחד (1 MiB = 1,048,576 בתים)."
hint rect logical: l=624.0 t=671.0 w=672.0 h=16.0
images section rect logical: l=624.0 t=575.0 w=672.0 h=144.0
dialog: AppReportDialog=1
nav hebrew labels found: {ספרייה, איתור, עיון, חיפוש, כלים, הגדרות}
nav english labels found: {}
noise: indexingTexts=[] progressIndicators=0 snackbars=0
ready report window=1920x1080
finished
```
watch.log BEFORE
```
13:42:18 watching /tmp/shots_before
13:42:56 captured report wid=8388611 size=1920x1080
13:42:57 finished
```
## [SHOTS] log AFTER
```
paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
dark=false brightness=Brightness.light locale=he_IL dpr=1.0
nav hebrew labels found: {ספרייה, איתור, עיון, חיפוש, כלים, הגדרות}
nav english labels found: {}
hint widgets: 1
hint text: "עד 10 MiB לקובץ, ועד 20 MiB לכל הצרופות יחד."
hint rect logical: l=624.0 t=671.0 w=672.0 h=16.0
images section rect logical: l=624.0 t=575.0 w=672.0 h=144.0
dialog: AppReportDialog=1
nav hebrew labels found: {ספרייה, איתור, עיון, חיפוש, כלים, הגדרות}
nav english labels found: {}
noise: indexingTexts=[] progressIndicators=0 snackbars=0
ready report window=1920x1080
finished
```
watch.log AFTER
```
13:40:39 watching /tmp/shots_after
13:42:12 captured report wid=8388611 size=1920x1080
13:42:13 finished
```

## Not as planned
- First BEFORE run (fresh profile, no index) showed the 'אינדוקס ספרים' indexing toast (logged: indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס]); keyAutoUpdateIndex=false is set by the test but the first run had already started initial indexing. The AFTER run and a re-run of BEFORE had indexingTexts=[] — the published BEFORE is the re-run. First-run log:
```
paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
dark=false brightness=Brightness.light locale=he_IL dpr=1.0
nav hebrew labels found: {ספרייה, איתור, עיון, חיפוש, כלים, הגדרות}
nav english labels found: {}
hint widgets: 1
hint text: "עד 10 MiB לקובץ, ועד 20 MiB לכל הצרופות יחד (1 MiB = 1,048,576 בתים)."
hint rect logical: l=624.0 t=671.0 w=672.0 h=16.0
images section rect logical: l=624.0 t=575.0 w=672.0 h=144.0
dialog: AppReportDialog=1
nav hebrew labels found: {ספרייה, איתור, עיון, חיפוש, כלים, הגדרות}
nav english labels found: {}
noise: indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=0 snackbars=0
ready report window=1920x1080
finished
```
- prepare_native_build_dependencies.py wrote a CMakeCache without CMAKE_INSTALL_PREFIX; added CMAKE_INSTALL_PREFIX:PATH=<worktree>/build/linux/x64/debug/bundle before the first build. The build then worked on the first try (also fetched sentry-native via git).
- At teardown the log shows 'BLoC error in IndexingBloc: Bad state: Cannot add new events after calling close' (indexing still running when the test closed the app; first run only). Not related to the change.

## Test file (integration_test/shots_6754_test.dart, local only)
```dart
// Local-only helper for the #6754 screenshots (never committed).
// Opens the app-report dialog in the real app; shot_watch.sh captures the window.
// Run: flutter test integration_test/shots_6754_test.dart -d linux --dart-define=SHOTS_DIR=<dir>

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/app_report/view/app_report_dialog.dart';
import 'package:otzaria/app_report/view/widgets/app_report_images_section.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/view/main_window_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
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
  await _pumpFor(tester, const Duration(seconds: 3));
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

List<String> _texts() => [
  for (final e in find.byType(Text).evaluate())
    ((e.widget as Text).data ?? (e.widget as Text).textSpan?.toPlainText() ?? ''),
];

void _logNoise() {
  final all = _texts();
  final idx = all.where((t) => t.contains('אינדוקס')).toList();
  final prog = find.byType(ProgressIndicator).evaluate().length;
  final snack = find.byType(SnackBar).evaluate().length;
  _note('noise: indexingTexts=$idx progressIndicators=$prog snackbars=$snack');
}

void _logNav() {
  const he = ['ספרייה', 'ספריה', 'חיפוש', 'עיון', 'לימוד', 'כלים', 'הגדרות', 'איתור'];
  const en = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];
  final scope = find.byType(MainWindowScreen);
  final all = <String>[
    for (final e in find
        .descendant(of: scope, matching: find.byType(Text))
        .evaluate())
      ((e.widget as Text).data ?? ''),
  ];
  _note('nav hebrew labels found: ${all.where(he.contains).toSet()}');
  _note('nav english labels found: ${all.where(en.contains).toSet()}');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('app report attachments hint (#6754)', timeout: Timeout.none, (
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
    final home = Platform.environment['HOME'];
    _note(
      'paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath',
    );
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    await _waitUntil(
      tester,
      () => find.byType(MainWindowScreen).evaluate().isNotEmpty,
    );
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    final ctxApp = tester.element(find.byType(MainWindowScreen));
    final settings = ctxApp.read<SettingsBloc>();
    settings.add(const UpdateFollowSystemTheme(false));
    settings.add(const UpdateDarkMode(false));
    await windowManager.setSize(const Size(1920, 1080));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 3));
    _note(
      'dark=${settings.state.isDarkMode} brightness=${Theme.of(ctxApp).brightness} '
      'locale=${Localizations.maybeLocaleOf(ctxApp)} dpr=${View.of(ctxApp).devicePixelRatio}',
    );
    _logNav();

    // Opened exactly as the app opens it (MainWindowScreen._showAppReport).
    // ignore: unawaited_futures
    showAppReportDialog(ctxApp);
    await _waitUntil(
      tester,
      () => find.byType(AppReportImagesSection).evaluate().isNotEmpty,
      timeout: const Duration(seconds: 60),
    );
    await _pumpFor(tester, const Duration(seconds: 3));
    final hint = find.byWidgetPredicate(
      (w) => w is Text && (w.data ?? '').contains('MiB לקובץ'),
    );
    _note('hint widgets: ${hint.evaluate().length}');
    if (hint.evaluate().isNotEmpty) {
      await Scrollable.ensureVisible(
        hint.evaluate().first,
        alignment: 0.5,
      );
      await _pumpFor(tester, const Duration(seconds: 2));
      final t = hint.evaluate().first.widget as Text;
      _note('hint text: "${t.data}"');
      final rect = tester.getRect(hint.first);
      _note(
        'hint rect logical: l=${rect.left.toStringAsFixed(1)} t=${rect.top.toStringAsFixed(1)} '
        'w=${rect.width.toStringAsFixed(1)} h=${rect.height.toStringAsFixed(1)}',
      );
      final sec = tester.getRect(find.byType(AppReportImagesSection).first);
      _note(
        'images section rect logical: l=${sec.left.toStringAsFixed(1)} t=${sec.top.toStringAsFixed(1)} '
        'w=${sec.width.toStringAsFixed(1)} h=${sec.height.toStringAsFixed(1)}',
      );
    }
    _note('dialog: AppReportDialog=${find.byType(AppReportDialog).evaluate().length}');
    _logNav();
    _logNoise();
    await _shot(tester, 'report');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
