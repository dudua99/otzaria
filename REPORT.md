DONE

# Real-app shots 7962 (fixed commentators per category: רשב״א in בבא מציעא ↔ רשב"א in בבא קמא)

Env: same container as 7961r-shots — Ubuntu 24.04.5 native (no chroot), 4 CPU, 15 GB RAM, Flutter 3.50.1, rustc 1.100.1, WPE runtime SDK 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5, WITH_SIMD=OFF), clang-14, he_IL.UTF-8, Xvfb :99 + openbox, RUST_BACKTRACE unset. Font "Noto Sans Hebrew". Window 1400x900 at (0,0), DPR 1.0, light theme.
Library **v44** (v44-20261218123905; DB parts + joined zst and index parts + archive sha256 verified against the release manifests: 896855774120…, dfbd9a0e…, 13ba97ef…; 2c323009…, 3bc43fa1…, a59ace02…).
BEFORE = upstream/dev a1ec75174b27afac396722ee403d042d532c1434. AFTER = fix/commentator-match-gershayim-7962 @ 6c44321a7 (d9d5f930b test + 4111d0433 fix + 6c44321a7 search helper) — directly on the same dev, checked out as is in a second worktree (no cherry-pick needed). No app code changed. Same data root, same window size.

## Library spelling (from the DB, via TextBookLoaded.availableCommentators; code points of the quote marks)
- בבא מציעא: "רשב״א על בבא מציעא" [U+05F4 gershayim]; "רש"י על בבא מציעא" [U+0022].
- בבא קמא: "רשב"א על בבא קמא" [U+0022 quotation mark].
Same as the report, so v44 was used as is.

