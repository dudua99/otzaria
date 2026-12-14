DONE

# studys — real-app nav-rail shots: study (עיון) icon candidates A/B/C vs current and PR #12 (otzaria_icons#12)

- Ubuntu 24.04 native x86_64, 4 CPU, Flutter 3.50.1, rustc 1.100.1 (20ddd0171 2026-11-25), WPE 2.48.7 + lunar libs + libjpeg62 (SHOTS.md recipe, nothing new)
- Xvfb 1920x1080 + openbox, LANG=he_IL.UTF-8; window 1280x800, DPR 1; library v41-20261126162443 (no search index)
- App: upstream/dev 85421b55e7b2ccb113877cf31895a0b3ebc27db3, NO app code change. Per phase a LOCAL uncommitted pubspec change of the otzaria_icons git url/ref (reverted after each run; nothing committed):
  - cur  = Otzaria/otzaria_icons 252787989c3aa68684a4997af34c8c8c1d0ff7a3 (dev pin) — bundle font sha256 b06c054f…
  - pr12 = dudua99/otzaria_icons f4ac69ca7792fec84aae20279bf44e754cea5430 (PR #12 fix/nav-icons-flat-no-pdf-flip) — 5af2211f…
  - A    = dudua99/otzaria_icons 0055c944604fbdf0f4fd1ad7e12dff69e85c5707 (study/cand-a) — 4b7397fc…
  - B    = dudua99/otzaria_icons 1bf3211a5f1347080ebe4b4ffd15cbd0763c395d (study/cand-b) — 0fdb8b5b…
  - C    = dudua99/otzaria_icons 019f8dc0fa9a6c0a76c2b49fce86eec6946b532a (study/cand-c) — e97af2e8…
  Each bundle's otzaria_icons.otf sha256 = that branch's lib/fonts/otzaria_icons.otf (checked), all compiled cleanly.

## Files
- `<ph>_<state>_<theme>.png` (ph = cur|pr12|A|B|C; state library = ספרייה selected, עיון unselected; reading = עיון selected with בראשית open): full window 1280x800
- `crop_<ph>_<state>_<theme>.png`: nav rail rect 74x330+1206+40 (from the NavRailItem union rect in the log; the 6 nav items), scaled 2x with point filter → 148x660
- `sheet_<state>_<theme>.png` (4 sheets, 760x682): the 5 crops side by side in order cur | pr12 | A | B | C, Latin label under each
- `font_study_glyphs.png` (1720x350): font-level, no app: study glyph regular+filled, black on white and white on #303030, at 16/20/24/32/48 px, columns cur|pr12|A|B|C (fontTools cmap + Pillow from each branch's otf)
- `font_nav_context_24px.png` (440x990): book_search (איתור) | study | search glyphs regular+filled at 24 px per variant, both themes (ספרייה is a FluentIcons glyph, not in this font, so איתור is the left neighbour)

## Pixel checks (no image was viewed)
- Crop diff bbox (2x crop px): pr12~A (54,292)-(94,332), A~B (54,296)-(94,322), B~C (54,318)-(94,328): candidates differ from PR #12 and each other ONLY in the עיון item; cur~A spans y 290–466 (study + search, as PR #12 also changes search).
- Changed pixels vs cur (AE, crop): library_light pr12 2212 A 2352 B 2312 C 2296; reading_light pr12 2472 A 2324 B 2320 C 2324 (dark the same within 8).

## Raw ink % of the study glyph at 24 px
Font level (black on white, 24x24 render; dark rows include the grey background so are not comparable across themes):
```
font_study_glyphs.png light otzaria_icon_2_page_24_regular cur 24px ink%=26.63
font_study_glyphs.png light otzaria_icon_2_page_24_regular pr12 24px ink%=19.45
font_study_glyphs.png light otzaria_icon_2_page_24_regular A 24px ink%=29.71
font_study_glyphs.png light otzaria_icon_2_page_24_regular B 24px ink%=23.00
font_study_glyphs.png light otzaria_icon_2_page_24_regular C 24px ink%=21.19
font_study_glyphs.png light otzaria_icon_2_page_24_filled cur 24px ink%=58.77
font_study_glyphs.png light otzaria_icon_2_page_24_filled pr12 24px ink%=34.68
font_study_glyphs.png light otzaria_icon_2_page_24_filled A 24px ink%=47.62
font_study_glyphs.png light otzaria_icon_2_page_24_filled B 24px ink%=40.92
font_study_glyphs.png light otzaria_icon_2_page_24_filled C 24px ink%=39.11
```
In the app (24x24 box 1231,184–1255,208 around the עיון glyph, mean |pixel−rail bg| luminance; the selected state includes the selection indicator behind the glyph):
```
in-app study glyph 24x24 box (1231, 184, 1255, 208) library_light (bg=233): cur=14.09 pr12=10.26 A=15.68 B=12.07 C=11.10
in-app study glyph 24x24 box (1231, 184, 1255, 208) reading_light (bg=233): cur=36.85 pr12=23.03 A=30.87 B=26.92 C=25.87
in-app study glyph 24x24 box (1231, 184, 1255, 208) library_dark (bg=42): cur=15.82 pr12=11.31 A=17.55 B=13.63 C=12.57
in-app study glyph 24x24 box (1231, 184, 1255, 208) reading_dark (bg=42): cur=49.46 pr12=33.49 A=41.37 B=36.99 C=35.79
```
## cur log
```
paths lib=/root/.local/share/otzaria/books expected=/root/.local/share/otzaria/books
tour visible: 1
books 8270 book=בראשית
library_light: screen=Screen.library brightness=Brightness.light railLabels=[ספרייה*, איתור, עיון, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=2 progress=0 snackbars=0 dialogs=0
ready library_light window=1280x800
reading tab loaded book=בראשית
reading_light: screen=Screen.reading brightness=Brightness.light railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=2 progress=0 snackbars=0 dialogs=0
ready reading_light window=1280x800
library_dark: screen=Screen.library brightness=Brightness.dark railLabels=[ספרייה*, איתור, עיון, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=2 progress=0 snackbars=0 dialogs=0
ready library_dark window=1280x800
reading tab loaded book=בראשית
reading_dark: screen=Screen.reading brightness=Brightness.dark railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=2 progress=0 snackbars=0 dialogs=0
ready reading_dark window=1280x800
finished
20:20:21 watching /tmp/shots_cur
20:24:44 captured library_light wid=8388611 size=1280x800
20:24:57 captured reading_light wid=8388611 size=1280x800
20:25:05 captured library_dark wid=8388611 size=1280x800
20:25:16 captured reading_dark wid=8388611 size=1280x800
20:25:17 finished
```
## pr12 log
```
paths lib=/root/.local/share/otzaria/books expected=/root/.local/share/otzaria/books
tour visible: 0
books 8270 book=בראשית
library_light: screen=Screen.library brightness=Brightness.light railLabels=[ספרייה*, איתור, עיון, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready library_light window=1280x800
reading tab loaded book=בראשית
reading_light: screen=Screen.reading brightness=Brightness.light railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready reading_light window=1280x800
library_dark: screen=Screen.library brightness=Brightness.dark railLabels=[ספרייה*, איתור, עיון, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready library_dark window=1280x800
reading tab loaded book=בראשית
reading_dark: screen=Screen.reading brightness=Brightness.dark railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready reading_dark window=1280x800
finished
20:25:38 watching /tmp/shots_pr12
20:27:50 captured library_light wid=8388611 size=1280x800
20:28:01 captured reading_light wid=8388611 size=1280x800
20:28:09 captured library_dark wid=8388611 size=1280x800
20:28:20 captured reading_dark wid=8388611 size=1280x800
20:28:21 finished
```
## A log
```
paths lib=/root/.local/share/otzaria/books expected=/root/.local/share/otzaria/books
tour visible: 0
books 8270 book=בראשית
library_light: screen=Screen.library brightness=Brightness.light railLabels=[ספרייה*, איתור, עיון, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready library_light window=1280x800
reading tab loaded book=בראשית
reading_light: screen=Screen.reading brightness=Brightness.light railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready reading_light window=1280x800
library_dark: screen=Screen.library brightness=Brightness.dark railLabels=[ספרייה*, איתור, עיון, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready library_dark window=1280x800
reading tab loaded book=בראשית
reading_dark: screen=Screen.reading brightness=Brightness.dark railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready reading_dark window=1280x800
finished
20:28:23 watching /tmp/shots_A
20:30:19 captured library_light wid=8388611 size=1280x800
20:30:30 captured reading_light wid=8388611 size=1280x800
20:30:38 captured library_dark wid=8388611 size=1280x800
20:30:48 captured reading_dark wid=8388611 size=1280x800
20:30:48 finished
```
## B log
```
paths lib=/root/.local/share/otzaria/books expected=/root/.local/share/otzaria/books
tour visible: 0
books 8270 book=בראשית
library_light: screen=Screen.library brightness=Brightness.light railLabels=[ספרייה*, איתור, עיון, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready library_light window=1280x800
reading tab loaded book=בראשית
reading_light: screen=Screen.reading brightness=Brightness.light railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready reading_light window=1280x800
library_dark: screen=Screen.library brightness=Brightness.dark railLabels=[ספרייה*, איתור, עיון, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready library_dark window=1280x800
reading tab loaded book=בראשית
reading_dark: screen=Screen.reading brightness=Brightness.dark railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready reading_dark window=1280x800
finished
20:30:51 watching /tmp/shots_B
20:32:52 captured library_light wid=8388611 size=1280x800
20:33:03 captured reading_light wid=8388611 size=1280x800
20:33:11 captured library_dark wid=8388611 size=1280x800
20:33:22 captured reading_dark wid=8388611 size=1280x800
20:33:22 finished
```
## C log
```
paths lib=/root/.local/share/otzaria/books expected=/root/.local/share/otzaria/books
tour visible: 0
books 8270 book=בראשית
library_light: screen=Screen.library brightness=Brightness.light railLabels=[ספרייה*, איתור, עיון, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready library_light window=1280x800
reading tab loaded book=בראשית
reading_light: screen=Screen.reading brightness=Brightness.light railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready reading_light window=1280x800
library_dark: screen=Screen.library brightness=Brightness.dark railLabels=[ספרייה*, איתור, עיון, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready library_dark window=1280x800
reading tab loaded book=בראשית
reading_dark: screen=Screen.reading brightness=Brightness.dark railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] navDestinations=0 navRect=1206,40,74x760 indexingTexts=0 progress=0 snackbars=0 dialogs=0
ready reading_dark window=1280x800
finished
20:33:25 watching /tmp/shots_C
20:35:26 captured library_light wid=8388611 size=1280x800
20:35:37 captured reading_light wid=8388611 size=1280x800
20:35:45 captured library_dark wid=8388611 size=1280x800
20:35:56 captured reading_dark wid=8388611 size=1280x800
20:35:56 finished
```
## PNGs
```
A_library_dark.png 1280x800
A_library_light.png 1280x800
A_reading_dark.png 1280x800
A_reading_light.png 1280x800
B_library_dark.png 1280x800
B_library_light.png 1280x800
B_reading_dark.png 1280x800
B_reading_light.png 1280x800
C_library_dark.png 1280x800
C_library_light.png 1280x800
C_reading_dark.png 1280x800
C_reading_light.png 1280x800
crop_A_library_dark.png 148x660
crop_A_library_light.png 148x660
crop_A_reading_dark.png 148x660
crop_A_reading_light.png 148x660
crop_B_library_dark.png 148x660
crop_B_library_light.png 148x660
crop_B_reading_dark.png 148x660
crop_B_reading_light.png 148x660
crop_C_library_dark.png 148x660
crop_C_library_light.png 148x660
crop_C_reading_dark.png 148x660
crop_C_reading_light.png 148x660
crop_cur_library_dark.png 148x660
crop_cur_library_light.png 148x660
crop_cur_reading_dark.png 148x660
crop_cur_reading_light.png 148x660
crop_pr12_library_dark.png 148x660
crop_pr12_library_light.png 148x660
crop_pr12_reading_dark.png 148x660
crop_pr12_reading_light.png 148x660
cur_library_dark.png 1280x800
cur_library_light.png 1280x800
cur_reading_dark.png 1280x800
cur_reading_light.png 1280x800
font_nav_context_24px.png 440x990
font_study_glyphs.png 1720x350
pr12_library_dark.png 1280x800
pr12_library_light.png 1280x800
pr12_reading_dark.png 1280x800
pr12_reading_light.png 1280x800
sheet_library_dark.png 760x682
sheet_library_light.png 760x682
sheet_reading_dark.png 760x682
sheet_reading_light.png 760x682
```
## Not as planned
- cur ran first (app's first start): an 'אינדוקס' note (indexingTexts=2) is on screen in cur full shots (no index installed; accepted per SHOTS.md); 0 in all other phases. It is outside the nav rail, crops/sheets unaffected.
- Crop is y=40..370 of the rail (the 6 nav items), as in icons11s.

## Test file (integration_test/shots_studys_test.dart, local only, never committed)
```dart
// Local-only helper for the otzaria_icons#12 study-icon real-app screenshots (never committed).
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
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
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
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

String _r(Rect r) =>
    '${r.left.round()},${r.top.round()},${r.width.round()}x${r.height.round()}';

void _state(WidgetTester tester, String name) {
  final items = find.byType(NavRailItem).evaluate().toList();
  final labels = [
    for (final e in items)
      '${(e.widget as NavRailItem).label}${(e.widget as NavRailItem).isSelected ? '*' : ''}',
  ];
  Rect? union;
  for (final e in items) {
    final ro = e.renderObject;
    if (ro is RenderBox && ro.hasSize) {
      final r = ro.localToGlobal(Offset.zero) & ro.size;
      union = union == null ? r : union.expandToInclude(r);
    }
  }
  final dests = find.byType(NavigationDestination).evaluate().length;
  final indexing = find
      .byWidgetPredicate(
        (w) => w is Text && (w.data ?? '').contains('אינדוקס'),
      )
      .evaluate()
      .length;
  final progress = find.byType(ProgressIndicator).evaluate().length;
  final snack = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(Dialog).evaluate().length;
  final nav = tester.element(find.byType(App)).read<NavigationBloc>().state;
  final dark = Theme.of(tester.element(find.byType(NavRailItem).first)).brightness;
  _note(
    '$name: screen=${nav.currentScreen} brightness=$dark railLabels=$labels '
    'navDestinations=$dests navRect=${union == null ? 'none' : _r(union)} '
    'indexingTexts=$indexing progress=$progress snackbars=$snack dialogs=$dialogs',
  );
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  _state(tester, name);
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

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('study icon candidates (otzaria_icons#12)', timeout: Timeout.none, (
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
    _note('paths lib=$libPath expected=$expected');
    if (libPath != expected) {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    final navBloc = ctx.read<NavigationBloc>();
    final library = await DataRepository.instance.library;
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
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    settings.add(const UpdateFollowSystemTheme(false));

    final books = library.getAllBooks();
    final book = books.whereType<TextBook>().firstWhere(
      (b) => b.title == 'בראשית',
    );
    _note('books ${books.length} book=${book.title}');

    for (final dark in [false, true]) {
      final t = dark ? 'dark' : 'light';
      settings.add(UpdateDarkMode(dark));
      tabs.add(CloseAllTabs());
      navBloc.add(const NavigateToScreen(Screen.library));
      await _pumpFor(tester, const Duration(seconds: 4));
      await _shot(tester, 'library_$t');

      final tab = TextBookTab(book: book, index: 0);
      tabs.add(AddTab(tab));
      navBloc.add(const NavigateToScreen(Screen.reading));
      await _waitUntil(tester, () => tab.blocState is TextBookLoaded);
      await _pumpFor(tester, const Duration(seconds: 6));
      _note('reading tab loaded book=${book.title}');
      await _shot(tester, 'reading_$t');

    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
## Scripts
```bash
#!/usr/bin/env bash
# usage: phase.sh <name> <url> <ref>
set -u
N=$1; URL=$2; REF=$3
cd /home/user/otzaria
export PATH=/opt/flutter/bin:$PATH DISPLAY=:99 LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
export WPE_SDK=/opt/wpe-sdk PKG_CONFIG_PATH=/opt/wpe-sdk/lib/pkgconfig LD_LIBRARY_PATH=/opt/wpe-sdk/lib LIBRARY_PATH=/opt/wpe-sdk/lib JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64 CC=clang CXX=clang++ CFLAGS=-Wno-error=unknown-warning-option CXXFLAGS=-Wno-error=unknown-warning-option
unset RUST_BACKTRACE RUST_LIB_BACKTRACE
git checkout -q pubspec.yaml pubspec.lock
python3 - "$URL" "$REF" <<'PY'
import sys,re
p='pubspec.yaml'; s=open(p).read()
s=re.sub(r'(otzaria_icons:\n    git:\n      url: )\S+(\n      ref: )\S+', r'\g<1>'+sys.argv[1]+r'\g<2>'+sys.argv[2], s)
open(p,'w').write(s)
PY
grep -A3 'otzaria_icons:' pubspec.yaml
flutter pub get 2>&1 | tail -2
for d in ~/.pub-cache/git/otzaria_icons-*; do :; done
grep -A6 'otzaria_icons:' pubspec.lock | grep -E 'resolved-ref|url'
rm -rf /tmp/shots_$N; mkdir -p /tmp/shots_$N
bash /tmp/claude-0/shot_watch.sh /tmp/shots_$N /tmp/out_study $N &
flutter test integration_test/shots_studys_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=/tmp/shots_$N > /tmp/shots_$N.run.log 2>&1
echo "TEST_RC=$?"
touch /tmp/shots_$N/finished.txt
f=$(find build/linux/x64/debug/bundle -name otzaria_icons.otf | head -1); echo "bundle font $f $(sha256sum < $f)"
git checkout -q pubspec.yaml pubspec.lock
#!/usr/bin/env bash
# crops from navRect in each phase log; sheets per theme/state
set -eu
O=/tmp/out_study
cd $O
for ph in cur pr12 A B C; do
  for st in library_light library_dark reading_light reading_dark; do
    r=$(grep "^$st:" /tmp/shots_$ph/log.txt | sed -E 's/.*navRect=([0-9]+),([0-9]+),([0-9]+)x([0-9]+).*/\1 \2 \3 \4/')
    set -- $r; x=$1; y=$2; w=$3
    convert ${ph}_$st.png -crop ${w}x330+${x}+${y} +repage -filter point -resize 200% crop_${ph}_$st.png
    echo "crop_${ph}_$st.png from ${ph}_$st.png rect=${w}x330+${x}+${y} -> $(identify -format '%wx%h' crop_${ph}_$st.png)"
  done
done
for st in library_light library_dark reading_light reading_dark; do
  args=()
  for ph in cur pr12 A B C; do
    convert crop_${ph}_$st.png -background white -gravity south -splice 0x22 -font DejaVu-Sans -pointsize 16 -fill black -annotate +0+2 "$ph" /tmp/lab_$ph.png
    args+=(/tmp/lab_$ph.png)
  done
  convert "${args[@]}" -background '#888888' -splice 4x0 +append sheet_$st.png
  echo "sheet_$st.png $(identify -format '%wx%h' sheet_$st.png)"
done
```
```python
import sys
from fontTools.ttLib import TTFont
from PIL import Image, ImageDraw, ImageFont
fd = sys.argv[1]; out = sys.argv[2]
names = ['cur', 'pr12', 'A', 'B', 'C']
sizes = [16, 20, 24, 32, 48]
def cmap(path):
    m = {}
    for cp, g in TTFont(path).getBestCmap().items(): m.setdefault(g, cp)
    return m
maps = {n: cmap(f'{fd}/{n}.otf') for n in names}
lab = ImageFont.truetype('/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf', 11)
report = []
def ink(img, fg_dark):
    g = img.convert('L'); px = g.getdata(); n = len(px)
    return 100.0 * sum((255 - p) if fg_dark else p for p in px) / (255.0 * n)
def sheet(glyphs, sizes, fname, title):
    cell = 64; rows = []
    for theme, bg, fg in (('light', (255,255,255), (0,0,0)), ('dark', (48,48,48), (255,255,255))):
        for gname in glyphs:
            rows.append((theme, bg, fg, gname))
    W = 120 + len(names) * len(sizes) * cell; H = 30 + len(rows) * (cell + 16)
    im = Image.new('RGB', (W, H), (230,230,230)); d = ImageDraw.Draw(im)
    d.text((6, 6), title, fill=(0,0,0), font=lab)
    for ci, n in enumerate(names):
        for si, s in enumerate(sizes):
            d.text((120 + (ci*len(sizes)+si)*cell + 4, 18), f'{n} {s}px', fill=(0,0,0), font=lab)
    for ri, (theme, bg, fg, gname) in enumerate(rows):
        y = 30 + ri * (cell + 16)
        d.text((4, y + 24), f'{theme}\n{gname.replace("otzaria_icon_2_page_24","study").replace("_24","")}', fill=(0,0,0), font=lab)
        for ci, n in enumerate(names):
            cp = maps[n].get(gname)
            for si, s in enumerate(sizes):
                x = 120 + (ci*len(sizes)+si)*cell
                c = Image.new('RGB', (cell, cell), bg)
                if cp is not None:
                    f = ImageFont.truetype(f'{fd}/{n}.otf', s)
                    cd = ImageDraw.Draw(c); cd.text(((cell - s)//2, (cell - s)//2), chr(cp), font=f, fill=fg)
                    if s == 24:
                        g = Image.new('RGB', (s, s), bg); ImageDraw.Draw(g).text((0,0), chr(cp), font=f, fill=fg)
                        report.append(f'{fname} {theme} {gname} {n} 24px ink%={ink(g, theme=="light"):.2f}')
                else:
                    report.append(f'{fname} {theme} {gname} {n} MISSING')
                im.paste(c, (x, y))
    im.save(f'{out}/{fname}')
study = ['otzaria_icon_2_page_24_regular', 'otzaria_icon_2_page_24_filled']
sheet(study, sizes, 'font_study_glyphs.png', 'study glyph (otzaria_icon_2_page_24) regular/filled; columns cur|pr12|A|B|C x 16/20/24/32/48 px')
ctx = ['book_search_24_regular', 'otzaria_icon_2_page_24_regular', 'search_24_regular', 'book_search_24_filled', 'otzaria_icon_2_page_24_filled', 'search_24_filled']
sheet(ctx, [24], 'font_nav_context_24px.png', 'nav neighbours at 24px: book_search (איתור) | study (עיון) | search (חיפוש); columns cur|pr12|A|B|C')
print('\n'.join(report))
```
