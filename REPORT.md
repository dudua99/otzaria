DONE

# Real-app screenshots for PR #5646 (issue #2543) — "ספרים פתוחים" in the search scope menu — Linux

Captured from the real Otzaria Linux desktop binary (`flutter test integration_test/shots_5646_test.dart -d linux`, GTK runner on Xvfb :99 + openbox, Hebrew locale), window captured with ImageMagick `import -window` by shot_watch.sh. No widget-test rendering.

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
VERSION_ID="24.04"
arch: x86_64  nproc: 4  uid: 0  sudo: ok
               total        used        free      shared  buff/cache   available
Mem:              15           0          12           0           3          15
/dev/vda        252G   27G   43G  38% /
Build host: NATIVE Ubuntu 24.04 (not chroot, not docker), same workaround as the #5658 run (bookworm sonames added to /opt/wpe-sdk/lib)
Flutter 3.47.9 • channel stable • https://github.com/flutter/flutter.git
Framework • revision c197ca5199 (5 weeks ago) • 2026-10-29 10:10:20 -0400
Engine • hash 9e025265bef30b838c0c1b68cad19decf97048f2 (revision 89c39edfdf) (1 months ago) • 2026-10-27 19:51:20.000Z
Tools • Dart 3.13.7 • DevTools 2.60.0
rustc 1.100.1 (20ddd0171 2026-11-25)
cargo 1.100.1 (3acc79c0c 2026-11-05)
Ubuntu clang version 14.0.6
WPE runtime SDK 2.48.7 x86_64 (sha256 ca7e706c0ec2f66623fede2c369e3e13339448843e125f2ccd1553f4a3c4bcaf) in /opt/wpe-sdk
Font: NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
Locale: LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he (locale-gen he_IL.UTF-8); app settings language = system → Hebrew (nav rail logged Hebrew; forcing 'he' was not needed)
```

## Code
- BEFORE = upstream/dev `a022b343333d7c19b6dab7a1aea1a85fb657981c` (Otzaria/otzaria dev, fetched 2026-12-02)
- AFTER = local branch `shots-after` `185d3864328729bd5fe7e45dc4b20f2c21b41f66` = upstream/dev + cherry-picks (clean, no conflicts) of a6a965130 → 8ace29475, 193073d48 → 185d38643 (never pushed)
- Same Flutter 3.47.9, same library, same window 1280x800 at (0,0), DPR 1.0 (view=1280x800 physical).

## Library
- SeforimLibrary release `v41-20261126162443`. DB parts sha256 verified (9ab3a8f4…, ae0cd413…), whole f768b8f8… verified → `$HOME/.local/share/otzaria/books/seforim.db` (4,352,114,688 bytes).
- Search index parts sha256 verified (7420c6d0…, bcaaf635…), whole archive 2f5dbbec… verified; the tar has a top-level `index/` dir, extracted into `$HOME/.local/share/otzaria` → `/root/.local/share/otzaria/index` (53 files, 2.4G). library_loaded.marker touched.
- Guard in test: `AppPaths.getLibraryPath()` == `/root/.local/share/otzaria/books` (portable=false) — passed in both phases.

## State captured
- Tabs: all closed, then two TextBookTabs at index 0: "ברכות" (only exact match: תלמוד בבלי, סדר זרעים) and "שבת" (only exact match: תלמוד בבלי, סדר מועד); current tab = שבת.
- Search dialog opened the way a user does: tap on the IconButton of the navigation-rail item "חיפוש" (NavRailItem → _onNavTap → _handleSearchTabOpen → showDialog(SearchDialog)).
- Scope menu opened by tapping the scope field of SearchScopeMenuButton (it opens on focus), waited until the root rows were rendered.
- Light via UpdateThemeMode(ThemeMode.light), dark via UpdateThemeMode(ThemeMode.dark). DEBUG banner off, tour skipped, index auto-update off (UpdateIndexUpdateMode(off) → keyAutoUpdateIndex=false). Before every shot: 0 texts containing "אינדוקס", 0 progress indicators, 0 snackbars, 1 dialog (the search dialog).

## Result summary
- BEFORE: root rows = כל הספרים, ספרי יסוד, תקופה, … — no "ספרים פתוחים".
- AFTER (2 books open): row "ספרים פתוחים" at index 2, right after "ספרי יסוד", enabled, tooltip "הבחירה נלקחת מהספרים הפתוחים ברגע הלחיצה"; same in dark.
- AFTER selected: tapping it set the scope to exactly the two open books: {/תלמוד בבלי/סדר זרעים/id:103, /תלמוד בבלי/סדר מועד/id:104}; chip under the scope field = "2 פריטים". Menu stayed open after the tap (rows then begin with "נקה הכל"); closed with Escape before the shot.
- AFTER no books: dialog closed, CloseAllTabs (0 tabs), dialog + menu reopened, mouse hovered the row 1.5 s: enabled=false, tooltip "אין ספרים פתוחים" found on screen (1 Text). Note: the dialog remembered the previous scope (2 books), so this menu also shows "נקה הכל", the "היקפים שמורים" section and the chip "2 פריטים" — app behavior, not cleared on purpose.

## PNGs (branch qa-shots/5646-real, at root)
```
after_dark.png 1280x800 111207B
after_light.png 1280x800 113811B
after_none_light.png 1280x800 76532B
after_selected.png 1280x800 108195B
before_light.png 1280x800 112232B
menu_before_after.png 632x405 20879B
```
- `menu_before_after.png`: crop 316x405+668+242 of before_light (left) and after_light (right), +append. Rectangle from logged rects: scope field L676 T250 R976 B290; menu BEFORE L676 T294 R976 B595, AFTER L676 T294 R976 B639 (window coords = image coords).

## [SHOTS] log — BEFORE
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
language code=system locale=he LANG=he_IL.UTF-8
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
tabs closed; dark=false followSystem=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off
books 8270
exact "ברכות" matches: [ברכות [סדר זרעים | תלמוד בבלי, סדר זרעים]]
exact "שבת" matches: [שבת [סדר מועד | תלמוד בבלי, סדר מועד]]
open tabs: [TextBookTab:"ברכות" [סדר זרעים] index=0, TextBookTab:"שבת" [סדר מועד] index=0] current=1
opening search dialog via nav rail item "חיפוש" (found=1)
tapping the IconButton of NavRailItem "חיפוש" (found=1)
SearchDialog open=1 scopeButton=1
before/light nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
before/light menu rows in order: [כל הספרים, ספרי יסוד, תקופה, חז"ל, ראשונים, אחרונים, מחברי זמננו]
before/light "ספרים פתוחים" exists=false index=-1 (after "ספרי יסוד" at 1) enabled=null tooltip="null"
before/light menuRect=L676 T294 R976 B595 scopeField=L676 T250 R976 B290 chips=[] tabs=2 dark=false
before/light indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1
pre-shot light indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready light window=1280x800 view=1280x800 dpr=1.0
menu closed by Escape: panel=0 dialog=1
finished
```
watch.log (before):
```
11:03:27 watching /tmp/shots_before
11:05:20 captured light wid=8388611 size=1280x800
```

