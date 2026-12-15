DONE

# 7443 — real-app shots (tab hover thumbnail after window resize)

```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
arch x86_64 nproc 4
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
rustc 1.97.0 (2d8144b78 2026-07-07)
Ubuntu clang version 14.0.6
Native Ubuntu 24.04, WPE 2.48.7 + lunar libs as SHOTS.md; Xvfb 1920x1080 + openbox; he_IL.UTF-8; DPR 1
```
BEFORE = upstream/dev 1b20b6096; AFTER = local shots-after-7443 997c2ee9e = 1b20b6096 + cherry-pick of 00387bb94 (fix only, clean). Library v41-20261126162443 (+index). Window 1280x800 then windowManager.setSize(820x800).

## PNGs (qa-shots/7443-real b9a8f0764)
```
after_resized.png 820x800
after_revisited.png 820x800
after_wide.png 1280x800
before_resized.png 820x800
before_revisited.png 820x800
before_wide.png 1280x800
resized_before_after.png 728x280
```
resized_before_after.png = crop 360x280+430+0 of before_resized | 8px grey | after_resized. compare AE before/after: wide=0, revisited=0.

## [SHOTS] before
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
wide: hovering OTHER (בראשית) in the 1280x800 window tab at 1073,20 (2.5s) -> RawImage total=1 thumbnailRawImage(width=240.0)=1 present=true _TabThumbnailBody=1
wide:   thumbnail RawImage rect=L953 T80 R1193 B232 image=240x152
wide:   tooltip texts (new RichText with a tab title vs idle)={בראשית: 1} allBookTexts={בראשית: 2, שמות: 2} Tooltip widgets=32
pre-shot wide navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready wide window=1280x800 view=1280x800 dpr=1.0
window resized to 820x800 view=Size(820.0, 800.0)
after resize tab1 rect=L543 T0 R683 B40 active="שמות"
resized: hovering OTHER (בראשית) after resize to 820x800 tab at 613,20 (2.5s) -> RawImage total=1 thumbnailRawImage(width=240.0)=1 present=true _TabThumbnailBody=1
resized:   thumbnail RawImage rect=L493 T80 R733 B232 image=240x152
resized:   tooltip texts (new RichText with a tab title vs idle)={בראשית: 2} allBookTexts={בראשית: 3, שמות: 2} Tooltip widgets=47
pre-shot resized navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready resized window=820x800 view=820x800 dpr=1.0
revisited tab1 and back: active="שמות"
revisited: hovering OTHER (בראשית) after visiting it in the 820x800 window tab at 613,20 (2.5s) -> RawImage total=1 thumbnailRawImage(width=240.0)=1 present=true _TabThumbnailBody=1
revisited:   thumbnail RawImage rect=L493 T80 R733 B250 image=167x170
revisited:   tooltip texts (new RichText with a tab title vs idle)={בראשית: 1} allBookTexts={בראשית: 2, שמות: 2} Tooltip widgets=32
pre-shot revisited navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready revisited window=820x800 view=820x800 dpr=1.0
finished
15:48:55 watching /tmp/shots_before
15:53:50 captured wide wid=8388611 size=1280x800
15:54:00 captured resized wid=8388611 size=820x800
15:54:12 captured revisited wid=8388611 size=820x800
15:54:14 finished
```
## [SHOTS] after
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
wide: hovering OTHER (בראשית) in the 1280x800 window tab at 1073,20 (2.5s) -> RawImage total=1 thumbnailRawImage(width=240.0)=1 present=true _TabThumbnailBody=1
wide:   thumbnail RawImage rect=L953 T80 R1193 B232 image=240x152
wide:   tooltip texts (new RichText with a tab title vs idle)={בראשית: 1} allBookTexts={בראשית: 2, שמות: 2} Tooltip widgets=32
pre-shot wide navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready wide window=1280x800 view=1280x800 dpr=1.0
window resized to 820x800 view=Size(820.0, 800.0)
after resize tab1 rect=L543 T0 R683 B40 active="שמות"
resized: hovering OTHER (בראשית) after resize to 820x800 tab at 613,20 (2.5s) -> RawImage total=0 thumbnailRawImage(width=240.0)=0 present=false _TabThumbnailBody=1
resized:   tooltip texts (new RichText with a tab title vs idle)={בראשית: 2} allBookTexts={בראשית: 3, שמות: 2} Tooltip widgets=47
pre-shot resized navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready resized window=820x800 view=820x800 dpr=1.0
revisited tab1 and back: active="שמות"
revisited: hovering OTHER (בראשית) after visiting it in the 820x800 window tab at 613,20 (2.5s) -> RawImage total=1 thumbnailRawImage(width=240.0)=1 present=true _TabThumbnailBody=1
revisited:   thumbnail RawImage rect=L493 T80 R733 B250 image=167x170
revisited:   tooltip texts (new RichText with a tab title vs idle)={בראשית: 1} allBookTexts={בראשית: 2, שמות: 2} Tooltip widgets=32
pre-shot revisited navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready revisited window=820x800 view=820x800 dpr=1.0
finished
15:58:42 watching /tmp/shots_after
16:01:31 captured wide wid=8388611 size=1280x800
16:01:41 captured resized wid=8388611 size=820x800
16:01:54 captured revisited wid=8388611 size=820x800
16:01:55 finished
```
## Test file (local only, integration_test/shots_7443_test.dart; derived from the 6753 shots test)
```dart
// Local-only helper for the #7443 screenshots (never committed).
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

  testWidgets('tab thumbnail after window resize (#7443) $_phase', timeout: Timeout.none, (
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

    await hover('wide', r1, 'OTHER (${t1.title}) in the 1280x800 window');
    await gesture.moveTo(rest);
    await _pumpFor(tester, const Duration(seconds: 1));
    await windowManager.setSize(const Size(820, 800));
    await _pumpFor(tester, const Duration(seconds: 4));
    final ws = await windowManager.getSize();
    _note('window resized to ${ws.width.round()}x${ws.height.round()} view=${tester.view.physicalSize}');
    final r1b = stripRectOf(t1);
    if (r1b == null) _abort('tab1 rect after resize not found', 8);
    _note('after resize tab1 rect=${_r(r1b)} active="${tabs.state.tabs[tabs.state.currentTabIndex].title}"');
    await hover('resized', r1b, 'OTHER (${t1.title}) after resize to 820x800');
    await gesture.moveTo(rest);
    await _pumpFor(tester, const Duration(seconds: 1));
    tabs.add(const SetCurrentTab(0));
    await _pumpFor(tester, const Duration(seconds: 3));
    tabs.add(const SetCurrentTab(1));
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('revisited tab1 and back: active="${tabs.state.tabs[tabs.state.currentTabIndex].title}"');
    final r1c = stripRectOf(t1);
    if (r1c == null) _abort('tab1 rect after revisit not found', 9);
    await hover('revisited', r1c, 'OTHER (${t1.title}) after visiting it in the 820x800 window');
    await gesture.moveTo(rest);
    await _pumpFor(tester, const Duration(seconds: 1));
    await gesture.removePointer();
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
