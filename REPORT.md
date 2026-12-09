DONE

# Real-app screenshots for #6944 (feat/search-filter-select-all-matching-6944) — Linux

Real Otzaria Linux desktop binary (`flutter test integration_test/shots_6944_test.dart -d linux`, Xvfb :99 1920x1080 + openbox), window captured by shot_watch.sh (ImageMagick import). No widget-test rendering.

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
arch x86_64 nproc 4
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
rustc 1.97.0 (2d8144b78 2026-07-07)
Ubuntu clang version 14.0.6
WPE runtime SDK 2.48.7 x86_64 in /opt/wpe-sdk + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5, WITH_SIMD=OFF)
NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he; RUST_BACKTRACE unset
```

## Code
- BEFORE = upstream/dev 34fbed7ebcf2d14c5eb48930278bb343240f806e
- AFTER = local shots-after-6944 391b9bd306ec58d3adba76426b820105c7132c33 = upstream/dev + cherry-picks of ac80c7d1d (test) and 2a8b90f58 (fix), clean (never pushed)
- Library v41-20261126162443 (DB + index, sha256 verified). Window 1280x800, DPR 1.0, light theme, tour skipped, auto-index off.

## State
Nav rail "חיפוש" → SearchDialog; tap the scope field of SearchScopeMenuButton (menu opens). The default selection {/} is cleared with the checkbox of "כל הספרים" (selected={}), then 'הגר"א' is typed into the scope field. AFTER also taps the new row "סמן הכל".

## Result
- BEFORE: no "סמן הכל" row; every match has its own checkbox.
- AFTER filtered: first row "סמן הכל" [false], then the same rows.
- AFTER selected: one tap → "סמן הכל" [true], 21 facets selected (all matching books/folders; chip "21 פריטים"). The two author rows (רבי אברהם אחי הגר"א, רבנו אליהו [הגר"א] ...) stay unticked: authors are AND-dimensions, not part of select-all.

## PNGs (qa-shots/6944-real 57deaccd6c820bbf7c9a35528a37ed349bcddef1)
```
after_filtered.png 1280x800
after_selected.png 1280x800
before_filtered.png 1280x800
scope_menu_before_after.png 930x500
```
scope_menu_before_after.png = crop 310x500+671+240 of (left→right) after_selected, after_filtered, before_filtered (+append).

## [SHOTS] log — before
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 1
language code=system locale=he LANG=he_IL.UTF-8
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
tabs closed; dark=false followSystem=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off
books 8270
opening search dialog via nav rail item "חיפוש" (found=1)
tapping the IconButton of NavRailItem "חיפוש" (found=1)
SearchDialog open=1 scopeButton=1
root rows: [כל הספרים [true], ספרי יסוד [false], חז"ל [false], גאונים [false], ראשונים [false], אחרונים [false], מחברי זמננו [false], שמור את הבחירה הנוכחית… [nobox]] selected={/}
cleared: selected={} rows=[כל הספרים [false], ספרי יסוד [false], חז"ל [false], גאונים [false], ראשונים [false], אחרונים [false], מחברי זמננו [false], שמור את הבחירה הנוכחית… [nobox]]
before/filtered nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
before/filtered rows: [רבי אברהם אחי הגר"א [false], רק [nobox], רבנו אליהו [הגר"א] ב"ר שלמה זלמן מווילנה [false], רק [nobox], הגר״א [false], רק [nobox], הגר"א על פרקי אבות [false], רק [nobox], הגר"א על סדר עולם רבה [false], רק [nobox], ספרא דצניעותא עם ביאור הגר״א [false], רק [nobox], תקוני הזהר מסודר על פי הגר״א [false], רק [nobox], אגרת הגר"א [false], רק [nobox], ביאור הגר״א [false], רק [nobox], שמור את הבחירה הנוכחית… [nobox]]
before/filtered "סמן הכל" exists=false check=null
before/filtered selected(0)=[]
before/filtered menuRect=L676 T294 R976 B734 scopeField=L676 T250 R976 B290 chips=[] tabs=0 dark=false
before/filtered indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1
pre-shot filtered indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready filtered window=1280x800 view=1280x800 dpr=1.0
finished
```
## watch.log before
```
08:21:58 watching /tmp/w/shots_before
08:25:10 captured filtered wid=8388611 size=1280x800
08:25:10 finished
```

