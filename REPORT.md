DONE

# Real-app screenshots for 4394q (page-shape head letters) — Linux

Environment: Ubuntu 24.04.5 LTS native x86_64, 4 CPU, Flutter 3.50.1, rustc 1.97.0 (2d8144b78 2026-07-07), clang 14, WPE SDK 2.48.7 + lunar libicu72/libavif15/libdav1d6 (libavif15 and libdav1d6 are under pool/universe on old-releases, not pool/main) + libjpeg62 (libjpeg-turbo 2.1.5, no SIMD), he_IL.UTF-8, RUST_BACKTRACE unset, Xvfb :99 + openbox.
Library v41-20261126162443 (DB part-000/001 sha256 as in SHOTS.md, verified). No search index: the first BEFORE run aborted on the indexing toast; the clean-UI check was then relaxed to ignore indexing texts (SHOTS.md 2: accepted). In the final runs indexingTexts=[] at both shots anyway.

BEFORE = 4dffc26bda8589007b59d3b898a71a904a4876bf (#7669 head). AFTER = 6a8586ec8 (fix/… branch head). Same worktree/build dir, same library, window 1280x800 DPR 1.0, Hebrew UI, font 25.
Page-shape config saved before opening: left=מגן אברהם, right=טורי זהב על שולחן ערוך אורח חיים, bottom=משנה ברורה, bottomRight=באר היטב אורח חיים. Book: שולחן ערוך, אורח חיים (id 382), line 4.

Pixel difference (compare -metric AE): light=16396 dark=16311.

## PNGs (qa-shots/4394q-real 159cdb30b336ab383d082948156e5ba9766f096e)
```
after_daf_dark.png 1280x800 299937B
after_daf_light.png 1280x800 303021B
before_daf_dark.png 1280x800 300446B
before_daf_light.png 1280x800 304013B
cmp_daf_dark.png 2560x800 357721B
cmp_daf_light.png 2560x800 361325B
```

## [SHOTS] log before
```
phase=before lib=/root/.local/share/otzaria/books
tour visible: 0
before/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
daf_light: dark=false showPageShapeView=true bodyMarkers=true fontSize=25.0
daf_light: column "מגן אברהם" visible paragraphs=7 with link-anchor-head=0 samples=[]
daf_light: column "טורי זהב על שולחן ערוך אורח חיים" visible paragraphs=2 with link-anchor-head=0 samples=[]
daf_light: column "משנה ברורה" visible paragraphs=3 with link-anchor-head=0 samples=[]
daf_light: column "באר היטב אורח חיים" visible paragraphs=4 with link-anchor-head=0 samples=[]
before/daf_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot daf_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready daf_light window=1280x800 view=1280x800 dpr=1.0
daf_dark: dark=true showPageShapeView=true bodyMarkers=true fontSize=25.0
daf_dark: column "מגן אברהם" visible paragraphs=7 with link-anchor-head=0 samples=[]
daf_dark: column "טורי זהב על שולחן ערוך אורח חיים" visible paragraphs=2 with link-anchor-head=0 samples=[]
daf_dark: column "משנה ברורה" visible paragraphs=3 with link-anchor-head=0 samples=[]
daf_dark: column "באר היטב אורח חיים" visible paragraphs=4 with link-anchor-head=0 samples=[]
before/daf_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot daf_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready daf_dark window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log:
```
15:37:33 watching /tmp/w/shots/s_before
15:38:52 captured daf_light wid=8388611 size=1280x800
15:38:58 captured daf_dark wid=8388611 size=1280x800
15:39:02 finished
```

## [SHOTS] log after
```
phase=after lib=/root/.local/share/otzaria/books
tour visible: 0
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
daf_light: dark=false showPageShapeView=true bodyMarkers=true fontSize=25.0
daf_light: column "מגן אברהם" visible paragraphs=7 with link-anchor-head=4 samples=[<span class="link-anchor-head link-anchor-10">(א)</span>, <span class="link-anchor-head link-anchor-10">(ב)</span>, <span class="link-anchor-head link-anchor-10">(ג)</span>]
daf_light: column "טורי זהב על שולחן ערוך אורח חיים" visible paragraphs=2 with link-anchor-head=2 samples=[<span class="link-anchor-head link-anchor-0">(א)</span>, <span class="link-anchor-head link-anchor-0">(ב)</span>]
daf_light: column "משנה ברורה" visible paragraphs=3 with link-anchor-head=3 samples=[<span class="link-anchor-head link-anchor-16" data-marker="{ב}">(ב)</span>, <span class="link-anchor-head link-anchor-16" data-marker="{ג}">(ג)</span>, <span class="link-anchor-head link-anchor-16" data-marker="{ד}">(ד)</span>]
daf_light: column "באר היטב אורח חיים" visible paragraphs=4 with link-anchor-head=4 samples=[<span class="link-anchor-head link-anchor-2">(ב)</span>, <span class="link-anchor-head link-anchor-2">(ג)</span>, <span class="link-anchor-head link-anchor-2">(ד)</span>]
after/daf_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot daf_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready daf_light window=1280x800 view=1280x800 dpr=1.0
daf_dark: dark=true showPageShapeView=true bodyMarkers=true fontSize=25.0
daf_dark: column "מגן אברהם" visible paragraphs=7 with link-anchor-head=4 samples=[<span class="link-anchor-head link-anchor-10">(א)</span>, <span class="link-anchor-head link-anchor-10">(ב)</span>, <span class="link-anchor-head link-anchor-10">(ג)</span>]
daf_dark: column "טורי זהב על שולחן ערוך אורח חיים" visible paragraphs=2 with link-anchor-head=2 samples=[<span class="link-anchor-head link-anchor-0">(א)</span>, <span class="link-anchor-head link-anchor-0">(ב)</span>]
daf_dark: column "משנה ברורה" visible paragraphs=3 with link-anchor-head=3 samples=[<span class="link-anchor-head link-anchor-16" data-marker="{ב}">(ב)</span>, <span class="link-anchor-head link-anchor-16" data-marker="{ג}">(ג)</span>, <span class="link-anchor-head link-anchor-16" data-marker="{ד}">(ד)</span>]
daf_dark: column "באר היטב אורח חיים" visible paragraphs=4 with link-anchor-head=4 samples=[<span class="link-anchor-head link-anchor-2">(ב)</span>, <span class="link-anchor-head link-anchor-2">(ג)</span>, <span class="link-anchor-head link-anchor-2">(ד)</span>]
after/daf_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot daf_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready daf_dark window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log:
```
15:39:16 watching /tmp/w/shots/s_after
15:42:46 captured daf_light wid=8388611 size=1280x800
15:42:52 captured daf_dark wid=8388611 size=1280x800
15:42:56 finished
```

## Test file (local only, integration_test/shots_4394q_test.dart)
```dart
// Local-only helper for the #4394q screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_4394q_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<dev|r1|after>

import 'dart:io';
import 'dart:ui';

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
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';
import 'package:otzaria/text_book/view/page_shape/utils/page_shape_settings_manager.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';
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
  // No search index was downloaded: the indexing toast is accepted (SHOTS.md 2).
  return heOk && !enAny && snacks == 0 && dialogs <= 1;
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  // A "הידעת?" live tip appears after a few launches (launch counter) and
  // covers the page corner; dismiss it so it is not in the capture.
  final tipOff = find.text('אל תציג טיפים נוספים');
  if (tipOff.evaluate().isNotEmpty) {
    _note('pre-shot $name: live tip card visible -> dismissed');
    await tester.tap(tipOff.first);
    await _pumpFor(tester, const Duration(seconds: 2));
  }
  var ok = _uiCheck('pre-shot $name');
  final until = DateTime.now().add(const Duration(minutes: 3));
  while (!ok && DateTime.now().isBefore(until)) {
    await _pumpFor(tester, const Duration(seconds: 5));
    ok = _uiCheck('pre-shot $name (waiting)');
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

String _r(Rect? r) => r == null
    ? '-'
    : !r.isFinite
    ? 'nonFinite'
    : 'L${r.left.toStringAsFixed(1)} T${r.top.toStringAsFixed(1)} R${r.right.toStringAsFixed(1)} B${r.bottom.toStringAsFixed(1)} (w${r.width.toStringAsFixed(1)})';

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

Rect? _firstRect(Finder f) {
  final els = f.evaluate().toList();
  return els.isEmpty ? null : _rectOf(els.first);
}

Future<void> _closeMenus(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(milliseconds: 400));
  }
}


const _book = 'שולחן ערוך, אורח חיים';
const _cols = {
  'left': 'מגן אברהם',
  'right': 'טורי זהב על שולחן ערוך אורח חיים',
  'bottom': 'משנה ברורה',
  'bottomRight': 'באר היטב אורח חיים',
};

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('page-shape head letters (#4394q) $_phase', timeout: Timeout.none, (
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
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase lib=$libPath');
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
    _uiCheck('$_phase/startup');
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    await PageShapeSettingsManager.saveConfiguration(
      _book,
      _cols,
      columnVisibility: {for (final c in _cols.keys) c: true},
    );
    final library = await DataRepository.instance.library;
    final sa = library
        .getAllBooks()
        .whereType<TextBook>()
        .firstWhere((b) => b.title == _book && b.id == 382);

    void logColumns(String name) {
      for (final e in find.byWidgetPredicate(
        (w) => w is SimpleTextViewer && !w.isMainText,
      ).evaluate()) {
        final viewer = e.widget as SimpleTextViewer;
        final texts = find.descendant(
          of: find.byWidget(viewer),
          matching: find.byType(SmartTextWidget),
        );
        var heads = 0, visible = 0;
        final samples = <String>[];
        for (final t in texts.evaluate()) {
          final r = _rectOf(t);
          if (r == null || r.bottom < 60 || r.top > 800) continue;
          visible++;
          final html = (t.widget as SmartTextWidget).text;
          final m = RegExp(r'<span class="link-anchor-head [^"]*"[^>]*>[^<]*</span>')
              .firstMatch(html);
          if (m != null) {
            heads++;
            if (samples.length < 3) samples.add(m[0]!);
          }
        }
        _note('$name: column "${viewer.bookTitle}" visible paragraphs=$visible '
            'with link-anchor-head=$heads samples=$samples');
      }
    }

    Future<void> capture(String name, {required bool dark}) async {
      settings.add(UpdateThemeMode(dark ? ThemeMode.dark : ThemeMode.light));
      await _pumpFor(tester, const Duration(seconds: 3));
      final st = (tabs.state.tabs.last as TextBookTab).bloc.state
          as TextBookLoaded;
      _note('$name: dark=${settings.state.isDarkMode} '
          'showPageShapeView=${st.showPageShapeView} '
          'bodyMarkers=${st.bodyDisplayProfile.showAnchorMarkers} '
          'fontSize=${st.fontSize}');
      logColumns(name);
      _uiCheck('$_phase/$name');
      await _shot(tester, name);
    }

    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    final tab = TextBookTab(book: sa, index: 4);
    tabs.add(AddTab(tab));
    await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded,
        timeout: const Duration(minutes: 2));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 4));
    final st0 = tab.bloc.state as TextBookLoaded;
    if (st0.showLeftPane) tab.bloc.add(const ToggleLeftPane(false));
    tab.lines.scrollToLineOnNextAttach(4);
    if (!st0.showPageShapeView) tab.bloc.add(const TogglePageShapeView(true));
    await _pumpFor(tester, const Duration(seconds: 12));
    await capture('daf_light', dark: false);
    await capture('daf_dark', dark: true);
    settings.add(const UpdateThemeMode(ThemeMode.light));
    tab.bloc.add(const TogglePageShapeView(false));
    await _pumpFor(tester, const Duration(seconds: 3));
    File('$_dir/finished.txt').writeAsStringSync('ok');
    _note('finished');
  });
}
```
