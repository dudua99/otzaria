DONE

# Real-app shots for #6080 follow-up (6080b: preview gated on SCREEN width >= 600)

Ubuntu 24.04 native, Flutter 3.50.1, WPE SDK 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5, WITH_SIMD=OFF) per SHOTS.md; Xvfb :99 1920x1080 + openbox; LANG=he_IL.UTF-8; DPR 1.0; RUST_BACKTRACE unset.
BEFORE = upstream/dev 6fd2754a7; AFTER = local shots-after 6532e0cad = dev + cherry-picks 78c3e5c1e 0e58f99ca 36a4ef7b8 a997f913c 4f037f6f8 (clean).
Library v41-20261126162443, DB + index, all sha256 verified.
qa-shots/6080-real2 acf9aebde8878c61f3c463158308fa54890d88bb (parent 9bc253d15 is an accidental empty commit from a failed first attempt; fixed by a normal fast-forward).

Scenarios: 840x800 tabs top (layout 765); 1000x800 tabs side column (layout 705, reporter's setup); 420x800 phone (search started at 840, then window narrowed, then click).
Notes: after/side1000 Escape did not close the pane — at layout 705 the pane is BESIDE the results (not the overlay), and Escape closes only the overlay (same as the wide layout on dev); that shot (after_side1000_escape.png) is not published. phone420 before vs after click: compare -metric AE = 0 (identical). previewPanel=nonFinite at phone420 = an off-screen BookPreviewPanel outside TantivySearchResults (previewPaneInTree=0), not visible.

## [SHOTS] BEFORE
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 1
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; dark=false followSystem=false searchShowPreview=true
840: nav rail item "חיפוש": items=1 iconButtons=1
840: search dialog open=true
840: search query="קריאת שמע" totalResults=7362 loaded=100 result1="משנה ברכות" ref="משנה ברכות, פרק ב" seg=15
before/840/results window=840x800 tabsPlacement=top searchResultsLayout=L0 T40 R765 B800 (layoutWidth=765) searchShowPreview=true previewPaneInTree=0 previewPaneOpen=- previewTarget=null previewPanel=none tabs=1 [SearchingTab] current=0 textTabs=[] focus=search_tab_content
pre-shot 840_results navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 840_results window=840x800 view=840x800 dpr=1.0
840: single click on result 1 (title widgets=1)
before/840/after-click window=840x800 tabsPlacement=top searchResultsLayout=- (layoutWidth=null) searchShowPreview=true previewPaneInTree=0 previewPaneOpen=- previewTarget=null previewPanel=none tabs=2 [SearchingTab,TextBookTab] current=1 textTabs=["משנה ברכות"] focus=Focus
pre-shot 840_click navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 840_click window=840x800 view=840x800 dpr=1.0
side1000: nav rail item "חיפוש": items=1 iconButtons=1
side1000: search dialog open=true
side1000: search query="קריאת שמע" totalResults=7362 loaded=100 result1="משנה ברכות" ref="משנה ברכות, פרק ב" seg=15
before/side1000/results window=1000x800 tabsPlacement=side searchResultsLayout=L0 T40 R705 B800 (layoutWidth=705) searchShowPreview=true previewPaneInTree=0 previewPaneOpen=- previewTarget=null previewPanel=none tabs=1 [SearchingTab] current=0 textTabs=[] focus=search_tab_content
pre-shot side1000_results navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready side1000_results window=1000x800 view=1000x800 dpr=1.0
side1000: single click on result 1 (title widgets=1)
before/side1000/after-click window=1000x800 tabsPlacement=side searchResultsLayout=- (layoutWidth=null) searchShowPreview=true previewPaneInTree=0 previewPaneOpen=- previewTarget=null previewPanel=none tabs=2 [SearchingTab,TextBookTab] current=1 textTabs=["משנה ברכות"] focus=Focus
pre-shot side1000_click navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready side1000_click window=1000x800 view=1000x800 dpr=1.0
phone420: nav rail item "חיפוש": items=1 iconButtons=1
phone420: search dialog open=true
phone420: search query="קריאת שמע" totalResults=7362 loaded=100 result1="משנה ברכות" ref="משנה ברכות, פרק ב" seg=15
before/phone420/results window=420x800 tabsPlacement=top searchResultsLayout=L0 T64 R420 B752 (layoutWidth=420) searchShowPreview=true previewPaneInTree=0 previewPaneOpen=- previewTarget=null previewPanel=none tabs=1 [SearchingTab] current=0 textTabs=[] focus=search_tab_content
pre-shot phone420_results navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready phone420_results window=420x800 view=420x800 dpr=1.0
phone420: single click on result 1 (title widgets=1)
before/phone420/after-click window=420x800 tabsPlacement=top searchResultsLayout=- (layoutWidth=null) searchShowPreview=true previewPaneInTree=0 previewPaneOpen=- previewTarget=null previewPanel=none tabs=2 [SearchingTab,TextBookTab] current=1 textTabs=["משנה ברכות"] focus=Focus
pre-shot phone420_click navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready phone420_click window=420x800 view=420x800 dpr=1.0
finished
12:56:35 watching /tmp/shots_before
12:57:54 captured 840_results wid=12582915 size=840x800
12:58:05 captured 840_click wid=12582915 size=840x800
12:58:28 captured side1000_results wid=12582915 size=1000x800
12:58:39 captured side1000_click wid=12582915 size=1000x800
12:59:05 captured phone420_results wid=12582915 size=420x800
12:59:15 captured phone420_click wid=12582915 size=420x800
12:59:16 finished
```
## [SHOTS] AFTER
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; dark=false followSystem=false searchShowPreview=true
840: nav rail item "חיפוש": items=1 iconButtons=1
840: search dialog open=true
840: search query="קריאת שמע" totalResults=7362 loaded=100 result1="משנה ברכות" ref="משנה ברכות, פרק ב" seg=15
after/840/results window=840x800 tabsPlacement=top searchResultsLayout=L0 T40 R765 B800 (layoutWidth=765) searchShowPreview=true previewPaneInTree=1 previewPaneOpen=false previewTarget=null previewPanel=none tabs=1 [SearchingTab] current=0 textTabs=[] focus=search_tab_content
pre-shot 840_results navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 840_results window=840x800 view=840x800 dpr=1.0
840: single click on result 1 (title widgets=1)
after/840/after-click window=840x800 tabsPlacement=top searchResultsLayout=L0 T40 R765 B800 (layoutWidth=765) searchShowPreview=true previewPaneInTree=1 previewPaneOpen=true previewTarget="משנה ברכות" seg=15 previewPanel=L12 T110 R318 B790 tabs=1 [SearchingTab] current=0 textTabs=[] focus=searchResultsArrowNav
pre-shot 840_click navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 840_click window=840x800 view=840x800 dpr=1.0
side1000: nav rail item "חיפוש": items=1 iconButtons=1
side1000: search dialog open=true
side1000: search query="קריאת שמע" totalResults=7362 loaded=100 result1="משנה ברכות" ref="משנה ברכות, פרק ב" seg=15
after/side1000/results window=1000x800 tabsPlacement=side searchResultsLayout=L0 T40 R705 B800 (layoutWidth=705) searchShowPreview=true previewPaneInTree=1 previewPaneOpen=false previewTarget=null previewPanel=none tabs=1 [SearchingTab] current=0 textTabs=[] focus=search_tab_content
pre-shot side1000_results navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready side1000_results window=1000x800 view=1000x800 dpr=1.0
side1000: single click on result 1 (title widgets=1)
after/side1000/after-click window=1000x800 tabsPlacement=side searchResultsLayout=L0 T40 R705 B800 (layoutWidth=705) searchShowPreview=true previewPaneInTree=1 previewPaneOpen=true previewTarget="משנה ברכות" seg=15 previewPanel=L12 T110 R294 B790 tabs=1 [SearchingTab] current=0 textTabs=[] focus=searchResultsArrowNav
pre-shot side1000_click navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready side1000_click window=1000x800 view=1000x800 dpr=1.0
after/side1000/after-escape window=1000x800 tabsPlacement=side searchResultsLayout=L0 T40 R705 B800 (layoutWidth=705) searchShowPreview=true previewPaneInTree=1 previewPaneOpen=true previewTarget="משנה ברכות" seg=15 previewPanel=L12 T110 R294 B790 tabs=1 [SearchingTab] current=0 textTabs=[] focus=searchResultsArrowNav
pre-shot side1000_escape navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready side1000_escape window=1000x800 view=1000x800 dpr=1.0
phone420: nav rail item "חיפוש": items=1 iconButtons=1
phone420: search dialog open=true
phone420: search query="קריאת שמע" totalResults=7362 loaded=100 result1="משנה ברכות" ref="משנה ברכות, פרק ב" seg=15
after/phone420/results window=420x800 tabsPlacement=top searchResultsLayout=L0 T64 R420 B752 (layoutWidth=420) searchShowPreview=true previewPaneInTree=0 previewPaneOpen=- previewTarget=null previewPanel=nonFinite(Rect.fromLTRB(NaN, NaN, NaN, NaN)) tabs=1 [SearchingTab] current=0 textTabs=[] focus=search_tab_content
pre-shot phone420_results navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready phone420_results window=420x800 view=420x800 dpr=1.0
phone420: single click on result 1 (title widgets=1)
after/phone420/after-click window=420x800 tabsPlacement=top searchResultsLayout=- (layoutWidth=null) searchShowPreview=true previewPaneInTree=0 previewPaneOpen=- previewTarget=null previewPanel=nonFinite(Rect.fromLTRB(NaN, NaN, NaN, NaN)) tabs=2 [SearchingTab,TextBookTab] current=1 textTabs=["משנה ברכות"] focus=Focus
pre-shot phone420_click navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready phone420_click window=420x800 view=420x800 dpr=1.0
finished
12:59:29 watching /tmp/shots_after
13:03:04 captured 840_results wid=12582915 size=840x800
13:03:14 captured 840_click wid=12582915 size=840x800
13:03:38 captured side1000_results wid=12582915 size=1000x800
13:03:49 captured side1000_click wid=12582915 size=1000x800
13:03:56 captured side1000_escape wid=12582915 size=1000x800
13:04:22 captured phone420_results wid=12582915 size=420x800
13:04:32 captured phone420_click wid=12582915 size=420x800
13:04:33 finished
```
## PNGs
```
after_840_click.png 840x800 175396B
after_840_results.png 840x800 119061B
after_phone420_click.png 420x800 101571B
after_phone420_results.png 420x800 75223B
after_side1000_click.png 1000x800 164786B
after_side1000_escape.png 1000x800 164786B
after_side1000_results.png 1000x800 119068B
before_840_click.png 840x800 175258B
before_840_results.png 840x800 119061B
before_phone420_click.png 420x800 101571B
before_phone420_results.png 420x800 75223B
before_side1000_click.png 1000x800 174372B
before_side1000_results.png 1000x800 119068B
cmp_840_click.png 1696x800 353839B
cmp_phone420_click.png 856x800 112638B
cmp_side1000_click.png 2016x800 340226B
```
## shots_6080_test.dart
```dart
// Local-only helper for the #6080 screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_6080_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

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
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/search/view/enhanced_search_field.dart';
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:otzaria/search/bloc/search_state.dart';
import 'package:otzaria/search/view/tantivy_search_results.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/theme/app_surfaces.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/layout/result_card_frame.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/search/view/search_results_layout.dart';
import 'package:otzaria/library/view/book_preview_panel.dart';
import 'package:otzaria/widgets/layout/adaptive_side_pane.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _query = 'קריאת שמע';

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

/// Signals the external capture script and waits until it saved the window.
Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  var ok = _uiCheck('pre-shot $name');
  final until = DateTime.now().add(const Duration(minutes: 3));
  while (!ok && DateTime.now().isBefore(until)) {
    await _pumpFor(tester, const Duration(seconds: 5));
    ok = _uiCheck('pre-shot $name (waiting)');
  }
  if (!ok) {
    _note('ABORT: UI not Hebrew or indexing/progress on screen before shot $name');
    File('$_dir/finished.txt').writeAsStringSync('fail');
    exit(5);
  }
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

String _r(Rect r) => !r.isFinite
    ? 'nonFinite($r)'
    : 'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}';

String _c(Color? c) => c == null
    ? 'none'
    : '#${c.toARGB32().toRadixString(16).padLeft(8, '0')}';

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

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

/// Texts that indicate indexing / progress on screen.
List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס') ||
        (e.widget as RichText).text.toPlainText().toLowerCase().contains('index'))
      (e.widget as RichText).text.toPlainText().trim(),
];

int _progressCount() =>
    find.byType(CircularProgressIndicator).evaluate().length +
    find.byType(LinearProgressIndicator).evaluate().length;

/// Logs the navigation rail labels (must be Hebrew) and indexing/progress state.
bool _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final heOk = he.values.where((c) => c > 0).length >= 5;
  final enAny = en.values.any((c) => c > 0);
  final busy = _busyTexts();
  final prog = _progressCount();
  _note('$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
      'indexingTexts=$busy progressIndicators=$prog '
      'snackbars=${find.byType(SnackBar).evaluate().length} '
      'dialogs=${find.byType(Dialog).evaluate().length}');
  return heOk && !enAny && busy.isEmpty && prog == 0;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('narrow search preview (#6080) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}\n${d.stack}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false; // no DEBUG ribbon in the shots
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
    if (libPath != expected) {
      _note('ABORT: library path $libPath != $expected');
      File('$_dir/finished.txt').writeAsStringSync('fail');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    await _closeMenus(tester);
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('env LANG=${Platform.environment['LANG']} LC_ALL=${Platform.environment['LC_ALL']} '
        'LANGUAGE=${Platform.environment['LANGUAGE']} platformLocale=${PlatformDispatcher.instance.locale} '
        'settingsLanguage=${settings.state.settingsLanguageCode} '
        'autoIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)}');
    _uiCheck('$_phase/startup');
    settings.add(const UpdateThemeMode(ThemeMode.light));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('tabs closed; dark=${settings.state.isDarkMode} followSystem=${settings.state.followSystemTheme} '
        'searchShowPreview=${settings.state.searchShowPreview}');

    SearchingTab? stab;
    late SearchState sst;

    void logState(String label) {
      final layout = find.byType(SearchResultsLayout).evaluate();
      final lr = layout.isEmpty ? null : _rectOf(layout.first);
      final panes = find.descendant(
        of: find.byType(TantivySearchResults),
        matching: find.byType(AdaptiveSidePane),
      ).evaluate();
      final panel = find.byType(BookPreviewPanel).evaluate();
      final pr = panel.isEmpty ? null : _rectOf(panel.first);
      final size = tester.view.physicalSize / tester.view.devicePixelRatio;
      _note('$label window=${size.width.round()}x${size.height.round()} '
          'tabsPlacement=${settings.state.readingTabsPlacement} '
          'searchResultsLayout=${lr == null ? '-' : _r(lr)} (layoutWidth=${lr?.width.round()}) '
          'searchShowPreview=${settings.state.searchShowPreview} previewPaneInTree=${panes.length} '
          'previewPaneOpen=${panes.isEmpty ? '-' : (panes.first.widget as AdaptiveSidePane).isOpen} '
          'previewTarget=${stab?.previewTarget.value == null ? 'null' : '"${stab!.previewTarget.value!.title}" seg=${stab!.previewTarget.value!.segment}'} '
          'previewPanel=${pr == null ? 'none' : _r(pr)} '
          'tabs=${tabs.state.tabs.length} [${tabs.state.tabs.map((t) => t.runtimeType).join(',')}] '
          'current=${tabs.state.currentTabIndex} textTabs=${tabs.state.tabs.whereType<TextBookTab>().map((t) => '"${t.book.title}"').toList()} '
          'focus=${FocusManager.instance.primaryFocus?.debugLabel ?? FocusManager.instance.primaryFocus?.context?.widget.runtimeType}');
    }

    // Full-text search the way a user does: nav rail "חיפוש" → dialog → query.
    Future<void> runSearch(String scenario) async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
      await _pumpFor(tester, const Duration(seconds: 3));
      final navSearch = find.text('חיפוש');
      final navItem = find.ancestor(of: navSearch.first, matching: find.byType(NavRailItem));
      final navBtn = find.descendant(of: navItem, matching: find.byType(IconButton));
      _note('$scenario: nav rail item "חיפוש": items=${navItem.evaluate().length} iconButtons=${navBtn.evaluate().length}');
      await tester.tap(navBtn.first);
      final dialogUp = await _waitUntil(
        tester,
        () => find.byType(SearchDialog).evaluate().isNotEmpty,
        timeout: const Duration(seconds: 20),
        throwOnTimeout: false,
      );
      _note('$scenario: search dialog open=$dialogUp');
      if (!dialogUp) {
        _note('ABORT: search dialog did not open');
        File('$_dir/finished.txt').writeAsStringSync('fail');
        exit(6);
      }
      await _pumpFor(tester, const Duration(seconds: 2));
      final field = find.descendant(
        of: find.byType(EnhancedSearchField),
        matching: find.byType(EditableText),
      );
      await tester.tap(field.first);
      await _pumpFor(tester, const Duration(milliseconds: 500));
      await tester.enterText(field.first, _query);
      await _pumpFor(tester, const Duration(seconds: 1));
      await tester.tap(find.byKey(const ValueKey('search-dialog-submit')).first);
      await _pumpFor(tester, const Duration(seconds: 1));
      await _waitUntil(tester, () {
        final s = tabs.state.tabs.whereType<SearchingTab>();
        if (s.isEmpty) return false;
        stab = s.last;
        final st = stab!.searchBloc.state;
        return !st.isLoading && st.results.isNotEmpty;
      });
      await _waitUntil(
        tester,
        () => find.byType(EngineResultCard).evaluate().isNotEmpty,
        timeout: const Duration(seconds: 60),
      );
      await _pumpFor(tester, const Duration(seconds: 4));
      sst = stab!.searchBloc.state;
      _note('$scenario: search query="${sst.searchQuery}" totalResults=${sst.totalResults} loaded=${sst.results.length} '
          'result1="${sst.results.first.title}" ref="${sst.results.first.reference}" seg=${sst.results.first.segment}');
    }

    Future<void> clickFirst(String scenario) async {
      final first = find.byWidgetPredicate((w) => w is EngineResultCard && w.rank == 1);
      final firstTitle = find.descendant(of: first, matching: find.text(sst.results.first.title));
      _note('$scenario: single click on result 1 (title widgets=${firstTitle.evaluate().length})');
      await tester.tap(firstTitle.evaluate().isNotEmpty ? firstTitle.first : first.first);
      await _pumpFor(tester, const Duration(seconds: 6));
    }

    Future<void> scenario(String name, Size window, String placement, {bool escape = false}) async {
      settings.add(UpdateReadingTabsPlacement(placement));
      // At phone width the nav rail is replaced, so the search is started at
      // 840 and the window is narrowed before the click.
      final searchAt = window.width < 600 ? const Size(840, 800) : window;
      await windowManager.setSize(searchAt);
      await windowManager.setPosition(Offset.zero);
      await _pumpFor(tester, const Duration(seconds: 3));
      await runSearch(name);
      if (searchAt != window) {
        await windowManager.setSize(window);
        await _pumpFor(tester, const Duration(seconds: 4));
      }
      logState('$_phase/$name/results');
      await _shot(tester, '${name}_results');
      await clickFirst(name);
      logState('$_phase/$name/after-click');
      await _shot(tester, '${name}_click');
      if (escape && _phase == 'after') {
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await _pumpFor(tester, const Duration(seconds: 3));
        logState('$_phase/$name/after-escape');
        await _shot(tester, '${name}_escape');
      }
    }

    // 1. window 840 (results area < 800), tabs on top.
    await scenario('840', const Size(840, 800), SettingsRepository.readingTabsPlacementTop);
    // 2. the reporter's setup: wide window, tabs as a side column → narrow results area.
    await scenario('side1000', const Size(1000, 800), SettingsRepository.readingTabsPlacementSide, escape: true);
    // 3. phone-width window: one click must open the book (as on dev).
    await scenario('phone420', const Size(420, 800), SettingsRepository.readingTabsPlacementTop);
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
