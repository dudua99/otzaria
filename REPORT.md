DONE

# Real-app screenshots for issue #6753 — tab hover thumbnail on the ACTIVE tab — Linux

Captured from the real Otzaria Linux desktop binary (`flutter test integration_test/shots_6753_test.dart -d linux`, GTK runner on Xvfb :99 + openbox), window captured with ImageMagick `import -window` by shot_watch.sh. No widget-test rendering. Hover = a real mouse pointer (TestGesture, PointerDeviceKind.mouse) moved onto the tab's center, then 2.5 s of pumped frames before the capture.

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
VERSION="24.04.5 LTS (Noble Numbat)"
arch: x86_64  nproc: 4  uid: 0  sudo: ok
               total        used        free      shared  buff/cache   available
Mem:              15           3           4           0           8          12
/dev/vda        252G   29G   41G  42% /
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
Framework • revision ae9b586f34 (3 weeks ago) • 2026-11-18 17:01:07 -0800
Engine • hash 51379e6df48ea8ee7205623b90fe66491cad8df3 (revision 4d35714800) (18 days ago) • 2026-11-18 01:50:07.000Z
Tools • Dart 3.14.0 • DevTools 2.61.0
rustc 1.100.1 (20ddd0171 2026-11-25)
cargo 1.100.1 (3acc79c0c 2026-11-05)
Ubuntu clang version 14.0.6
NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
Build host: NATIVE Ubuntu 24.04 (no chroot/docker); WPE SDK bookworm sonames supplied as in SHOTS.md
WPE runtime SDK 2.48.7 x86_64 (sha256 ca7e706c…4bcaf verified; api.github.com 403 -> release-URL fallback) in /opt/wpe-sdk
Extra libs in /opt/wpe-sdk/lib: libicu72 72.1-3ubuntu2 (lunar main), libavif15 0.11.1-1ubuntu2 + libdav1d6 1.0.0-2 (lunar universe), libjpeg.so.62 (libjpeg-turbo 2.1.5, -DWITH_SIMD=OFF); apt: libwoff1 libgstreamer-plugins-bad1.0-0 libgav1-1 libyuv0
Locale: he_IL.UTF-8 generated; Xvfb/openbox/flutter run with LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
RUST_BACKTRACE / RUST_LIB_BACKTRACE unset for the runs
```

## Code
- BEFORE = upstream/dev `5bebde0726cd09e6b9a7698b39dc20d9dff643aa` (Otzaria/otzaria dev: "Merge pull request #6700 …")
- AFTER = local branch `shots-after-6753` `fecedd1c460532e1073eea4c07ecdb0fc28ce56d` = 5bebde072 + clean cherry-picks (no conflicts) of 97a842595 (test only) -> 51e80045f, 69dfe4f94 (fix) -> fecedd1c4 (never pushed)
- Same Flutter 3.50.1, same library, same window 1280x800 at (0,0), DPR 1.0 (view 1280x800 physical), light theme.

## Library
- SeforimLibrary `v41-20261126162443`. DB parts sha256 9ab3a8f4…/ae0cd413… verified, whole f768b8f8… verified -> `/root/.local/share/otzaria/books/seforim.db`.
- Search index parts 7420c6d0…/bcaaf635… verified, whole 2f5dbbec… verified -> `/root/.local/share/otzaria/index/` (53 files). `library_loaded.marker` touched.
- Guard: `AppPaths.getLibraryPath()` == `/root/.local/share/otzaria/books` (portable=false) — passed in both phases. 8270 text books.

## Hebrew UI / clean screen
- Test sets `keySettingsLanguage`='he' (+ `UpdateSettingsLanguageCode('he')`), auto-index off, tour skipped, DEBUG banner off. Logged `platformLocale=he settingsLanguage=he autoIndex=false`.
- Before every shot: nav rail he={ספרייה, איתור, עיון, חיפוש, כלים, הגדרות all >=1}, en={all 0}, hebrewUi=true, indexingTexts=[], progressIndicators=0, snackbars=0, dialogs=0. No FLUTTER ERROR lines in either run.

## What was captured
Two book tabs: tab 1 "בראשית" (visited, inactive), tab 2 "שמות" (active, currentTabIndex=1). Tab rects in the top strip (RTL): בראשית L1003 T0 R1143 B40, שמות L863 T0 R1003 B40.

| file | phase | hovered tab | thumbnail RawImage (width 240) in the tooltip overlay | tooltip |
|---|---|---|---|---|
| hover_active_before.png | BEFORE | ACTIVE שמות | present (1, rect L813 T80 R1053 B232, image 240x152) | thumbnail tooltip with title "שמות" |
| hover_active_after.png | AFTER | ACTIVE שמות | absent (RawImage total=0, _TabThumbnailBody=0) | none: title "שמות" not truncated and equals the full name, so the plain title tooltip is not shown either |
| hover_other_before.png | BEFORE | OTHER בראשית | present (1, rect L953 T80 R1193 B232, image 240x152) | thumbnail tooltip with title "בראשית" |
| hover_other_after.png | AFTER | OTHER בראשית | present (1, rect L953 T80 R1193 B232, image 240x152) | thumbnail tooltip with title "בראשית" |

- hover_other_before.png and hover_other_after.png are byte-identical (cmp), i.e. the inactive-tab thumbnail is unchanged by the fix.

## PNGs (branch qa-shots/6753-real, commit 2d679f6ae0b919aea7a3d3b489bd5f95a6a8eade, at root)
```
hover_active_after.png 1280x800 141617B
hover_active_before.png 1280x800 159450B
hover_active_before_after.png 888x270 32134B
hover_other_after.png 1280x800 157242B
hover_other_before.png 1280x800 157242B
```
- `hover_active_before_after.png`: crop 440x270+740+0 (tab strip around both tabs + the tooltip area; window coords = image coords) of hover_active_before (left) | 8px grey divider | hover_active_after (right). `compare -metric AE` between the two crops: 21935 px differ.

## [SHOTS] log — BEFORE
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
blocs ok
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; open=0 dark=false
text books in library: 8270
book "בראשית" matches=1 chosen categories=null
book "שמות" matches=1 chosen categories=null
tab1 loaded: title="בראשית" state=TextBookLoaded
tabs open=2 titles=[בראשית, שמות] currentTabIndex=1 active="שמות" screen=Screen.reading
TabThumbnailScope widgets=2 tab1 "בראשית" rect=L1003 T0 R1143 B40 tab2 "שמות" (active) rect=L863 T0 R1003 B40
idle (mouse at 640,600): RawImage=0 bookTexts={בראשית: 1, שמות: 2}
hover_active: hovering ACTIVE (שמות) tab at 933,20 (2.5s) -> RawImage total=1 thumbnailRawImage(width=240.0)=1 present=true _TabThumbnailBody=1
hover_active:   thumbnail RawImage rect=L813 T80 R1053 B232 image=240x152
hover_active:   tooltip texts (new RichText with a tab title vs idle)={שמות: 1} allBookTexts={בראשית: 1, שמות: 3} Tooltip widgets=31
pre-shot hover_active navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready hover_active window=1280x800 view=1280x800 dpr=1.0
hover_other: hovering OTHER visited (בראשית) tab at 1073,20 (2.5s) -> RawImage total=1 thumbnailRawImage(width=240.0)=1 present=true _TabThumbnailBody=1
hover_other:   thumbnail RawImage rect=L953 T80 R1193 B232 image=240x152
hover_other:   tooltip texts (new RichText with a tab title vs idle)={בראשית: 1} allBookTexts={בראשית: 2, שמות: 2} Tooltip widgets=31
pre-shot hover_other navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready hover_other window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log (before):
```
22:23:31 watching /home/user/shots_before
22:25:55 captured hover_active wid=8388611 size=1280x800
22:26:00 captured hover_other wid=8388611 size=1280x800
22:26:02 finished
```

## [SHOTS] log — AFTER
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
blocs ok
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; open=0 dark=false
text books in library: 8270
book "בראשית" matches=1 chosen categories=null
book "שמות" matches=1 chosen categories=null
tab1 loaded: title="בראשית" state=TextBookLoaded
tabs open=2 titles=[בראשית, שמות] currentTabIndex=1 active="שמות" screen=Screen.reading
TabThumbnailScope widgets=2 tab1 "בראשית" rect=L1003 T0 R1143 B40 tab2 "שמות" (active) rect=L863 T0 R1003 B40
idle (mouse at 640,600): RawImage=0 bookTexts={בראשית: 1, שמות: 2}
hover_active: hovering ACTIVE (שמות) tab at 933,20 (2.5s) -> RawImage total=0 thumbnailRawImage(width=240.0)=0 present=false _TabThumbnailBody=0
hover_active:   tooltip texts (new RichText with a tab title vs idle)={} allBookTexts={בראשית: 1, שמות: 2} Tooltip widgets=31
pre-shot hover_active navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready hover_active window=1280x800 view=1280x800 dpr=1.0
hover_other: hovering OTHER visited (בראשית) tab at 1073,20 (2.5s) -> RawImage total=1 thumbnailRawImage(width=240.0)=1 present=true _TabThumbnailBody=1
hover_other:   thumbnail RawImage rect=L953 T80 R1193 B232 image=240x152
hover_other:   tooltip texts (new RichText with a tab title vs idle)={בראשית: 1} allBookTexts={בראשית: 2, שמות: 2} Tooltip widgets=31
pre-shot hover_other navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready hover_other window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log (after):
```
22:26:08 watching /home/user/shots_after
22:28:31 captured hover_active wid=8388611 size=1280x800
22:28:36 captured hover_other wid=8388611 size=1280x800
22:28:38 finished
```

## What did not go as planned
1. Fresh machine: apt packages, WPE SDK + bookworm sonames, library and index had to be installed from scratch (all as in SHOTS.md / the #6660 report; no new problems). The WPE API download was 403, the release-URL fallback worked.
2. `prepare_native_build_dependencies.py` wrote a CMakeCache without any CMAKE_INSTALL_PREFIX line; appended `CMAKE_INSTALL_PREFIX:PATH=<repo>/build/linux/x64/debug/bundle` before the first build. The pre-build `flutter build linux --debug` ended with "File modified during build" but produced the bundle; `flutter test -d linux` rebuilt fine.
3. Each phase ran once; both passed on the first try.

## Test file used (local only, integration_test/shots_6753_test.dart)
```dart
// Local-only helper for the #6753 screenshots (never committed).
// Drives the real Otzaria Linux app: two book tabs, real mouse hover on the
// active and on the other tab; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_6753_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/windowing/tab_drag_preview.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/navigation/view/tab_thumbnail_tooltip.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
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
  return heOk && !enAny && busy.isEmpty && prog == 0 && snacks == 0 && dialogs == 0;
}