## [SHOTS] log — AFTER
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
language code=system locale=he LANG=he_IL.UTF-8
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
tabs closed; dark=false followSystem=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off
books 8270
exact "ברכות" matches: [ברכות [סדר זרעים | תלמוד בבלי, סדר זרעים]]
exact "שבת" matches: [שבת [סדר מועד | תלמוד בבלי, סדר מועד]]
open tabs: [TextBookTab:"ברכות" [סדר זרעים] index=0, TextBookTab:"שבת" [סדר מועד] index=0] current=1
opening search dialog via nav rail item "חיפוש" (found=1)
tapping the IconButton of NavRailItem "חיפוש" (found=1)
SearchDialog open=1 scopeButton=1
after/light nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
after/light menu rows in order: [כל הספרים, ספרי יסוד, ספרים פתוחים, תקופה, חז"ל, ראשונים, אחרונים, מחברי זמננו]
after/light "ספרים פתוחים" exists=true index=2 (after "ספרי יסוד" at 1) enabled=true tooltip="הבחירה נלקחת מהספרים הפתוחים ברגע הלחיצה"
after/light menuRect=L676 T294 R976 B639 scopeField=L676 T250 R976 B290 chips=[] tabs=2 dark=false
after/light indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1
pre-shot light indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready light window=1280x800 view=1280x800 dpr=1.0
menu closed by Escape: panel=0 dialog=1
after/dark nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
after/dark menu rows in order: [כל הספרים, ספרי יסוד, ספרים פתוחים, תקופה, חז"ל, ראשונים, אחרונים, מחברי זמננו]
after/dark "ספרים פתוחים" exists=true index=2 (after "ספרי יסוד" at 1) enabled=true tooltip="הבחירה נלקחת מהספרים הפתוחים ברגע הלחיצה"
after/dark menuRect=L676 T294 R976 B639 scopeField=L676 T250 R976 B290 chips=[] tabs=2 dark=true
after/dark indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1
pre-shot dark indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready dark window=1280x800 view=1280x800 dpr=1.0
menu closed by Escape: panel=0 dialog=1
tapping "ספרים פתוחים" found=1 selectedBefore={/}
after tap: panel=1 rows=[נקה הכל, כל הספרים, ספרי יסוד, ספרים פתוחים]
menu closed by Escape: panel=0 dialog=1
selected facets (2): {/תלמוד בבלי/סדר זרעים/id:103, /תלמוד בבלי/סדר מועד/id:104}
scope chips: [2 פריטים] scopeField=L676 T246 R976 B286 dialog=1 panel=0
after/selected indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1
pre-shot selected indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready selected window=1280x800 view=1280x800 dpr=1.0
dialog closed; tabs after CloseAllTabs=0
opening search dialog via nav rail item "חיפוש" (found=1)
tapping the IconButton of NavRailItem "חיפוש" (found=1)
SearchDialog open=1 scopeButton=1
after/none hover at Offset(857.2, 448.0) rowRect=L812 T438 R902 B458 exists=true enabled=false tooltip="אין ספרים פתוחים" tooltipTextOnScreen=1 selected=2
after/none nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
after/none menu rows in order: [נקה הכל, כל הספרים, ספרי יסוד, ספרים פתוחים, תקופה, חז"ל, ראשונים, אחרונים, מחברי זמננו, היקפים שמורים, שמור את הבחירה הנוכחית…]
after/none "ספרים פתוחים" exists=true index=3 (after "ספרי יסוד" at 2) enabled=false tooltip="אין ספרים פתוחים"
after/none menuRect=L676 T290 R976 B730 scopeField=L676 T246 R976 B286 chips=[2 פריטים] tabs=0 dark=false
after/none indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1
pre-shot none_light indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready none_light window=1280x800 view=1280x800 dpr=1.0
menu closed by Escape: panel=0 dialog=1
finished
```
watch.log (after):
```
11:05:28 watching /tmp/shots_after
11:07:18 captured light wid=8388611 size=1280x800
11:07:27 captured dark wid=8388611 size=1280x800
11:07:43 captured selected wid=8388611 size=1280x800
11:08:00 captured none_light wid=8388611 size=1280x800
```

## What did not go as planned
1. Environment: same as the #5658 run — native Ubuntu 24.04; WPE SDK needed the bookworm sonames (apt noble: libwoff1, libgstreamer-plugins-bad1.0-0, libgav1-1, libyuv0; lunar debs from old-releases.ubuntu.com: libicu72 72.1-3ubuntu2 (pool/main), libavif15 0.11.1-1ubuntu2 and libdav1d6 1.0.0-2 — these two are under pool/**universe**, not main; libjpeg.so.62 built from libjpeg-turbo 2.1.5, -DWITH_SIMD=OFF). `ldd` of libWPEWebKit/libWPEPlatform then had no missing libs and the build passed first time. api.github.com 403 → WPE script's release-URL fallback worked; sha matched. rustup preinstalled, `rustup update stable`.
2. prepare_native_build_dependencies.py's CMakeCache had no CMAKE_INSTALL_PREFIX at all; appended `CMAKE_INSTALL_PREFIX:PATH=<repo>/build/linux/x64/debug/bundle` before the first build — bundle landed in the right place.
3. Test iterations (BEFORE phase only, no shots produced by the failed runs): (a) TextBookTab bloc never reached TextBookLoaded because the reading screen was not shown — fixed by navigating to Screen.reading right after AddTab; (b) `UpdateIndexUpdateMode(off)` issued right at startup was overwritten by the first-run defaults (`_writeDefaultsToStorage` sets mode=all) — moved after the 10 s startup wait, logged as off/false; (c) tapping the nav rail *label* does nothing (only the IconButton has onPressed) — now taps the IconButton of the "חיפוש" NavRailItem. Final BEFORE and AFTER runs were each a single clean run (rc=0); only their PNGs/logs are published.
4. The welcome tour was visible on the very first launch (tapped "דלג — אגלה לבד"); in the final runs `tour visible: 0`.
5. watch.log has no "finished" line: run wrapper kills shot_watch.sh right after `flutter test` exits, a moment before it polls finished.txt. All shots were captured (see the `captured` lines).
6. Library update check logs a 403 from api.github.com (no network to the releases API); no UI toast resulted (checked before every shot).

## Test file used (local only, integration_test/shots_5646_test.dart)
```dart
// Local-only helper for the #5646 screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_5646_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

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
const _openBooks = 'ספרים פתוחים';
const _allBooks = 'כל הספרים';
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

/// (exists, enabled, tooltip) of the "ספרים פתוחים" row.
(bool, bool?, String?) _openRow() {
  if (_panel().evaluate().isEmpty) return (false, null, null);
  final t = find.descendant(of: _panel().first, matching: find.text(_openBooks));
  if (t.evaluate().isEmpty) return (false, null, null);
  final ink = find.ancestor(of: t.first, matching: find.byType(InkWell));
  final enabled = ink.evaluate().isEmpty
      ? null
      : (ink.evaluate().first.widget as InkWell).onTap != null;
  final tip = find.ancestor(of: t.first, matching: find.byType(Tooltip));
  final msg = tip.evaluate().isEmpty
      ? null
      : (tip.evaluate().first.widget as Tooltip).message;
  return (true, enabled, msg);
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

  testWidgets('open-books search scope (#5646) $_phase', timeout: Timeout.none, (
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

    final books = library.getAllBooks().whereType<TextBook>().toList();
    _note('books ${library.getAllBooks().length}');
    TextBook pick(String title) {
      final m = books.where((b) => b.title == title).toList();
      _note('exact "$title" matches: ${[for (final b in m) '${b.title} [${b.category?.title} | ${b.categoryPath}]']}');
      return m.firstWhere(
        (b) => '${b.categoryPath}${b.category?.title}'.contains('בבלי'),
        orElse: () => m.first,
      );
    }

    final berakhot = pick('ברכות');
    final shabbat = pick('שבת');
    for (final b in [berakhot, shabbat]) {
      final tab = TextBookTab(book: b, index: 0);
      tabs.add(AddTab(tab));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 4));
    _note('open tabs: ${[for (final t in tabs.state.tabs) '${t.runtimeType}:"${t.title}"${t is TextBookTab ? ' [${t.book.category?.title}] index=${t.index}' : ''}']} '
        'current=${tabs.state.currentTabIndex}');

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
        () => _menuRows().contains(_allBooks) && _menuRows().contains(_baseBooks),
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

    Future<void> logState(String label) async {
      final rows = _menuRows();
      final (exists, enabled, tip) = _openRow();
      final rect = _menuRect();
      final i = rows.indexOf(_openBooks);
      _note('$label nav rail labels: ${_navLabels()}');
      _note('$label menu rows in order: $rows');
      _note('$label "$_openBooks" exists=$exists index=$i '
          '(after "$_baseBooks" at ${rows.indexOf(_baseBooks)}) enabled=$enabled tooltip="$tip"');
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
    await logState('$_phase/light');
    await shot('light');

    if (_phase == 'after') {
      // dark theme, menu reopened
      await closeMenu();
      settings.add(const UpdateThemeMode(ThemeMode.dark));
      await _pumpFor(tester, const Duration(seconds: 3));
      await openMenu();
      await logState('after/dark');
      await shot('dark');
      await closeMenu();
      settings.add(const UpdateThemeMode(ThemeMode.light));
      await _pumpFor(tester, const Duration(seconds: 3));

      // select open books
      await openMenu();
      final btn = find.descendant(of: _panel().first, matching: find.text(_openBooks));
      final before = (tester.widget(find.byType(SearchScopeMenuButton)) as SearchScopeMenuButton).selected;
      _note('tapping "$_openBooks" found=${btn.evaluate().length} selectedBefore=$before');
      await tester.tap(btn.first);
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('after tap: panel=${_panel().evaluate().length} rows=${_menuRows().take(4).toList()}');
      await closeMenu();
      await _pumpFor(tester, const Duration(seconds: 2));
      final sel = (tester.widget(find.byType(SearchScopeMenuButton)) as SearchScopeMenuButton).selected;
      _note('selected facets (${sel.length}): $sel');
      _note('scope chips: ${_chips()} scopeField=${_r(tester.getRect(_scopeField().first))} '
          'dialog=${find.byType(SearchDialog).evaluate().length} panel=${_panel().evaluate().length}');
      _note('after/selected ${_noise()}');
      await shot('selected');

      // no open books
      final dlgCtx = tester.element(find.byType(SearchDialog));
      Navigator.of(dlgCtx).pop();
      await _waitUntil(
        tester,
        () => find.byType(SearchDialog).evaluate().isEmpty,
        timeout: const Duration(seconds: 20),
      );
      await _pumpFor(tester, const Duration(seconds: 2));
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('dialog closed; tabs after CloseAllTabs=${tabs.state.tabs.length}');
      await openDialog();
      await openMenu();
      final row = find.descendant(of: _panel().first, matching: find.text(_openBooks));
      final rowRect = tester.getRect(row.first);
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: rowRect.center);
      await mouse.moveTo(rowRect.center);
      await _pumpFor(tester, const Duration(milliseconds: 1500));
      final (exists, enabled, tip) = _openRow();
      final tipShown = tip == null ? 0 : find.text(tip).evaluate().length;
      _note('after/none hover at ${rowRect.center} rowRect=${_r(rowRect)} exists=$exists '
          'enabled=$enabled tooltip="$tip" tooltipTextOnScreen=$tipShown '
          'selected=${(tester.widget(find.byType(SearchScopeMenuButton)) as SearchScopeMenuButton).selected.length}');
      await logState('after/none');
      await shot('none_light');
      await mouse.removePointer();
    }

    await closeMenu();
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
