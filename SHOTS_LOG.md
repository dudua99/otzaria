# 7417p — real-app shots log (Linux Xvfb, Flutter 3.50.1, WPE 2.48.7 + lunar libs, he_IL.UTF-8, library v41-20261126162443 + index, 1280x800 DPR 1)

BEFORE = PR head 648357251, AFTER = 65e36b399 (both on the PR base 77c9108aa). Branch qa-shots/7417p-real @ 4a08acae0d8cad64f86198db52b5c85ae88e497c

## before
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
blocs ok
tour visible: 1
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; open=0 dark=false
text books in library: 8270
book "בראשית" matches=1 chosen categories=null
book "שמות" matches=1 chosen categories=null
tab1 loaded: title="בראשית" state=TextBookLoaded
tabs open=2 titles=[בראשית, שמות] currentTabIndex=1 active="שמות" screen=Screen.reading
TabThumbnailScope widgets=2 tab1 "בראשית" rect=L1003 T0 R1143 B40 tab2 "שמות" (active) rect=L863 T0 R1003 B40
idle (mouse at 640,600): currentTabIndex=1 active="שמות" readingArea page=1.0 (0=בראשית, 1=שמות) thumbnail=none tabs=[בראשית, שמות]
tab_hover (mouse on tab "בראשית" Offset(1073.0, 20.0)): currentTabIndex=1 active="שמות" readingArea page=1.0 (0=בראשית, 1=שמות) thumbnail=L937 T44 R1209 B240 tabs=[בראשית, שמות]
pre-shot tab_hover navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready tab_hover window=1280x800 view=1280x800 dpr=1.0
thumb_hover (mouse on thumbnail Offset(1073.0, 142.0)): currentTabIndex=1 active="שמות" readingArea page=1.0 (0=בראשית, 1=שמות) thumbnail=L937 T44 R1209 B240 tabs=[בראשית, שמות]
pre-shot thumb_hover navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready thumb_hover window=1280x800 view=1280x800 dpr=1.0
left (mouse back at 640,600): currentTabIndex=1 active="שמות" readingArea page=1.0 (0=בראשית, 1=שמות) thumbnail=none tabs=[בראשית, שמות]
pre-shot left navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready left window=1280x800 view=1280x800 dpr=1.0
finished
03:34:17 watching /tmp/shots_before
03:38:45 captured tab_hover wid=8388611 size=1280x800
03:38:49 captured thumb_hover wid=8388611 size=1280x800
03:38:52 captured left wid=8388611 size=1280x800
03:38:53 finished
```
## after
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
idle (mouse at 640,600): currentTabIndex=1 active="שמות" readingArea page=1.0 (0=בראשית, 1=שמות) thumbnail=none tabs=[בראשית, שמות]
tab_hover (mouse on tab "בראשית" Offset(1073.0, 20.0)): currentTabIndex=1 active="שמות" readingArea page=1.0 (0=בראשית, 1=שמות) thumbnail=L937 T44 R1209 B240 tabs=[בראשית, שמות]
pre-shot tab_hover navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready tab_hover window=1280x800 view=1280x800 dpr=1.0
thumb_hover (mouse on thumbnail Offset(1073.0, 142.0)): currentTabIndex=1 active="שמות" readingArea page=0.0 (0=בראשית, 1=שמות) thumbnail=L937 T44 R1209 B240 tabs=[בראשית, שמות]
pre-shot thumb_hover navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready thumb_hover window=1280x800 view=1280x800 dpr=1.0
left (mouse back at 640,600): currentTabIndex=1 active="שמות" readingArea page=1.0 (0=בראשית, 1=שמות) thumbnail=none tabs=[בראשית, שמות]
pre-shot left navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready left window=1280x800 view=1280x800 dpr=1.0
finished
03:40:42 watching /tmp/shots_after
03:43:03 captured tab_hover wid=8388611 size=1280x800
03:43:07 captured thumb_hover wid=8388611 size=1280x800
03:43:10 captured left wid=8388611 size=1280x800
03:43:10 finished
```
## PNGs
```
after_left.png 1280x800
after_tab_hover.png 1280x800
after_thumb_hover.png 1280x800
before_left.png 1280x800
before_tab_hover.png 1280x800
before_thumb_hover.png 1280x800
thumb_hover_before_after.png 1288x400
```
## test file (local only, integration_test/shots_7417_test.dart)
```dart
// Local-only helper for the PR #7417 (issue #7246) screenshots (never committed).
// Drives the real Otzaria Linux app: two book tabs, real mouse hover on the
// other tab, then on its thumbnail (peek), then away; shot_watch.sh captures.
// Run: flutter test integration_test/shots_7417_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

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

  testWidgets('tab thumbnail hover peek (#7417) $_phase', timeout: Timeout.none, (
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

    PageController? pageCtl() {
      final f = find.byKey(const ValueKey('normal_tab_view'));
      if (f.evaluate().isEmpty) return null;
      return tester.widget<PageView>(f).controller;
    }

    void state(String name) {
      final s = tabs.state;
      final pc = pageCtl();
      final bodies = find.byWidgetPredicate(
        (w) => w.runtimeType.toString() == '_TabThumbnailBody',
      );
      final br = bodies.evaluate().isEmpty ? null : _rectOf(bodies.evaluate().first);
      _note(
        '$name: currentTabIndex=${s.currentTabIndex} active="${s.tabs[s.currentTabIndex].title}" '
        'readingArea page=${pc?.page} (0=${t1.title}, 1=${t2.title}) '
        'thumbnail=${br == null ? 'none' : _r(br)} tabs=${s.tabs.map((t) => t.title).toList()}',
      );
    }

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    final rest = Offset(640, 600);
    await gesture.addPointer(location: rest);
    await _pumpFor(tester, const Duration(seconds: 2));
    state('idle (mouse at 640,600)');

    // 1. hover the other tab -> thumbnail.
    await gesture.moveTo(r1.center);
    await _pumpFor(tester, const Duration(milliseconds: 2500));
    state('tab_hover (mouse on tab "${t1.title}" ${r1.center})');
    final bodies = find.byWidgetPredicate(
      (w) => w.runtimeType.toString() == '_TabThumbnailBody',
    );
    if (bodies.evaluate().isEmpty) _abort('no thumbnail on tab hover', 10);
    final thumb = _rectOf(bodies.evaluate().first)!;
    await _shot(tester, 'tab_hover');

    // 2. move onto the thumbnail (through the bottom edge of the tab).
    await gesture.moveTo(Offset(r1.center.dx, r1.bottom - 1));
    await tester.pump(const Duration(milliseconds: 16));
    await gesture.moveTo(Offset(r1.center.dx, thumb.top + 2));
    await tester.pump(const Duration(milliseconds: 16));
    await gesture.moveTo(thumb.center);
    await _pumpFor(tester, const Duration(milliseconds: 2500));
    state('thumb_hover (mouse on thumbnail ${thumb.center})');
    await _shot(tester, 'thumb_hover');

    // 3. leave the thumbnail.
    await gesture.moveTo(rest);
    await _pumpFor(tester, const Duration(milliseconds: 2500));
    state('left (mouse back at 640,600)');
    await _shot(tester, 'left');

    await gesture.removePointer();
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