## Steps (real UI, same fresh state in both builds)
At start of each run the harness reset the category defaults of every category of both books (CategoryCommentatorsService.reset) and cleared the per-book commentator selection of both books (TextBookPerBookSettings.clearActiveCommentators). Books opened with openBook(…, findReference "דף ב.", ignoreHistory: true).
1. בבא מציעא ב. → commentary pane opened (tab.commentaryPaneRequest, the tab's own open request) → "בחירת מפרשים" (CommentatorsFilterButton) → CommentatorsSelectionPanel. רש"י and תוספות were already checked (default); the checkboxes of "רשב״א על בבא מציעא" and "שיטה מקובצת על בבא מציעא" were tapped.
2. "קבע כמפרשים קבועים לקטגוריה" → dialog "מפרשים קבועים לקטגוריה" → "בחר קטגוריה": "תלמוד בבלי" → "סדר נזיקין" → "קבע". Saved: category "תלמוד בבלי, סדר נזיקין" baseNames=[רש"י, תוספות, רשב״א, שיטה מקובצת].
3. בבא קמא ב. (new tab) → commentary pane → "בחירת מפרשים"; the list scrolled to the row "רשב"א על בבא קמא" → shot `1_commentator_picker`.

## Result (from the widget tree: CommentatorsSelectionPanel.selectedCommentators and the row Checkbox values)
| row in בבא קמא ב. | BEFORE (dev a1ec75174) | AFTER (6c44321a7) |
|---|---|---|
| רש"י על בבא קמא | checked | checked |
| תוספות על בבא קמא | checked | checked |
| **רשב"א על בבא קמא** | **NOT checked** | **checked** |
| שיטה מקובצת על בבא קמא | checked | checked |
BK activeCommentators on open: BEFORE [רש"י, תוספות, שיטה מקובצת על בבא קמא]; AFTER [רש"י, תוספות, רשב"א, שיטה מקובצת על בבא קמא].
Pixel check: BEFORE vs AFTER differ only in bbox 310x48 at (38,256) = the "רשב"א על בבא קמא" row (checkbox + selected-row tint). In the shot the list is scrolled to that row; רש"י/תוספות/שיטה מקובצת are above it (their checked state is in the table/log).
No 'אינדוקס' text, no dialog in the shots; nav labels Hebrew; 0 FLUTTER ERROR lines in both final runs.

## Images (pinned, qa-shots/7962-real @ 3ad767a9ebfd269d04c2becdbbbc78924379ea98)
- before_1_commentator_picker: https://raw.githubusercontent.com/dudua99/otzaria/3ad767a9ebfd269d04c2becdbbbc78924379ea98/before_1_commentator_picker.png
- after_1_commentator_picker: https://raw.githubusercontent.com/dudua99/otzaria/3ad767a9ebfd269d04c2becdbbbc78924379ea98/after_1_commentator_picker.png
- compare (crop 420x700+0+120 = the commentators panel, BEFORE left | AFTER right): https://raw.githubusercontent.com/dudua99/otzaria/3ad767a9ebfd269d04c2becdbbbc78924379ea98/compare_1_commentator_picker.png

## What did not go as planned
- The commentary pane was closed on open (Talmud, default), so the harness opened it through tab.commentaryPaneRequest; the picker's filter field is collapsed, so rows were reached by scrolling the panel's list, and the "קבע…" button (list header, item 0) after jumping the list back to the top.
- First BEFORE attempts saved under the dialog's default category "תלמוד בבלי" (the bug showed the same way); the final runs choose "סדר נזיקין" as in the QA marker.
- Two earlier AFTER attempts overlapped with leftover test processes of aborted BEFORE runs (same data root). All such processes were killed; the final AFTER run and then the final BEFORE run were each run alone, starting from the reset state. Only those two logs/shots are used.
- Local `flutter pub get` rewrote pubspec.lock in the build checkouts only (never committed).

## BEFORE log (final)
```
phase=before root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
before categories BM=[תלמוד בבלי, תלמוד בבלי, סדר נזיקין] BK=[תלמוד בבלי, תלמוד בבלי, סדר נזיקין]; reset all, cleared per-book selections
before open "בבא מציעא" at "דף ב." index=1
before/BM opened: book="בבא מציעא" available(43) matching=[רש"י על בבא מציעא [U+0022], רש"ש על בבא מציעא [U+0022], רשב״א על בבא מציעא [U+05F4], רשימות שיעורים על בבא מציעא [], שיטה מקובצת על בבא מציעא [], שיעורי רבי דוד פוברסקי על בבא מציעא [], תוספות הרי"ד על בבא מציעא [U+0022], תוספות על בבא מציעא []]
before/BM opened: activeCommentators=[רש"י על בבא מציעא, תוספות על בבא מציעא]
before/BM: commentators filter buttons=1
before/BM: selection panel open=true
before/BM picker selected before=[רש"י על בבא מציעא, תוספות על בבא מציעא]
before/BM row "רש"י על בבא מציעא" [U+0022] was=true now=true
before/BM row "תוספות על בבא מציעא" [] was=true now=true
before/BM row "רשב״א על בבא מציעא" [U+05F4] was=false now=true
before/BM row "שיטה מקובצת על בבא מציעא" [] was=false now=true
before/BM picker selected after clicks=[רש"י על בבא מציעא [U+0022], תוספות על בבא מציעא [], רשב״א על בבא מציעא [U+05F4], שיטה מקובצת על בבא מציעא []]
before/BM category button=1
before/BM dialog texts=[מפרשים, בחירת מפרשים, מפרשים על בבא מציעא, הצג את כל המפרשים, מפרשים קבועים לקטגוריה, המפרשים הנבחרים (4) ייפתחו אוטומטית בכל ספרי הקטגוריה., בחר קטגוריה]
before/BM dropdown current value texts=1
before/BM menu entries "סדר נזיקין"=1
before/BM dialog shows "סדר נזיקין"=1
before saved category "תלמוד בבלי": has=false baseNames=null
before saved category "תלמוד בבלי, סדר נזיקין": has=true baseNames=[רש"י, תוספות, רשב״א, שיטה מקובצת]
before BK active category=תלמוד בבלי, סדר נזיקין baseNames=[רש"י [U+0022], תוספות [], רשב״א [U+05F4], שיטה מקובצת []]
before open "בבא קמא" at "דף ב." index=1
before/BK opened: book="בבא קמא" available(37) matching=[רש"י על בבא קמא [U+0022], רש"ש על בבא קמא [U+0022], רשב"א על בבא קמא [U+0022], רשימות שיעורים על בבא קמא [], שיטה מקובצת על בבא קמא [], שיעורי רבי דוד פוברסקי על בבא קמא [], תוספות הרי"ד על בבא קמא [U+0022], תוספות על בבא קמא []]
before/BK opened: activeCommentators=[רש"י על בבא קמא, תוספות על בבא קמא, שיטה מקובצת על בבא קמא]
before/BK: commentators filter buttons=1
before/BK: selection panel open=true
before/BK picker selected=[רש"י על בבא קמא [U+0022], תוספות על בבא קמא [], שיטה מקובצת על בבא קמא []]
before/BK row "רש"י על בבא קמא" [U+0022] checked=true
before/BK row "תוספות על בבא קמא" [] checked=true
before/BK row "רשב"א על בבא קמא" [U+0022] checked=false
before/BK row "שיטה מקובצת על בבא קמא" [] checked=true
before/BK row רשב"א found=1 rows on screen={רשב"א על בבא קמא: false, תוספות הרי"ד על בבא קמא: false, הצג את כל האחרונים: false, בית מאיר על בבא קמא: false, בן יהוידע על בבא קמא: false, גליון הש"ס על בבא קמא: false, דברי אמת: false, הגהות יעב"ץ על בבא קמא: false, חידושי הרי"מ על בבא קמא: false, חידושי חתם סופר על בבא קמא: false, חידושי רבי עקיבא איגר על מסכת בבא קמא: false, חכמת שלמה על בבא קמא: false, מהר"ם על בבא קמא: false}
before/1_commentator_picker: indexing=[] dialogs=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1_commentator_picker window=1400x900
finished
```
## AFTER log (final)
```
phase=after root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
after categories BM=[תלמוד בבלי, תלמוד בבלי, סדר נזיקין] BK=[תלמוד בבלי, תלמוד בבלי, סדר נזיקין]; reset all, cleared per-book selections
after open "בבא מציעא" at "דף ב." index=1
after/BM opened: book="בבא מציעא" available(43) matching=[רש"י על בבא מציעא [U+0022], רש"ש על בבא מציעא [U+0022], רשב״א על בבא מציעא [U+05F4], רשימות שיעורים על בבא מציעא [], שיטה מקובצת על בבא מציעא [], שיעורי רבי דוד פוברסקי על בבא מציעא [], תוספות הרי"ד על בבא מציעא [U+0022], תוספות על בבא מציעא []]
after/BM opened: activeCommentators=[רש"י על בבא מציעא, תוספות על בבא מציעא]
after/BM: commentators filter buttons=1
after/BM: selection panel open=true
after/BM picker selected before=[רש"י על בבא מציעא, תוספות על בבא מציעא]
after/BM row "רש"י על בבא מציעא" [U+0022] was=true now=true
after/BM row "תוספות על בבא מציעא" [] was=true now=true
after/BM row "רשב״א על בבא מציעא" [U+05F4] was=false now=true
after/BM row "שיטה מקובצת על בבא מציעא" [] was=false now=true
after/BM picker selected after clicks=[רש"י על בבא מציעא [U+0022], תוספות על בבא מציעא [], רשב״א על בבא מציעא [U+05F4], שיטה מקובצת על בבא מציעא []]
after/BM category button=1
after/BM dialog texts=[מפרשים, בחירת מפרשים, מפרשים על בבא מציעא, הצג את כל המפרשים, מפרשים קבועים לקטגוריה, המפרשים הנבחרים (4) ייפתחו אוטומטית בכל ספרי הקטגוריה., בחר קטגוריה]
after/BM dropdown current value texts=1
after/BM menu entries "סדר נזיקין"=1
after/BM dialog shows "סדר נזיקין"=1
after saved category "תלמוד בבלי": has=false baseNames=null
after saved category "תלמוד בבלי, סדר נזיקין": has=true baseNames=[רש"י, תוספות, רשב״א, שיטה מקובצת]
after BK active category=תלמוד בבלי, סדר נזיקין baseNames=[רש"י [U+0022], תוספות [], רשב״א [U+05F4], שיטה מקובצת []]
after open "בבא קמא" at "דף ב." index=1
after/BK opened: book="בבא קמא" available(37) matching=[רש"י על בבא קמא [U+0022], רש"ש על בבא קמא [U+0022], רשב"א על בבא קמא [U+0022], רשימות שיעורים על בבא קמא [], שיטה מקובצת על בבא קמא [], שיעורי רבי דוד פוברסקי על בבא קמא [], תוספות הרי"ד על בבא קמא [U+0022], תוספות על בבא קמא []]
after/BK opened: activeCommentators=[רש"י על בבא קמא, תוספות על בבא קמא, רשב"א על בבא קמא, שיטה מקובצת על בבא קמא]
after/BK: commentators filter buttons=1
after/BK: selection panel open=true
after/BK picker selected=[רש"י על בבא קמא [U+0022], תוספות על בבא קמא [], רשב"א על בבא קמא [U+0022], שיטה מקובצת על בבא קמא []]
after/BK row "רש"י על בבא קמא" [U+0022] checked=true
after/BK row "תוספות על בבא קמא" [] checked=true
after/BK row "רשב"א על בבא קמא" [U+0022] checked=true
after/BK row "שיטה מקובצת על בבא קמא" [] checked=true
after/BK row רשב"א found=1 rows on screen={רשב"א על בבא קמא: true, תוספות הרי"ד על בבא קמא: false, הצג את כל האחרונים: false, בית מאיר על בבא קמא: false, בן יהוידע על בבא קמא: false, גליון הש"ס על בבא קמא: false, דברי אמת: false, הגהות יעב"ץ על בבא קמא: false, חידושי הרי"מ על בבא קמא: false, חידושי חתם סופר על בבא קמא: false, חידושי רבי עקיבא איגר על מסכת בבא קמא: false, חכמת שלמה על בבא קמא: false, מהר"ם על בבא קמא: false}
after/1_commentator_picker: indexing=[] dialogs=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1_commentator_picker window=1400x900
finished
```
## watch.log
```
22:34:14 watching /tmp/w/s62_before
22:35:48 captured 1_commentator_picker wid=8388611 size=1400x900
22:35:48 finished
22:30:03 watching /tmp/w/s62_after
22:31:12 captured 1_commentator_picker wid=8388611 size=1400x900
22:31:12 finished
```
## PNGs
```
before_1_commentator_picker.png 1400x900 219904B
after_1_commentator_picker.png 1400x900 219821B
compare_1_commentator_picker.png 848x704 50327B
```
## Harness (integration_test/shots_7962_test.dart, local only; flutter test integration_test/shots_7962_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=... --dart-define=PHASE=before|after)
```dart
// Local-only harness for the #7962 real-app shots (never committed).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/book_common/utils/category_settings_utils.dart';
import 'package:otzaria/widgets/misc/commentators_filter_button.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/services/category_commentators_service.dart';
import 'package:otzaria/settings/services/per_book_settings_service.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tools/calendar/helpers/daf_yomi_navigation.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/utils/navigation/open_book.dart';
import 'package:otzaria/widgets/lists/commentators_selection_panel.dart';
import 'package:otzaria/widgets/lists/nav_tree_tile.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');
const _bases = ['רש"י', 'תוספות', 'רשב״א', 'שיטה מקובצת'];

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<bool> _waitUntil(WidgetTester tester, bool Function() ok, {Duration timeout = const Duration(minutes: 3)}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) return false;
    await tester.pump(const Duration(milliseconds: 100));
  }
  return true;
}

List<String> _texts() => <String>[
  for (final e in find.byType(Text).evaluate())
    if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
];

String _cp(String s) => s.runes.where((r) => r == 0x22 || r == 0x5F4 || r == 0x27 || r == 0x5F3).map((r) => 'U+${r.toRadixString(16).toUpperCase().padLeft(4, '0')}').join(',');

TextBookTab? _currentTab(BuildContext ctx) {
  final t = ctx.read<TabsBloc>().state.currentTab;
  return t is TextBookTab ? t : null;
}

Future<TextBook> _book(String title) async {
  final library = await DataRepository.instance.library;
  return library.getAllBooks().whereType<TextBook>().firstWhere((b) => b.title == title);
}

Future<TextBookTab> _open(WidgetTester tester, BuildContext ctx, TextBook book) async {
  final index = await findReference(book, 'דף ב.');
  _note('$_phase open "${book.title}" at "דף ב." index=$index');
  if (!ctx.mounted) throw StateError('ctx');
  openBook(ctx, book, index, '', ignoreHistory: true);
  await _waitUntil(tester, () {
    final t = _currentTab(ctx);
    return t != null && t.book.title == book.title && t.bloc.state is TextBookLoaded;
  }, timeout: const Duration(seconds: 60));
  await _pumpFor(tester, const Duration(seconds: 4));
  return _currentTab(ctx)!;
}

void _logState(TextBookTab tab, String tag) {
  final st = tab.bloc.state as TextBookLoaded;
  final rel = st.availableCommentators.where((c) => _bases.any((b) => c.startsWith(b.substring(0, 2)))).toList();
  _note('$tag: book="${tab.book.title}" available(${st.availableCommentators.length}) matching=${[for (final c in rel) '$c [${_cp(c)}]']}');
  _note('$tag: activeCommentators=${st.activeCommentators}');
}

Future<bool> _openPicker(WidgetTester tester, String tag, TextBookTab tab) async {
  if (find.byType(CommentatorsFilterButton).evaluate().isEmpty) {
    // פתיחת חלונית המפרשים במנגנון של הכרטיסייה (כמו כפתור הסרגל).
    tab.commentaryPaneRequest.value = false;
    tab.commentaryPaneRequest.value = true;
    await _pumpFor(tester, const Duration(seconds: 3));
  }
  final btn = find.byType(CommentatorsFilterButton);
  _note('$tag: commentators filter buttons=${btn.evaluate().length}');
  if (btn.evaluate().isEmpty) return false;
  await tester.tap(find.descendant(of: btn.first, matching: find.byType(InkWell)).first, warnIfMissed: false);
  await _pumpFor(tester, const Duration(seconds: 2));
  final ok = find.byType(CommentatorsSelectionPanel).evaluate().isNotEmpty;
  _note('$tag: selection panel open=$ok');
  return ok;
}

Future<Finder> _row(WidgetTester tester, String title) async {
  final panel = find.byType(CommentatorsSelectionPanel);
  final row = find.descendant(of: panel, matching: find.byWidgetPredicate((w) => w is NavTreeTile && w.title == title));
  final scrollable = find.descendant(of: panel, matching: find.byType(Scrollable)).last;
  tester.state<ScrollableState>(scrollable).position.jumpTo(0);
  await _pumpFor(tester, const Duration(milliseconds: 300));
  if (row.evaluate().isEmpty) {
    try {
      await tester.scrollUntilVisible(row, 120, scrollable: scrollable, maxScrolls: 200);
    } catch (e) {
      _note('row "$title" not reachable (${e.runtimeType})');
    }
  }
  await tester.ensureVisible(row.first).catchError((_) {});
  await _pumpFor(tester, const Duration(milliseconds: 300));
  return row;
}

Future<void> _filter(WidgetTester tester, String text) async {
  final field = find.descendant(of: find.byType(CommentatorsSelectionPanel), matching: find.byType(TextField));
  await tester.enterText(field.first, text);
  await _pumpFor(tester, const Duration(milliseconds: 800));
}

Map<String, bool> _rows(String suffix) {
  final out = <String, bool>{};
  final panel = find.byType(CommentatorsSelectionPanel);
  for (final e in find.descendant(of: panel, matching: find.byType(NavTreeTile)).evaluate()) {
    final boxes = find.descendant(of: find.byElementPredicate((x) => identical(x, e)), matching: find.byType(Checkbox)).evaluate();
    if (boxes.isEmpty) continue;
    out[(e.widget as NavTreeTile).title] = (boxes.first.widget as Checkbox).value ?? false;
  }
  return out;
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  final texts = _texts();
  _note('$_phase/$name: indexing=${texts.where((t) => t.contains('אינדוקס')).toList()} dialogs=${find.byType(Dialog).evaluate().length} '
      'nav labels ${['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'].where(texts.contains).toList()}');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  await _waitUntil(tester, () => File('$_dir/done_$name.txt').existsSync(), timeout: const Duration(seconds: 90));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('#7962 fixed commentators per category', timeout: Timeout.none, (tester) async {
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
    _note('phase=$_phase root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') exit(3);
    await windowManager.setSize(const Size(1400, 900));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 10));
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    final ctx = tester.element(find.byType(App));
    ctx.read<TabsBloc>().add(CloseAllTabs());
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
    await _pumpFor(tester, const Duration(seconds: 2));

    final bm = await _book('בבא מציעא');
    final bk = await _book('בבא קמא');
    // מצב התחלתי זהה בשני הבנייה: בלי קביעה לקטגוריה ובלי בחירה פר-ספרית.
    final cats = {...parseBookCategories(bookCategoriesSource(bm)), ...parseBookCategories(bookCategoriesSource(bk))};
    for (final c in cats) {
      await CategoryCommentatorsService.reset(c);
    }
    await TextBookPerBookSettings.clearActiveCommentators(bm);
    await TextBookPerBookSettings.clearActiveCommentators(bk);
    _note('$_phase categories BM=${parseBookCategories(bookCategoriesSource(bm))} BK=${parseBookCategories(bookCategoriesSource(bk))}; reset all, cleared per-book selections');

    // 1. בבא מציעא ב. — בחירת 4 המפרשים בבוחר.
    var tab = await _open(tester, ctx, bm);
    _logState(tab, '$_phase/BM opened');
    if (!await _openPicker(tester, '$_phase/BM', tab)) {
      _note('ABORT no picker');
      exit(4);
    }
    // מנקים בחירה קיימת (ברירות מחדל) — רק 4 המפרשים יהיו מסומנים.
    final panel0 = tester.widget<CommentatorsSelectionPanel>(find.byType(CommentatorsSelectionPanel));
    _note('$_phase/BM picker selected before=${panel0.selectedCommentators}');
    for (final base in _bases) {
      final name = '$base על בבא מציעא';
      final row = await _row(tester, name);
      if (row.evaluate().isEmpty) {
        _note('$_phase/BM row "$name" [${_cp(name)}] NOT found');
        continue;
      }
      final box = find.descendant(of: row.first, matching: find.byType(Checkbox));
      final was = (box.evaluate().first.widget as Checkbox).value;
      if (was != true) {
        await tester.tap(box.first);
        await _pumpFor(tester, const Duration(milliseconds: 800));
      }
      _note('$_phase/BM row "$name" [${_cp(name)}] was=$was now=${(box.evaluate().first.widget as Checkbox).value}');
    }
    final panel1 = tester.widget<CommentatorsSelectionPanel>(find.byType(CommentatorsSelectionPanel));
    _note('$_phase/BM picker selected after clicks=${[for (final c in panel1.selectedCommentators) '$c [${_cp(c)}]']}');
    tester.state<ScrollableState>(find.descendant(of: find.byType(CommentatorsSelectionPanel), matching: find.byType(Scrollable)).last).position.jumpTo(0);
    await _pumpFor(tester, const Duration(seconds: 1));
    final save = find.byTooltip('קבע כמפרשים קבועים לקטגוריה');
    _note('$_phase/BM category button=${save.evaluate().length}');
    await tester.tap(save.first);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('$_phase/BM dialog texts=${_texts().where((t) => t.contains('קטגוריה') || t.contains('נזיקין') || t.contains('מפרשים')).toList()}');
    // הקטגוריה: "סדר נזיקין" בתיבת "בחר קטגוריה" (ברירת המחדל היא "תלמוד בבלי").
    final ddValue = find.descendant(of: find.byType(Dialog), matching: find.text('תלמוד בבלי'));
    _note('$_phase/BM dropdown current value texts=${ddValue.evaluate().length}');
    if (ddValue.evaluate().isNotEmpty) {
      await tester.tap(ddValue.first, warnIfMissed: false);
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    final entry = find.text('סדר נזיקין');
    _note('$_phase/BM menu entries "סדר נזיקין"=${entry.evaluate().length}');
    if (entry.evaluate().isNotEmpty) {
      await tester.tap(entry.last, warnIfMissed: false);
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    _note('$_phase/BM dialog shows "סדר נזיקין"=${find.descendant(of: find.byType(Dialog), matching: find.text('סדר נזיקין')).evaluate().length}');
    await tester.tap(find.text('קבע').last);
    await _pumpFor(tester, const Duration(seconds: 2));
    for (final c in cats) {
      _note('$_phase saved category "$c": has=${CategoryCommentatorsService.hasCategorySettings(c)} baseNames=${CategoryCommentatorsService.loadBaseNames(c)}');
    }
    _note('$_phase BK active category=${CategoryCommentatorsService.getActiveCategory(bookCategoriesSource(bk))} '
        'baseNames=${[for (final n in CategoryCommentatorsService.loadBaseNames(bookCategoriesSource(bk)) ?? const <String>[]) '$n [${_cp(n)}]']}');

    // 2. בבא קמא ב. — בחירת מפרשים.
    ctx.read<TabsBloc>().add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    tab = await _open(tester, ctx, bk);
    _logState(tab, '$_phase/BK opened');
    if (!await _openPicker(tester, '$_phase/BK', tab)) exit(5);
    final panel2 = tester.widget<CommentatorsSelectionPanel>(find.byType(CommentatorsSelectionPanel));
    _note('$_phase/BK picker selected=${[for (final c in panel2.selectedCommentators) '$c [${_cp(c)}]']}');
    for (final base in ['רש"י', 'תוספות', 'רשב"א', 'שיטה מקובצת']) {
      final name = '$base על בבא קמא';
      _note('$_phase/BK row "$name" [${_cp(name)}] checked=${panel2.selectedCommentators.contains(name)}');
    }
    // גוללים את הרשימה עד שורת רשב"א על בבא קמא.
    final r = await _row(tester, 'רשב"א על בבא קמא');
    _note('$_phase/BK row רשב"א found=${r.evaluate().length} rows on screen=${_rows('')}');
    await _shot(tester, '1_commentator_picker');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