/// Captures without extra pumping (the hover state must stay as it is).
Future<void> _shot(WidgetTester tester, String name) async {
  var ok = _uiCheck('pre-shot $name');
  if (!ok) {
    final until = DateTime.now().add(const Duration(minutes: 2));
    while (!ok && DateTime.now().isBefore(until)) {
      await _pumpFor(tester, const Duration(seconds: 2));
      ok = _uiCheck('pre-shot $name (waiting)');
    }
  }
  if (!ok) _abort('UI not clean before shot $name', 5);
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

String _r(Rect r) =>
    'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}';

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

Future<void> _closeMenus(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(milliseconds: 400));
  }
}

Map<String, int> _bookTexts(List<String> titles) {
  final m = <String, int>{};
  for (final e in find.byType(RichText).evaluate()) {
    final t = (e.widget as RichText).text.toPlainText().trim();
    if (t.isEmpty || t.length > 80) continue;
    if (titles.any(t.contains)) m[t] = (m[t] ?? 0) + 1;
  }
  return m;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('tab thumbnail on active tab (#6753) $_phase', timeout: Timeout.none, (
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
    final idxPath = await AppPaths.getIndexPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note(
      'phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath index=$idxPath',
    );
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    _note('blocs ok');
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
    _note(
      'env LANG=${Platform.environment['LANG']} LC_ALL=${Platform.environment['LC_ALL']} '
      'LANGUAGE=${Platform.environment['LANGUAGE']} platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${settings.state.settingsLanguageCode} '
      'autoIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)}',
    );
    _uiCheck('$_phase/startup');
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('tabs closed; open=${tabs.state.tabs.length} dark=${settings.state.isDarkMode}');

    final library = await DataRepository.instance.library;
    final texts = library.getAllBooks().whereType<TextBook>().toList();
    _note('text books in library: ${texts.length}');
    TextBook pick(String title) {
      final m = texts.where((b) => b.title == title).toList();
      if (m.isEmpty) _abort('book $title not found', 4);
      _note('book "$title" matches=${m.length} chosen categories=${m.first.heCategories}');
      return m.first;
    }

    final b1 = pick('בראשית');
    final b2 = pick('שמות');
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    final t1 = TextBookTab(book: b1, index: 0);
    tabs.add(AddTab(t1));
    await _waitUntil(
      tester,
      () => t1.bloc.state is TextBookLoaded,
      timeout: const Duration(minutes: 2),
    );
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 4));
    _note('tab1 loaded: title="${t1.title}" state=${t1.bloc.state.runtimeType}');
    final t2 = TextBookTab(book: b2, index: 0);
    tabs.add(AddTab(t2));
    await _waitUntil(
      tester,
      () => t2.bloc.state is TextBookLoaded,
      timeout: const Duration(minutes: 2),
    );
    await _pumpFor(tester, const Duration(seconds: 4));
    final st = tabs.state;
    _note(
      'tabs open=${st.tabs.length} titles=${st.tabs.map((t) => t.title).toList()} '
      'currentTabIndex=${st.currentTabIndex} active="${st.tabs[st.currentTabIndex].title}" '
      'screen=${ctx.read<NavigationBloc>().state.currentScreen}',
    );
    if (st.tabs.length != 2 || st.currentTabIndex != 1) {
      _abort('unexpected tab state', 6);
    }
    final titles = [t1.title, t2.title];

    Rect? stripRectOf(Object tab) {
      for (final e in find.byType(TabThumbnailScope).evaluate()) {
        if (identical((e.widget as TabThumbnailScope).tab, tab)) {
          return _rectOf(e);
        }
      }
      return null;
    }

    final scopes = find.byType(TabThumbnailScope).evaluate().length;
    final r1 = stripRectOf(t1);
    final r2 = stripRectOf(t2);
    _note(
      'TabThumbnailScope widgets=$scopes tab1 "${t1.title}" rect=${r1 == null ? '-' : _r(r1)} '
      'tab2 "${t2.title}" (active) rect=${r2 == null ? '-' : _r(r2)}',
    );
    if (r1 == null || r2 == null) _abort('tab rects not found', 7);

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    final rest = Offset(640, 600);
    await gesture.addPointer(location: rest);
    await _pumpFor(tester, const Duration(seconds: 2));
    final baseTexts = _bookTexts(titles);
    final baseRaw = find.byType(RawImage).evaluate().length;
    _note('idle (mouse at ${rest.dx.round()},${rest.dy.round()}): RawImage=$baseRaw bookTexts=$baseTexts');

    Future<void> hover(String name, Rect r, String which) async {
      await gesture.moveTo(rest);
      await _pumpFor(tester, const Duration(seconds: 2));
      final c = r.center;
      await gesture.moveTo(c);
      await _pumpFor(tester, const Duration(milliseconds: 2500));
      final raws = find.byType(RawImage).evaluate().toList();
      final thumbs = [
        for (final e in raws)
          if ((e.widget as RawImage).width == kMiniPreviewWidth) e,
      ];
      final bodies = find.byWidgetPredicate(
        (w) => w.runtimeType.toString() == '_TabThumbnailBody',
      ).evaluate().length;
      final tooltips = find.byType(Tooltip).evaluate().length;
      final now = _bookTexts(titles);
      final extra = <String, int>{
        for (final k in now.keys)
          if ((now[k] ?? 0) > (baseTexts[k] ?? 0)) k: now[k]! - (baseTexts[k] ?? 0),
      };
      _note(
        '$name: hovering $which tab at ${c.dx.round()},${c.dy.round()} (2.5s) -> '
        'RawImage total=${raws.length} thumbnailRawImage(width=$kMiniPreviewWidth)=${thumbs.length} '
        'present=${thumbs.isNotEmpty} _TabThumbnailBody=$bodies',
      );
      for (final e in thumbs) {
        final img = (e.widget as RawImage).image;
        final rr = _rectOf(e);
        _note(
          '$name:   thumbnail RawImage rect=${rr == null ? '-' : _r(rr)} '
          'image=${img == null ? 'null' : '${img.width}x${img.height}'}',
        );
      }
      _note(
        '$name:   tooltip texts (new RichText with a tab title vs idle)=$extra '
        'allBookTexts=$now Tooltip widgets=$tooltips',
      );
      await _shot(tester, name);
    }

    await hover('hover_active', r2, 'ACTIVE (${t2.title})');
    await hover('hover_other', r1, 'OTHER visited (${t1.title})');
    await gesture.moveTo(rest);
    await _pumpFor(tester, const Duration(seconds: 1));
    await gesture.removePointer();
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