## [SHOTS] log — after
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
language code=system locale=he LANG=he_IL.UTF-8
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
tabs closed; dark=false followSystem=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off
books 8270
opening search dialog via nav rail item "חיפוש" (found=1)
tapping the IconButton of NavRailItem "חיפוש" (found=1)
SearchDialog open=1 scopeButton=1
root rows: [כל הספרים [true], ספרי יסוד [false], חז"ל [false], גאונים [false], ראשונים [false], אחרונים [false], מחברי זמננו [false], שמור את הבחירה הנוכחית… [nobox]] selected={/}
cleared: selected={} rows=[כל הספרים [false], ספרי יסוד [false], חז"ל [false], גאונים [false], ראשונים [false], אחרונים [false], מחברי זמננו [false], שמור את הבחירה הנוכחית… [nobox]]
after/filtered nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
after/filtered rows: [סמן הכל [false], רבי אברהם אחי הגר"א [false], רק [nobox], רבנו אליהו [הגר"א] ב"ר שלמה זלמן מווילנה [false], רק [nobox], הגר״א [false], רק [nobox], הגר"א על פרקי אבות [false], רק [nobox], הגר"א על סדר עולם רבה [false], רק [nobox], ספרא דצניעותא עם ביאור הגר״א [false], רק [nobox], תקוני הזהר מסודר על פי הגר״א [false], רק [nobox], אגרת הגר"א [false], רק [nobox], שמור את הבחירה הנוכחית… [nobox]]
after/filtered "סמן הכל" exists=true check=false
after/filtered selected(0)=[]
after/filtered menuRect=L676 T294 R976 B734 scopeField=L676 T250 R976 B290 chips=[] tabs=0 dark=false
after/filtered indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1
pre-shot filtered indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready filtered window=1280x800 view=1280x800 dpr=1.0
tapping "סמן הכל" found=1
after/selected nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
after/selected rows: [נקה הכל [nobox], סמן הכל [true], רבי אברהם אחי הגר"א [false], רק [nobox], רבנו אליהו [הגר"א] ב"ר שלמה זלמן מווילנה [false], רק [nobox], הגר״א [true], רק [nobox], הגר"א על פרקי אבות [true], רק [nobox], הגר"א על סדר עולם רבה [true], רק [nobox], ספרא דצניעותא עם ביאור הגר״א [true], רק [nobox], תקוני הזהר מסודר על פי הגר״א [true], רק [nobox], שמור את הבחירה הנוכחית… [nobox]]
after/selected "סמן הכל" exists=true check=true
after/selected selected(21)=[/קבלה/זהר/id:6121, /קבלה/זהר/id:7974, /קבלה/זהר/id:7973, /קבלה/זהר/id:3026, /קבלה/זהר/id:3022, /קבלה/זהר/id:7461, /משנה/אחרונים/הגר״א, /תנ״ך/אחרונים/id:8567]
after/selected menuRect=L676 T294 R976 B734 scopeField=L676 T246 R976 B286 chips=[21 פריטים] tabs=0 dark=false
after/selected indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1
after/selected all selected facets (21): [/קבלה/זהר/id:6121, /קבלה/זהר/id:7974, /קבלה/זהר/id:7973, /קבלה/זהר/id:3026, /קבלה/זהר/id:3022, /קבלה/זהר/id:7461, /משנה/אחרונים/הגר״א, /תנ״ך/אחרונים/id:8567, /קבלה/ספר יצירה/id:3051, /תנ״ך/אחרונים/פירוש הגרא, /ספרי מוסר/אחרונים/id:3767, /ספרי מוסר/אחרונים/id:6099, /תלמוד בבלי/אחרונים/id:8153, /תלמוד בבלי/אחרונים/id:7278, /קבלה/ספר יצירה/מפרשים/id:3049, /תנ״ך/אחרונים/אדרת אליהו/id:3474, /הלכה/שולחן ערוך/מפרשים/ביאור הגר״א, /מדרש/אגדה/סדר עולם רבה/מפרשים/id:3127, /תלמוד בבלי/מפרשים על המסכתות הקטנות/נוסחת הגר״א, /תלמוד ירושלמי/מפרשים/ביאור הגר״א על תלמוד ירושלמי, /הלכה/משנה תורה/מפרשים/חידושים ומקורים מהרב זלמן מווילנא/ספר מדע/id:4336]
pre-shot selected indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready selected window=1280x800 view=1280x800 dpr=1.0
finished
```
## watch.log after
```
08:25:23 watching /tmp/w/shots_after
08:27:13 captured filtered wid=8388611 size=1280x800
08:27:20 captured selected wid=8388611 size=1280x800
08:27:21 finished
```

## Test file (local only, integration_test/shots_6944_test.dart)
```dart
// Local-only helper for the #6944 screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_6944_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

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
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:otzaria/search/view/search_scope_menu.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/navigation/nav_rail_column.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria_icons/otzaria_icons.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _allBooks = 'כל הספרים';
const _selectAll = 'סמן הכל';
const _filter = 'הגר"א';
const _baseBooks = 'ספרי יסוד';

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

final _letters = RegExp(r'[֐-׿A-Za-z0-9]');

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

/// Hebrew labels of the navigation rail.
List<String> _navLabels() {
  final rail = find.byType(NavRailColumn);
  if (rail.evaluate().isEmpty) return const ['<no NavRailColumn>'];
  return [
    for (final e in find
        .descendant(of: rail.first, matching: find.byType(Text))
        .evaluate())
      ((e.widget as Text).data ?? '').trim(),
  ].where((t) => _letters.hasMatch(t)).toList();
}

/// Texts that indicate indexing progress / toasts.
String _noise() {
  final idx = find.textContaining('אינדוקס').evaluate().length;
  final prog = find.byType(LinearProgressIndicator).evaluate().length +
      find.byType(CircularProgressIndicator).evaluate().length;
  final snacks = find.byType(SnackBar).evaluate().length;
  return 'indexingTexts=$idx progressIndicators=$prog snackbars=$snacks '
      'dialogs=${find.byType(Dialog).evaluate().length}';
}

Finder _panel() => find.byWidgetPredicate(
  (w) => w.runtimeType.toString() == '_ScopeMenuPanel',
);

Finder _scopeField() => find.descendant(
  of: find.byType(SearchScopeMenuButton),
  matching: find.byType(TextField),
);

/// Rows of the open scope menu, in order (texts inside the panel).
List<String> _menuRows() {
  if (_panel().evaluate().isEmpty) return const [];
  return [
    for (final e in find
        .descendant(of: _panel().first, matching: find.byType(Text))
        .evaluate())
      if (_rectOf(e) != null) ((e.widget as Text).data ?? '').trim(),
  ].where((t) => _letters.hasMatch(t)).toList();
}

/// The Material that hosts the panel (menu rectangle incl. border).
Rect? _menuRect() {
  if (_panel().evaluate().isEmpty) return null;
  final mat = find.ancestor(of: _panel().first, matching: find.byType(Material));
  if (mat.evaluate().isEmpty) return _rectOf(_panel().evaluate().first);
  return _rectOf(mat.evaluate().first);
}

/// Checkbox value of the row labelled [label] in the open menu.
(bool, bool?) _rowCheck(String label) {
  if (_panel().evaluate().isEmpty) return (false, null);
  final t = find.descendant(of: _panel().first, matching: find.text(label));
  if (t.evaluate().isEmpty) return (false, null);
  final ink = find.ancestor(of: t.first, matching: find.byType(InkWell));
  final box = find.descendant(of: ink.first, matching: find.byType(Checkbox));
  if (box.evaluate().isEmpty) return (true, null);
  return (true, (box.evaluate().first.widget as Checkbox).value);
}

/// Every visible row of the open menu with its checkbox value.
List<String> _rowsWithChecks() {
  if (_panel().evaluate().isEmpty) return const [];
  final out = <String>[];
  for (final e in find
      .descendant(of: _panel().first, matching: find.byType(InkWell))
      .evaluate()) {
    if (_rectOf(e) == null) continue;
    final texts = [
      for (final t in find
          .descendant(of: find.byWidget(e.widget), matching: find.byType(Text))
          .evaluate())
        ((t.widget as Text).data ?? '').trim(),
    ].where((t) => _letters.hasMatch(t)).toList();
    if (texts.isEmpty) continue;
    final box = find.descendant(
      of: find.byWidget(e.widget),
      matching: find.byType(Checkbox),
    );
    final v = box.evaluate().isEmpty
        ? 'nobox'
        : '${(box.evaluate().first.widget as Checkbox).value}';
    out.add('${texts.first} [$v]');
  }
  return out;
}

List<String> _chips() => [
  for (final e in find
      .descendant(
        of: find.byType(SearchScopeMenuButton),
        matching: find.byType(InputChip),
      )
      .evaluate())
    for (final t in find
        .descendant(of: find.byWidget(e.widget), matching: find.byType(Text))
        .evaluate())
      ((t.widget as Text).data ?? '').trim(),
];

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('search scope select-all matches (#6944) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false; // no DEBUG ribbon
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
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
    final library = await DataRepository.instance.library;
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    // after first-run defaults were written (they reset the index mode to all)
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('language code=${settings.state.settingsLanguageCode} '
        'locale=${Platform.localeName} LANG=${Platform.environment['LANG']}');
    var nav = _navLabels();
    _note('nav rail labels: $nav');
    if (!nav.contains('ספרייה')) {
      settings.add(const UpdateSettingsLanguageCode('he'));
      await _pumpFor(tester, const Duration(seconds: 2));
      nav = _navLabels();
      _note('forced language he; nav rail labels: $nav');
    }
    settings.add(const UpdateThemeMode(ThemeMode.light));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('tabs closed; dark=${settings.state.isDarkMode} '
        'followSystem=${settings.state.followSystemTheme} '
        'autoUpdateIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)} '
        'indexUpdateMode=${IndexUpdateMode.readStored()}');

    _note('books ${library.getAllBooks().length}');
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
    await _pumpFor(tester, const Duration(seconds: 2));

    Future<void> openDialog() async {
      final rail = find.byType(NavRailColumn);
      final label = find.descendant(of: rail.first, matching: find.text('חיפוש'));
      _note('opening search dialog via nav rail item "חיפוש" (found=${label.evaluate().length})');
      final item = find.ancestor(of: label, matching: find.byType(NavRailItem));
      final btn = find.descendant(of: item, matching: find.byType(IconButton));
      if (btn.evaluate().isNotEmpty) {
        _note('tapping the IconButton of NavRailItem "חיפוש" (found=${btn.evaluate().length})');
        await tester.tap(btn.first);
      } else {
        final icon = find.descendant(
          of: rail.first,
          matching: find.byIcon(OtzariaIcons.search_24_regular),
        );
        _note('nav label not a Text; tapping search icon (found=${icon.evaluate().length})');
        await tester.tap(icon.first);
      }
      await _waitUntil(
        tester,
        () => find.byType(SearchDialog).evaluate().isNotEmpty,
        timeout: const Duration(seconds: 30),
      );
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('SearchDialog open=${find.byType(SearchDialog).evaluate().length} '
          'scopeButton=${find.byType(SearchScopeMenuButton).evaluate().length}');
    }

    Future<void> openMenu() async {
      if (_panel().evaluate().isEmpty) {
        await tester.tap(_scopeField().first);
      }
      await _waitUntil(
        tester,
        () => _menuRows().contains(_allBooks) || _menuRows().contains('נקה הכל'),
        timeout: const Duration(seconds: 60),
        throwOnTimeout: false,
      );
      await _pumpFor(tester, const Duration(seconds: 2));
    }

    Future<void> closeMenu() async {
      if (_panel().evaluate().isEmpty) return;
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 600));
      _note('menu closed by Escape: panel=${_panel().evaluate().length} '
          'dialog=${find.byType(SearchDialog).evaluate().length}');
    }

    Set<String> selected() =>
        (tester.widget(find.byType(SearchScopeMenuButton))
                as SearchScopeMenuButton)
            .selected;

    Future<void> logState(String label) async {
      final rect = _menuRect();
      final (exists, check) = _rowCheck(_selectAll);
      _note('$label nav rail labels: ${_navLabels()}');
      _note('$label rows: ${_rowsWithChecks()}');
      _note('$label "$_selectAll" exists=$exists check=$check');
      _note('$label selected(${selected().length})=${selected().take(8).toList()}');
      _note('$label menuRect=${rect == null ? '-' : _r(rect)} '
          'scopeField=${_scopeField().evaluate().isEmpty ? '-' : _r(tester.getRect(_scopeField().first))} '
          'chips=${_chips()} tabs=${tabs.state.tabs.length} dark=${settings.state.isDarkMode}');
      _note('$label ${_noise()}');
    }

    Future<void> shot(String name) async {
      await _pumpFor(tester, const Duration(seconds: 3));
      final size = await windowManager.getSize();
      final view = tester.view;
      _note('pre-shot $name ${_noise()} nav=${_navLabels()}');
      _note(
        'ready $name window=${size.width.round()}x${size.height.round()} '
        'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}',
      );
      File('$_dir/ready_$name.txt').writeAsStringSync(name);
      await _waitUntil(
        tester,
        () => File('$_dir/done_$name.txt').existsSync(),
        timeout: const Duration(seconds: 90),
      );
    }

    await openDialog();
    await openMenu();
    _note('root rows: ${_rowsWithChecks()} selected=${selected()}');
    // Start from an empty selection, as a user who unticks "כל הספרים".
    if (selected().isNotEmpty) {
      final clear = find.descendant(of: _panel().first, matching: find.text('נקה הכל'));
      if (clear.evaluate().isNotEmpty) {
        await tester.tap(clear.first);
      } else {
        final t = find.descendant(of: _panel().first, matching: find.text(_allBooks));
        final ink = find.ancestor(of: t.first, matching: find.byType(InkWell));
        await tester.tap(find.descendant(of: ink.first, matching: find.byType(Checkbox)).first);
      }
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    _note('cleared: selected=${selected()} rows=${_rowsWithChecks()}');
    await tester.enterText(_scopeField().first, _filter);
    await _waitUntil(
      tester,
      () => _menuRows().any((r) => r.contains('הגר')),
      timeout: const Duration(seconds: 90),
      throwOnTimeout: false,
    );
    await _pumpFor(tester, const Duration(seconds: 3));
    await logState('$_phase/filtered');
    await shot('filtered');

    if (_phase == 'after') {
      final row = find.descendant(of: _panel().first, matching: find.text(_selectAll));
      _note('tapping "$_selectAll" found=${row.evaluate().length}');
      await tester.tap(row.first);
      await _pumpFor(tester, const Duration(seconds: 3));
      await logState('after/selected');
      _note('after/selected all selected facets (${selected().length}): ${selected().toList()}');
      await shot('selected');
    }

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
