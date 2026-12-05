DONE

# Real-app shots for PR #5672 third review (issue #3797)

Ubuntu 24.04 native (x86_64, 4 cores), Flutter 3.50.1, Rust 1.97.0, WPE 2.48.7 (+lunar libicu72/libavif15/libdav1d6, libjpeg.so.62 2.1.5), Xvfb :99 + openbox, he_IL.UTF-8, RUST_BACKTRACE unset. Font: NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular". Library v41-20261126162443 DB only (sha256 verified). DPR 1.0, window height 700; width tuned per state so tab[5] is exact (919 for 10px, 889 for 20px).

BEFORE = 3748ffc13 (previous PR head), AFTER = 40aec0539 (new PR head). PNGs: qa-shots/5672-real5

Indexing toast was present in BEFORE (owner: acceptable); it is outside the tab-strip crops.

## [SHOTS] log BEFORE
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 1
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
window size=900x700 pos=0,0 dark=false followSystem=false
text books 8270
title "בראשית" -> "בראשית"
title "שמות" -> "שמות"
title "ויקרא" -> "ויקרא"
title "במדבר" -> "במדבר"
title "דברים" -> "דברים"
title "משנה ברכות" -> "משנה ברכות"
title "משנה פאה" -> "משנה פאה"
title "משנה דמאי" -> "משנה דמאי"
title "משנה כלאים" -> "משנה כלאים"
title "משנה שביעית" -> "משנה שביעית"
title "ברכות" -> "ברכות"
title "שבת" -> "שבת"
title "עירובין" -> "עירובין"
title "פסחים" -> "פסחים"
title "יומא" -> "יומא"
title "סוכה" -> "סוכה"
title "ביצה" -> "ביצה"
title "ראש השנה" -> "ראש השנה"
title "תענית" -> "תענית"
title "מגילה" -> "מגילה"
chosen 60
tabsInBar=50 expected=50 ok=true screen=Screen.reading
opened 50 tabs: [בראשית, שמות, ויקרא, במדבר, דברים, משנה ברכות, משנה פאה, משנה דמאי, משנה כלאים, משנה שביעית, ברכות, שבת, עירובין, פסחים, יומא, סוכה, ביצה, ראש השנה, תענית, מגילה, משנה תרומות, משנה מעשרות, משנה מעשר שני, משנה חלה, משנה ערלה, משנה ביכורים, משנה שבת, משנה עירובין, משנה פסחים, משנה שקלים, משנה יומא, משנה סוכה, משנה ביצה, משנה ראש השנה, משנה תענית, משנה מגילה, משנה מועד קטן, משנה חגיגה, משנה יבמות, משנה כתובות, משנה נדרים, משנה נזיר, משנה סוטה, משנה גיטין, משנה קידושין, משנה בבא קמא, משנה בבא מציעא, משנה בבא בתרא, משנה סנהדרין, משנה מכות] current=49
before tune target=10.0 window=919.0x700 slot[5]=L722 T0 R732 B40 width=10.00
before/tiny tab[5] "משנה ברכות" slot=L722 T0 R732 B40 width=10.00 selected=false pointer=731.50,20.0 X count=0 [] tabX=0 paneX=0
pre-shot tiny navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
pre-shot tiny (waiting) navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
pre-shot tiny (waiting) navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
NOTE: busy indicator still on screen at shot tiny
ready tiny window=919x700 dpr=1.0
tabsInBar=24 expected=24 ok=true screen=Screen.reading
opened 24 tabs: [בראשית, שמות, ויקרא, במדבר, דברים, split(משנה ברכות|משנה פאה), משנה דמאי, משנה כלאים, משנה שביעית, ברכות, שבת, עירובין, פסחים, יומא, סוכה, ביצה, ראש השנה, תענית, מגילה, משנה תרומות, משנה מעשרות, משנה מעשר שני, משנה חלה, משנה ערלה] current=23
before tune target=20.0 window=889.0x700 slot[5]=L632 T0 R652 B40 width=20.00
before/split20 tab[5] "split(משנה ברכות|משנה פאה)" slot=L632 T0 R652 B40 width=20.00 selected=false pointer=651.50,20.0 X count=0 [] tabX=0 paneX=0
pre-shot split20 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
pre-shot split20 (waiting) navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
pre-shot split20 (waiting) navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
NOTE: busy indicator still on screen at shot split20
ready split20 window=889x700 dpr=1.0
finished
```
## [SHOTS] log AFTER
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
window size=900x700 pos=0,0 dark=false followSystem=false
text books 8270
title "בראשית" -> "בראשית"
title "שמות" -> "שמות"
title "ויקרא" -> "ויקרא"
title "במדבר" -> "במדבר"
title "דברים" -> "דברים"
title "משנה ברכות" -> "משנה ברכות"
title "משנה פאה" -> "משנה פאה"
title "משנה דמאי" -> "משנה דמאי"
title "משנה כלאים" -> "משנה כלאים"
title "משנה שביעית" -> "משנה שביעית"
title "ברכות" -> "ברכות"
title "שבת" -> "שבת"
title "עירובין" -> "עירובין"
title "פסחים" -> "פסחים"
title "יומא" -> "יומא"
title "סוכה" -> "סוכה"
title "ביצה" -> "ביצה"
title "ראש השנה" -> "ראש השנה"
title "תענית" -> "תענית"
title "מגילה" -> "מגילה"
chosen 60
tabsInBar=50 expected=50 ok=true screen=Screen.reading
opened 50 tabs: [בראשית, שמות, ויקרא, במדבר, דברים, משנה ברכות, משנה פאה, משנה דמאי, משנה כלאים, משנה שביעית, ברכות, שבת, עירובין, פסחים, יומא, סוכה, ביצה, ראש השנה, תענית, מגילה, משנה תרומות, משנה מעשרות, משנה מעשר שני, משנה חלה, משנה ערלה, משנה ביכורים, משנה שבת, משנה עירובין, משנה פסחים, משנה שקלים, משנה יומא, משנה סוכה, משנה ביצה, משנה ראש השנה, משנה תענית, משנה מגילה, משנה מועד קטן, משנה חגיגה, משנה יבמות, משנה כתובות, משנה נדרים, משנה נזיר, משנה סוטה, משנה גיטין, משנה קידושין, משנה בבא קמא, משנה בבא מציעא, משנה בבא בתרא, משנה סנהדרין, משנה מכות] current=49
after tune target=10.0 window=919.0x700 slot[5]=L722 T0 R732 B40 width=10.00
after/tiny tab[5] "משנה ברכות" slot=L722 T0 R732 B40 width=10.00 selected=false pointer=731.50,20.0 X count=1 [L722.00 R727.00 w=5.00 underPointer=false] tabX=1 paneX=0
pre-shot tiny navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready tiny window=919x700 dpr=1.0
tabsInBar=24 expected=24 ok=true screen=Screen.reading
opened 24 tabs: [בראשית, שמות, ויקרא, במדבר, דברים, split(משנה ברכות|משנה פאה), משנה דמאי, משנה כלאים, משנה שביעית, ברכות, שבת, עירובין, פסחים, יומא, סוכה, ביצה, ראש השנה, תענית, מגילה, משנה תרומות, משנה מעשרות, משנה מעשר שני, משנה חלה, משנה ערלה] current=23
after tune target=20.0 window=889.0x700 slot[5]=L632 T0 R652 B40 width=20.00
after/split20 tab[5] "split(משנה ברכות|משנה פאה)" slot=L632 T0 R652 B40 width=20.00 selected=false pointer=651.50,20.0 X count=2 [L642.00 R647.00 w=5.00 underPointer=false, L632.00 R637.00 w=5.00 underPointer=false] tabX=0 paneX=2
pre-shot split20 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready split20 window=889x700 dpr=1.0
finished
```
## watch.log
```
22:58:22 watching /tmp/shots_before
23:03:09 captured tiny wid=8388611 size=919x700
23:03:59 captured split20 wid=8388611 size=889x700
23:04:00 finished
23:04:09 watching /tmp/shots_after
23:07:12 captured tiny wid=8388611 size=919x700
23:07:56 captured split20 wid=8388611 size=889x700
23:07:57 finished
```
## PNGs
```
after_split20.png 889x700
after_tiny.png 919x700
before_split20.png 889x700
before_tiny.png 919x700
zoom_split20_before_after.png 600x536
zoom_tiny_before_after.png 600x536
```
## Test file (local only)
```dart
// Local-only helper for the #5672 third-review screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_5672_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/navigation/view/custom_title_bar.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tabs/models/combined_tab.dart';
import 'package:otzaria/tabs/models/tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');

const _wanted = [
  'בראשית', 'שמות', 'ויקרא', 'במדבר', 'דברים', 'משנה ברכות', 'משנה פאה',
  'משנה דמאי', 'משנה כלאים', 'משנה שביעית', 'ברכות', 'שבת', 'עירובין', 'פסחים',
  'יומא', 'סוכה', 'ביצה', 'ראש השנה', 'תענית', 'מגילה',
];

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

String _r(Rect r) =>
    'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}';

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס') ||
        (e.widget as RichText).text.toPlainText().toLowerCase().contains('index'))
      (e.widget as RichText).text.toPlainText().trim(),
];

int _progressCount() =>
    find.byType(CircularProgressIndicator).evaluate().length +
    find.byType(LinearProgressIndicator).evaluate().length;

/// Logs navigation rail labels and busy state. Returns (hebrew, idle).
(bool, bool) _uiCheck(String label) {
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
  return (heOk && !enAny, busy.isEmpty && prog == 0);
}

Finder _titleBar() => find.byType(CustomTitleBar);
Finder _tabsInBar() =>
    find.descendant(of: _titleBar(), matching: find.byType(Tab));
Finder _allCloses() => find.descendant(
  of: _titleBar(),
  matching: find.byWidgetPredicate(
    (w) => w.runtimeType.toString() == 'TabCloseButton',
  ),
);

/// The close buttons that belong to tab [i]: their centre lies inside the
/// tab's slot (its body widened by 4px each side, the outer padding).
List<Rect> _closesOf(WidgetTester tester, int i) {
  final r = tester.getRect(_tabsInBar().at(i)).inflate(3);
  return [
    for (final e in _allCloses().evaluate())
      if (r.contains(tester.getRect(find.byWidget(e.widget)).center))
        tester.getRect(find.byWidget(e.widget)),
  ];
}


/// The whole slot of tab [i] in the title bar — also a tiny tab without [Tab].
Finder _slotsInBar() =>
    find.descendant(of: _titleBar(), matching: find.byWidgetPredicate(
      (w) => w.runtimeType.toString() == 'TabActivationRegion',
    ));

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('dense tabs hover X review 3 (#5672) $_phase', timeout: Timeout.none, (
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
    _note('phase=$_phase paths portable=${AppPaths.isPortable} '
        'root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath != expected) {
      _note('ABORT: library path $libPath != $expected');
      File('$_dir/finished.txt').writeAsStringSync('fail');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    final library = await DataRepository.instance.library;
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('env LANG=${Platform.environment['LANG']} LC_ALL=${Platform.environment['LC_ALL']} '
        'LANGUAGE=${Platform.environment['LANGUAGE']} platformLocale=${PlatformDispatcher.instance.locale} '
        'settingsLanguage=${settings.state.settingsLanguageCode} '
        'autoIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)}');
    _uiCheck('$_phase/startup');

    await windowManager.setSize(const Size(900, 700));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    final ws = await windowManager.getSize();
    final wp = await windowManager.getPosition();
    _note('window size=${ws.width.round()}x${ws.height.round()} pos=${wp.dx.round()},${wp.dy.round()} '
        'dark=${settings.state.isDarkMode} followSystem=${settings.state.followSystemTheme}');

    final books = library.getAllBooks().whereType<TextBook>().toList();
    _note('text books ${books.length}');
    final chosen = <TextBook>[];
    for (final t in _wanted) {
      final b = books.where((b) => b.title == t).firstOrNull;
      _note('title "$t" -> ${b == null ? 'MISSING' : '"${b.title}"'}');
      if (b != null) chosen.add(b);
    }
    for (final b in books) {
      if (chosen.length >= 60) break;
      if (!chosen.contains(b) && b.title.startsWith('משנה ')) chosen.add(b);
    }
    _note('chosen ${chosen.length}');
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));

    Future<void> waitLoaded(TextBookTab tab) async {
      await _waitUntil(
        tester,
        () => tab.bloc.state is TextBookLoaded,
        timeout: const Duration(seconds: 60),
        throwOnTimeout: false,
      );
      await _pumpFor(tester, const Duration(milliseconds: 300));
    }

    /// Opens [count] tabs; tab [splitAt] (if given) is a split tab.
    Future<void> openTabs(int count, {int? splitAt}) async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      var next = 0;
      for (var i = 0; i < count; i++) {
        OpenedTab tab;
        if (i == splitAt) {
          final r = TextBookTab(book: chosen[next++], index: 0, showPageShapeView: false);
          final l = TextBookTab(book: chosen[next++], index: 0, showPageShapeView: false);
          tab = CombinedTab(rightTab: r, leftTab: l);
          tabs.add(AddTab(tab));
          await waitLoaded(r);
          await waitLoaded(l);
        } else {
          final t = TextBookTab(book: chosen[next++], index: 0, showPageShapeView: false);
          tabs.add(AddTab(t));
          await waitLoaded(t);
        }
      }
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      tabs.add(SetCurrentTab(tabs.state.tabs.length - 1));
      await _pumpFor(tester, const Duration(seconds: 3));
      final ok = await _waitUntil(
        tester,
        () => _slotsInBar().evaluate().length == count,
        timeout: const Duration(seconds: 20),
        throwOnTimeout: false,
      );
      _note('tabsInBar=${_slotsInBar().evaluate().length} expected=$count ok=$ok screen=${ctx.read<NavigationBloc>().state.currentScreen}');
      _note('opened ${tabs.state.tabs.length} tabs: ${[for (final t in tabs.state.tabs) t is CombinedTab ? 'split(${t.rightTab.title}|${t.leftTab.title})' : t.title]} current=${tabs.state.currentTabIndex}');
    }

    try {
      await Process.run('xdotool', ['mousemove', '1900', '1060']);
    } catch (_) {}

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: const Offset(450, 400));
    await tester.pump();

    void logTab(String label, int i, {Offset? pointer}) {
      final t = _tabsInBar().at(i);
      final r = tester.getRect(t);
      final closes = _closesOf(tester, i);
      final n = _tabsInBar().evaluate().length;
      _note('$label tabsInBar=$n tab[$i] "${tabs.state.tabs[i].title}" body=${_r(r)} width=${r.width.toStringAsFixed(1)} '
          'selected=${i == tabs.state.currentTabIndex} pointer=${pointer == null ? '-' : '${pointer.dx.toStringAsFixed(1)},${pointer.dy.toStringAsFixed(1)}'} '
          'X count=${closes.length} ${[for (final c in closes) '${_r(c)} w=${c.width.toStringAsFixed(1)} underPointer=${pointer != null && c.contains(pointer)} insideBody=${c.left >= r.left - 0.01 && c.right <= r.right + 0.01}']} '
          'allX=${_allCloses().evaluate().length}');
    }

    Future<void> shot(String name) async {
      await _pumpFor(tester, const Duration(seconds: 2));
      var (he, idle) = _uiCheck('pre-shot $name');
      final until = DateTime.now().add(const Duration(seconds: 10));
      while (he && !idle && DateTime.now().isBefore(until)) {
        await _pumpFor(tester, const Duration(seconds: 5));
        (he, idle) = _uiCheck('pre-shot $name (waiting)');
      }
      if (!he) {
        _note('ABORT: UI not Hebrew before shot $name');
        File('$_dir/finished.txt').writeAsStringSync('fail');
        exit(5);
      }
      if (!idle) _note('NOTE: busy indicator still on screen at shot $name');
      final size = await windowManager.getSize();
      _note('ready $name window=${size.width.round()}x${size.height.round()} dpr=${tester.view.devicePixelRatio}');
      File('$_dir/ready_$name.txt').writeAsStringSync(name);
      await _waitUntil(
        tester,
        () => File('$_dir/done_$name.txt').existsSync(),
        timeout: const Duration(seconds: 90),
      );
    }

    // RTL: the tab start is its right side.
    Offset startOf(Rect r) => Offset(r.right - 3, r.center.dy);

    const i = 5;

    /// Resizes the window so that the inactive tab [i] is [target] px wide.
    Future<Rect> tune(double target, int count) async {
      var slot = tester.getRect(_slotsInBar().at(i));
      final size = await windowManager.getSize();
      final w = size.width + (target + 0.01 - slot.width) * (count - 1);
      await windowManager.setSize(Size(w, 700));
      await _pumpFor(tester, const Duration(seconds: 2));
      slot = tester.getRect(_slotsInBar().at(i));
      final s2 = await windowManager.getSize();
      _note('$_phase tune target=$target window=${s2.width.toStringAsFixed(1)}x${s2.height.round()} slot[$i]=${_r(slot)} width=${slot.width.toStringAsFixed(2)}');
      return slot;
    }

    void logSlot(String label, Rect slot, Offset pointer) {
      final xs = [
        for (final e in _allCloses().evaluate())
          if (slot.inflate(0.5).contains(tester.getRect(find.byWidget(e.widget)).center))
            tester.getRect(find.byWidget(e.widget)),
      ];
      final tab = tabs.state.tabs[i];
      _note('$label tab[$i] "${tab is CombinedTab ? 'split(${tab.rightTab.title}|${tab.leftTab.title})' : tab.title}" '
          'slot=${_r(slot)} width=${slot.width.toStringAsFixed(2)} selected=${i == tabs.state.currentTabIndex} '
          'pointer=${pointer.dx.toStringAsFixed(2)},${pointer.dy.toStringAsFixed(1)} X count=${xs.length} '
          '${[for (final c in xs) 'L${c.left.toStringAsFixed(2)} R${c.right.toStringAsFixed(2)} w=${c.width.toStringAsFixed(2)} underPointer=${c.contains(pointer)}']} '
          'tabX=${find.descendant(of: _titleBar(), matching: find.byTooltip('סגור כרטיסייה')).evaluate().length} '
          'paneX=${find.descendant(of: _titleBar(), matching: find.byTooltip('סגור חלונית')).evaluate().length}');
    }

    // RTL: the tab start is its right side; half a pixel inside it.
    Offset startEdge(Rect r) => Offset(r.right - 0.5, r.center.dy);

    // 1: a normal inactive tab narrower than 12 px.
    await openTabs(50);
    var slot = await tune(10, 50);
    await mouse.moveTo(startEdge(slot));
    await _pumpFor(tester, const Duration(seconds: 1));
    logSlot('$_phase/tiny', slot, startEdge(slot));
    File('$_dir/rect_tiny.txt').writeAsStringSync('${slot.left} ${slot.top} ${slot.width} ${slot.height}');
    await shot('tiny');
    await mouse.moveTo(const Offset(450, 400));
    await _pumpFor(tester, const Duration(seconds: 1));
    await windowManager.setSize(const Size(900, 700));
    await _pumpFor(tester, const Duration(seconds: 1));

    // 2: a split inactive tab exactly 20 px wide.
    await openTabs(24, splitAt: i);
    slot = await tune(20, 24);
    await mouse.moveTo(startEdge(slot));
    await _pumpFor(tester, const Duration(seconds: 1));
    logSlot('$_phase/split20', slot, startEdge(slot));
    File('$_dir/rect_split20.txt').writeAsStringSync('${slot.left} ${slot.top} ${slot.width} ${slot.height}');
    await shot('split20');

    await mouse.removePointer();
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
