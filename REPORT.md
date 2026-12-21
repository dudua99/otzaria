DONE

# Real-app shots 7977 (in-book search with word options, engine empty for the book)

Env: fresh container, Ubuntu 24.04.5 native (no chroot), 4 CPU, 15 GB RAM, Flutter 3.50.1, rustc 1.100.1 (20ddd0171 2026-11-25) (preinstalled rustup), WPE runtime SDK 2.48.7 (sha-verified script, release-URL fallback) + lunar libicu72 72.1-3ubuntu2 / libavif15 0.11.1-1ubuntu2 (universe pool) / libdav1d6 1.0.0-2 + libjpeg.so.62 from libjpeg-turbo 2.1.5 (WITH_SIMD=OFF), clang-14, he_IL.UTF-8, Xvfb 1920x1080 + openbox, RUST_BACKTRACE unset. Font: NotoSansHebrew-Regular.ttf "Noto Sans Hebrew". Window 1400x900 at (0,0), DPR 1.0. Light theme (default).
Library v41 (v41-20261126162443): DB parts + joined zst sha256 verified (9ab3a8f4…, ae0cd413…, f768b8f8…); search index parts + archive verified (7420c6d0…, bcaaf635…, 2f5dbbec…) installed in ~/.local/share/otzaria/index.
BEFORE = upstream/dev a1ec75174b27afac396722ee403d042d532c1434. AFTER = fix/in-book-search-word-options-7977 @ 8a8d2d90c4 (2b69e5350c test + e084cbcd86 fix + 8a8d2d90c4 QA, directly on the same dev, checked out as is — no cherry-pick needed). No app code changed. Same build dir, same data root, same window size.

## How the empty-engine state was reached
With the full v41 index the engine HAS the book (indexedFilePaths contains `id:3920`) and returns 34 results for "עירוי" + the 3 options — the bug does not show. To get the report's state ("the engine returns nothing for this book", as before indexing reached it / index without the book) a one-time PREP run of the same harness (PREP=true) called the app's own engine API on the LOCAL index copy: `engine.deleteDocumentsByFilePath(filePath: 'id:3920')` + `engine.commit()` (the same calls IndexingRepository uses to drop a book). After that every run logs `indexedFilePaths=8269 containsBook=[]`. The search dialog is not blocked (index not empty). `keyAutoUpdateIndex=false` so the app did not re-index the book; no "אינדוקס" text and no progress indicator in any shot. The full index was backed up before PREP (local only).

## Steps (real UI)
Book "תורת הבית הארוך" (id 3920, 219 lines) opened at line 171 (content[171] has only ו-prefixed forms: 6×ועירוי, 1×וערוי; content[172] too; content[173] has bare עירוי). Left pane opened, tab "חיפוש" tapped, "עירוי" typed in the pane's field, gear "הגדרות חיפוש" → the in-book advanced search dialog → the 3 FilterChips "קידומות דקדוקיות", "סיומות דקדוקיות", "כתיב מלא/חסר" tapped (logged selected=true) → "חפש" (search-dialog-submit). Bloc after submit: searchText="עירוי" options={עירוי_0: {קידומות דקדוקיות, סיומות דקדוקיות, כתיב מלא/חסר: true}}.
- shot `2_whole_book`: right after the search (whole book).
- shot `1_search_panel`: after tapping the section button "חפש רק בקטע הנוכחי" (tooltip then: מחפש רק תחת "השער השישי"), and scrolling only the results list to the first row whose excerpt has a ו-prefixed form and no bare עירוי (none exists BEFORE → list left at its top).

## Result (from the widget tree)
| | BEFORE (dev a1ec75174) | AFTER (8a8d2d90c) |
|---|---|---|
| reader at line 171 (TextRendererService.processText of the visible SmartTextWidget, spans `otzaria-search-hit`) | 7 highlighted: ו[עירוי]×6, ו[ערוי] | same 7 |
| panel status, whole book | **נמצאו 8 תוצאות** (only lines with bare "עירוי") | **נמצאו 108 הופעות ב־95 מקומות** |
| panel status, section "השער השישי" | **נמצאו 3 תוצאות בקטע הנוכחי** (3 rows, each with bare "עירוי"; lines 171/172 missing) | **נמצאו 33 הופעות ב־29 מקומות בקטע הנוכחי** (visible rows: ועירוי, ועירוי, ועירוי×2, ועירוי) |

Note vs. the QA marker ("לפני: ... אין תוצאות"): on the v41 library with the engine empty, dev does NOT show "אין תוצאות" here — the literal fallback finds the bare "עירוי" lines (8 in the book, 3 in the section of line 171). What the shots show is the same defect in its real form: the reader highlights 7 ו-prefixed matches in line 171 and the list does not contain line 171/172 (no row with a ו-prefixed-only excerpt exists BEFORE). "אין תוצאות" would need a range with ONLY prefixed forms (the reporter had partiallyLoaded=true; not reproduced here).

Pixel check: BEFORE vs AFTER differ only inside bbox 272x648 at (1035,248) = the results list of the search pane (both shots); the reader and the rest of the window are identical.
No 'אינדוקס' text, no progress indicator, no dialog in any shot; nav labels Hebrew; 0 FLUTTER ERROR lines in both final runs.

Images (pinned, qa-shots/7977-real @ e733d4cd475a972e425cf0bc609112d2f2990501):
- before_1_search_panel: https://raw.githubusercontent.com/dudua99/otzaria/e733d4cd475a972e425cf0bc609112d2f2990501/before_1_search_panel.png
- after_1_search_panel: https://raw.githubusercontent.com/dudua99/otzaria/e733d4cd475a972e425cf0bc609112d2f2990501/after_1_search_panel.png
- before_2_whole_book: https://raw.githubusercontent.com/dudua99/otzaria/e733d4cd475a972e425cf0bc609112d2f2990501/before_2_whole_book.png
- after_2_whole_book: https://raw.githubusercontent.com/dudua99/otzaria/e733d4cd475a972e425cf0bc609112d2f2990501/after_2_whole_book.png
- compare (crop 400x770+990+130 = the search pane, BEFORE left | AFTER right): https://raw.githubusercontent.com/dudua99/otzaria/e733d4cd475a972e425cf0bc609112d2f2990501/compare_1_search_panel.png , https://raw.githubusercontent.com/dudua99/otzaria/e733d4cd475a972e425cf0bc609112d2f2990501/compare_2_whole_book.png

## What did not go as planned
- With the full index the engine finds the book (34 results) — hence the PREP step above.
- Line 150 (first candidate) is in section "השער הרביעי", which also contains bare "עירוי" (line 148); line 171 was used (QA allowed 150 or 171).
- Several BEFORE runs while building the harness (highlight probing); only the last BEFORE run and the single final AFTER run are used. A first AFTER run before the scroll step gave the same statuses (108/95, 33/29).
- Local `flutter pub get` rewrote pubspec.lock in the build checkout only (never committed).

## BEFORE log
```
phase=before paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
books titled "תורת הבית הארוך": 1 ids=[3920]
index: indexedFilePaths=8269 containsBook=[]
book state=TextBookLoaded lines=219 leftPane=false
content[169] word forms=[]
content[170] word forms=[]
content[171] word forms=[ועירוי, ועירוי, ועירוי, ועירוי, ועירוי, ועירוי., וערוי]
content[172] word forms=[ועירוי, ועירוי, ועירוי., ועירוי., ועירוי., ועירוי, ועירוי.]
content[173] word forms=[ועירוי, ועירוי, והעירוי, עירוי, עירוי, דבעירוי, דעירוי, בעירוי, עירוי, ועירוי, ועירוי, דעירוי, ועירוי, ועירוי, ועירוי, ועירוי, ועירוי, ועירוי, ועירוי]
search tab labels=1
search field=1
plain query (no options): pane=1 status=[נמצאו 49 הופעות ב־43 מקומות]
plain query (no options): result rows on screen with the word = 4
plain query (no options): visible text paragraphs with highlighted word = 0
plain query (no options):   reader text lines={} (496,140 481x9158) search="עירוי" options={} highlighted=[ו[עירוי], ו[עירוי], ו[עירוי], ו[עירוי], ו[עירוי], ו[עירוי]]
plain query (no options):   reader text lines={} (48,191 346x6080) search="" options={} highlighted=[]
plain query (no options): reader widgets: paragraphRuns=0 smartText=5 withWord=2
advanced button=1
chip "קידומות דקדוקיות"=1 selected=false
chip "קידומות דקדוקיות" after tap selected=true
chip "סיומות דקדוקיות"=1 selected=false
chip "סיומות דקדוקיות" after tap selected=true
chip "כתיב מלא/חסר"=1 selected=false
chip "כתיב מלא/חסר" after tap selected=true
submit=1
bloc searchText="עירוי" options={עירוי_0: {קידומות דקדוקיות: true, סיומות דקדוקיות: true, כתיב מלא/חסר: true}}
pane tooltips=[נקה, חפש רק בקטע הנוכחי, הגדרות חיפוש, התוצאה הקודמת, התוצאה הבאה]
2_whole_book: pane=1 status=[נמצאו 8 תוצאות]
2_whole_book: result rows on screen with the word = 4
2_whole_book:   result: forms=[עירוי] (1047,231 236x147) hl=[עירוי] "חוכמתיה לישדי עלה מים רותחין בכלי ראשון ונראין דברי ר"ח ז"ל וכן הרבה מ"
2_whole_book:   result: forms=[עירוי] (1047,440 236x123) hl=[עירוי] "דס"ל דהגעלה בכלי חרס מהניא לגבי יין נסך. אבל הרמב"ן ז"ל כתב שלא מצינו "
2_whole_book:   result: forms=[עירוי] (1047,584 236x123) hl=[עירוי] "ודבר ברור הוא דהגעלה אפילו בכלי חרס טפי עדיפא מהדחה אבל כל שצריך עירוי"
2_whole_book:   result: forms=[עירוי, ועירוי] (1047,728 236x150) hl=[עירוי, עירוי] "גדיים וטלאים. ומכל מקום אפשר כדבריו בכלי היין לפי שבליעת היין בצונן מד"
2_whole_book: visible text paragraphs with highlighted word = 0
2_whole_book:   reader text lines={} (496,140 481x9158) search="עירוי" options={עירוי_0: {קידומות דקדוקיות: true, סיומות דקדוקיות: true, כתיב מלא/חסר: true}} highlighted=[ו[עירוי], ו[עירוי], ו[עירוי], ו[עירוי], ו[עירוי], ו[עירוי], ו[ערוי]]
2_whole_book:   reader text lines={} (48,191 346x6080) search="" options={} highlighted=[]
2_whole_book: reader widgets: paragraphRuns=0 smartText=5 withWord=2
2_whole_book: indexing=[] progress=0 dialogs=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 2_whole_book window=1400x900
limit-to-section button=1
results scrollables=2 prefixed rows built=0
no result row with a ו-prefixed form only (no bare עירוי in the row) in the list (StateError)
pane tooltips after limit=[נקה, מחפש רק תחת "השער השישי" — לחץ לכל הספר, הגדרות חיפוש, התוצאה הקודמת, התוצאה הבאה]
1_search_panel: pane=1 status=[נמצאו 3 תוצאות בקטע הנוכחי]
1_search_panel: result rows on screen with the word = 3
1_search_panel:   result: forms=[עירוי] (1047,342 248x123) hl=[עירוי] "דס"ל דהגעלה בכלי חרס מהניא לגבי יין נסך. אבל הרמב"ן ז"ל כתב שלא מצינו "
1_search_panel:   result: forms=[עירוי] (1047,486 248x123) hl=[עירוי] "ודבר ברור הוא דהגעלה אפילו בכלי חרס טפי עדיפא מהדחה אבל כל שצריך עירוי"
1_search_panel:   result: forms=[עירוי, ועירוי] (1047,630 248x126) hl=[עירוי, עירוי] "גדיים וטלאים. ומכל מקום אפשר כדבריו בכלי היין לפי שבליעת היין בצונן מד"
1_search_panel: visible text paragraphs with highlighted word = 0
1_search_panel:   reader text lines={} (496,140 481x9158) search="עירוי" options={עירוי_0: {קידומות דקדוקיות: true, סיומות דקדוקיות: true, כתיב מלא/חסר: true}} highlighted=[ו[עירוי], ו[עירוי], ו[עירוי], ו[עירוי], ו[עירוי], ו[עירוי], ו[ערוי]]
1_search_panel:   reader text lines={} (48,191 346x6080) search="" options={} highlighted=[]
1_search_panel: reader widgets: paragraphRuns=0 smartText=5 withWord=2
1_search_panel: indexing=[] progress=0 dialogs=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1_search_panel window=1400x900
finished
```
## AFTER log
```
phase=after paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
books titled "תורת הבית הארוך": 1 ids=[3920]
index: indexedFilePaths=8269 containsBook=[]
book state=TextBookLoaded lines=219 leftPane=false
content[169] word forms=[]
content[170] word forms=[]
content[171] word forms=[ועירוי, ועירוי, ועירוי, ועירוי, ועירוי, ועירוי., וערוי]
content[172] word forms=[ועירוי, ועירוי, ועירוי., ועירוי., ועירוי., ועירוי, ועירוי.]
content[173] word forms=[ועירוי, ועירוי, והעירוי, עירוי, עירוי, דבעירוי, דעירוי, בעירוי, עירוי, ועירוי, ועירוי, דעירוי, ועירוי, ועירוי, ועירוי, ועירוי, ועירוי, ועירוי, ועירוי]
search tab labels=1
search field=1
plain query (no options): pane=1 status=[נמצאו 49 הופעות ב־43 מקומות]
plain query (no options): result rows on screen with the word = 4
plain query (no options): visible text paragraphs with highlighted word = 0
plain query (no options):   reader text lines={} (496,140 481x9158) search="עירוי" options={} highlighted=[ו[עירוי], ו[עירוי], ו[עירוי], ו[עירוי], ו[עירוי], ו[עירוי]]
plain query (no options):   reader text lines={} (48,191 346x6080) search="" options={} highlighted=[]
plain query (no options): reader widgets: paragraphRuns=0 smartText=5 withWord=2
advanced button=1
chip "קידומות דקדוקיות"=1 selected=false
chip "קידומות דקדוקיות" after tap selected=true
chip "סיומות דקדוקיות"=1 selected=false
chip "סיומות דקדוקיות" after tap selected=true
chip "כתיב מלא/חסר"=1 selected=false
chip "כתיב מלא/חסר" after tap selected=true
submit=1
bloc searchText="עירוי" options={עירוי_0: {קידומות דקדוקיות: true, סיומות דקדוקיות: true, כתיב מלא/חסר: true}}
pane tooltips=[נקה, חפש רק בקטע הנוכחי, הגדרות חיפוש, התוצאה הקודמת, התוצאה הבאה]
2_whole_book: pane=1 status=[נמצאו 108 הופעות ב־95 מקומות]
2_whole_book: result rows on screen with the word = 4
2_whole_book:   result: forms=[ועירוי] (1047,336 236x147) hl=[עירוי] "לקיום אבל קנקנים מכניסן לקיום והיינו דהוה סבור רב אחא בריה דרבא למימר "
2_whole_book:   result: forms=[ועירוי] (1047,504 236x147) hl=[עירוי] "מותרין ולא מותרין לגמרי קאמר דאינן צריכין הכשר אחר אלא לומר שאם קלף זפ"
2_whole_book:   result: forms=[ועירוי, ועירוי] (1047,672 236x174) hl=[עירוי, עירוי] "זפיתה. ואסורין דקתני עד שיקלפם קאמר ולא שצריך לקלף על כל פנים. שאלו רצ"
2_whole_book:   result: forms=[ועירוי] (1047,867 236x147) hl=[עירוי] "מדרשא א"ל רב ירמיה כך הורה ר' אמי הלכה למעשה ממלאן ומערן מים ג' ימים ו"
2_whole_book: visible text paragraphs with highlighted word = 0
2_whole_book:   reader text lines={} (496,140 481x9158) search="עירוי" options={עירוי_0: {קידומות דקדוקיות: true, סיומות דקדוקיות: true, כתיב מלא/חסר: true}} highlighted=[ו[עירוי], ו[עירוי], ו[עירוי], ו[עירוי], ו[עירוי], ו[עירוי], ו[ערוי]]
2_whole_book:   reader text lines={} (48,191 346x6080) search="" options={} highlighted=[]
2_whole_book: reader widgets: paragraphRuns=0 smartText=5 withWord=2
2_whole_book: indexing=[] progress=0 dialogs=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 2_whole_book window=1400x900
limit-to-section button=1
results scrollables=2 prefixed rows built=4
scrolled the results list to the first row with a ו-prefixed form only (no bare עירוי in the row)
pane tooltips after limit=[נקה, מחפש רק תחת "השער השישי" — לחץ לכל הספר, הגדרות חיפוש, התוצאה הקודמת, התוצאה הבאה]
1_search_panel: pane=1 status=[נמצאו 33 הופעות ב־29 מקומות בקטע הנוכחי]
1_search_panel: result rows on screen with the word = 4
1_search_panel:   result: forms=[ועירוי] (1047,342 236x147) hl=[עירוי] "לקיום אבל קנקנים מכניסן לקיום והיינו דהוה סבור רב אחא בריה דרבא למימר "
1_search_panel:   result: forms=[ועירוי] (1047,510 236x147) hl=[עירוי] "מותרין ולא מותרין לגמרי קאמר דאינן צריכין הכשר אחר אלא לומר שאם קלף זפ"
1_search_panel:   result: forms=[ועירוי, ועירוי] (1047,678 236x174) hl=[עירוי, עירוי] "זפיתה. ואסורין דקתני עד שיקלפם קאמר ולא שצריך לקלף על כל פנים. שאלו רצ"
1_search_panel:   result: forms=[ועירוי] (1047,873 236x147) hl=[עירוי] "מדרשא א"ל רב ירמיה כך הורה ר' אמי הלכה למעשה ממלאן ומערן מים ג' ימים ו"
1_search_panel: visible text paragraphs with highlighted word = 0
1_search_panel:   reader text lines={} (496,140 481x9158) search="עירוי" options={עירוי_0: {קידומות דקדוקיות: true, סיומות דקדוקיות: true, כתיב מלא/חסר: true}} highlighted=[ו[עירוי], ו[עירוי], ו[עירוי], ו[עירוי], ו[עירוי], ו[עירוי], ו[ערוי]]
1_search_panel:   reader text lines={} (48,191 346x6080) search="" options={} highlighted=[]
1_search_panel: reader widgets: paragraphRuns=0 smartText=5 withWord=2
1_search_panel: indexing=[] progress=0 dialogs=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1_search_panel window=1400x900
finished
```
## PREP log
```
phase=prep paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
books titled "תורת הבית הארוך": 1 ids=[3920]
index: indexedFilePaths=8270 containsBook=[id:3920]
PREP: deleted index documents of id:3920 and committed
```
## watch.log
```
20:36:50 watching /tmp/shots_before
20:37:58 captured 2_whole_book wid=8388611 size=1400x900
20:38:07 captured 1_search_panel wid=8388611 size=1400x900
20:38:07 finished
20:38:11 watching /tmp/shots_after
20:39:20 captured 2_whole_book wid=8388611 size=1400x900
20:39:32 captured 1_search_panel wid=8388611 size=1400x900
20:39:32 finished
```
## PNGs (qa-shots/7977-real @ e733d4cd475a972e425cf0bc609112d2f2990501)
```
after_1_search_panel.png 1400x900 362534B
after_2_whole_book.png 1400x900 362369B
before_1_search_panel.png 1400x900 348279B
before_2_whole_book.png 1400x900 360911B
compare_1_search_panel.png 800x770 127704B
compare_2_whole_book.png 800x770 144617B
```

## Harness (integration_test/shots_7977_test.dart, local only; flutter test integration_test/shots_7977_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=... --dart-define=PHASE=before|after [--dart-define=PREP=true once])
```dart
// Local-only helper for the #7977 screenshots (never committed).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/data_providers/tantivy_data_provider.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/text_book_search_screen.dart';
import 'package:otzaria/text_book/view/reader_line/reader_line_spec.dart';
import 'package:otzaria/widgets/smart_text/text_renderer_service.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');
const _line = int.fromEnvironment('LINE', defaultValue: 171);
const _prep = bool.fromEnvironment('PREP');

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

List<String> _texts() => <String>[
  for (final e in find.byType(Text).evaluate())
    if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
];

bool _onScreen(Element e) {
  final ro = e.renderObject;
  if (ro is! RenderBox || !ro.attached || !ro.hasSize) return false;
  final r = ro.localToGlobal(Offset.zero) & ro.size;
  return r.width > 0 && r.height > 0 && r.bottom > 0 && r.top < 900 && r.right > 0 && r.left < 1400;
}

String _rect(Element e) {
  final ro = e.renderObject as RenderBox;
  final r = ro.localToGlobal(Offset.zero) & ro.size;
  return '(${r.left.round()},${r.top.round()} ${r.width.round()}x${r.height.round()})';
}

/// טקסט מודגש = TextSpan עם צבע רקע.
List<String> _highlighted(InlineSpan span) {
  final out = <String>[];
  span.visitChildren((s) {
    if (s is TextSpan && s.text != null && s.text!.trim().isNotEmpty &&
        (s.style?.backgroundColor != null || s.style?.background != null ||
            s.style?.fontWeight == FontWeight.bold)) {
      out.add(s.text!);
    }
    return true;
  });
  return out;
}

bool _hasWord(String t) => t.contains('עירוי') || t.contains('ערוי');

void _logState(WidgetTester tester, String tag) {
  final pane = find.byType(TextBookSearchView);
  final inPane = <Element>{
    for (final e in find.descendant(of: pane, matching: find.byType(RichText)).evaluate()) e,
  };
  final paneTexts = [
    for (final e in find.descendant(of: pane, matching: find.byType(Text)).evaluate())
      if (_onScreen(e) && ((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
  ];
  _note('$tag: pane=${pane.evaluate().length} status=${paneTexts.where((t) => t.contains('תוצאות') || t.contains('נמצא')).toList()}');
  final results = <String>[];
  for (final e in inPane) {
    if (!_onScreen(e)) continue;
    final t = (e.widget as RichText).text.toPlainText();
    if (_hasWord(t)) results.add('forms=${RegExp(r'\S*ע[י]?רוי').allMatches(t).map((m) => m.group(0)).toList()} ${_rect(e)} hl=${_highlighted((e.widget as RichText).text)} "${t.length > 70 ? t.substring(0, 70) : t}"');
  }
  _note('$tag: result rows on screen with the word = ${results.length}');
  for (final r in results) {
    _note('$tag:   result: $r');
  }
  var shown = 0;
  for (final e in find.byType(RichText).evaluate()) {
    if (inPane.contains(e) || !_onScreen(e)) continue;
    final rt = e.widget as RichText;
    final t = rt.text.toPlainText();
    if (!_hasWord(t)) continue;
    final hl = _highlighted(rt.text);
    final dbg = <String>[];
    rt.text.visitChildren((c) {
      if (c is TextSpan && c.text != null && _hasWord(c.text!)) {
        dbg.add('"${c.text!.length > 40 ? c.text!.substring(0, 40) : c.text}" bg=${c.style?.backgroundColor} bgp=${c.style?.background?.color} w=${c.style?.fontWeight} col=${c.style?.color}');
      }
      return true;
    });
    _note('$tag:   reader paragraph with word ${_rect(e)} hl=$hl spans=$dbg');
    if (hl.isEmpty) continue;
    shown++;
    final i = t.indexOf(RegExp('ו?ע[י]?רוי'));
    _note('$tag:   text line ${_rect(e)} highlighted=$hl around="${t.substring(i < 20 ? 0 : i - 20, (i + 30).clamp(0, t.length))}"');
  }
  _note('$tag: visible text paragraphs with highlighted word = $shown');
  // הקורא: ה-HTML שהקורא מצייר לכל שורה גלויה (TextRendererService.processText
  // עם ה-RenderSettings של השורה) — הקטעים עם background-color הם ההדגשה.
  final hlRe = RegExp(r'(\S{0,3})<span style="[^"]*(?:background-color|otzaria-search-hit)[^"]*">(.*?)</span>');
  for (final e in find.byType(ReaderParagraphRun).evaluate()) {
    if (!_onScreen(e)) continue;
    for (final spec in (e.widget as ReaderParagraphRun).specs) {
      final html = TextRendererService.processText(spec.html, spec.settings);
      final marks = hlRe.allMatches(html).map((m) => '${m.group(1)}[${m.group(2)!.replaceAll(RegExp('<[^>]*>'), '')}]').toList();
      if (marks.isNotEmpty) {
        _note('$tag:   reader line ${spec.lineIndex} ${_rect(e)} highlighted=$marks');
      }
    }
  }
  var smart = 0;
  for (final e in find.byType(SmartTextWidget).evaluate()) {
    if (!_onScreen(e)) continue;
    final w = e.widget as SmartTextWidget;
    final html = TextRendererService.processText(w.text, w.settings);
    final marks = hlRe.allMatches(html).map((m) => '${m.group(1)}[${m.group(2)!.replaceAll(RegExp('<[^>]*>'), '')}]').toList();
    if (!_hasWord(w.text)) continue;
    smart++;
    _note('$tag:   reader text lines=${RegExp(r'ref=(\d+)_').allMatches(html).map((m) => m.group(1)).toSet()} ${_rect(e)} search="${w.settings.searchText}" options=${w.settings.searchOptions} highlighted=$marks');
  }
  _note('$tag: reader widgets: paragraphRuns=${find.byType(ReaderParagraphRun).evaluate().length} smartText=${find.byType(SmartTextWidget).evaluate().length} withWord=$smart');
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  final texts = _texts();
  _logState(tester, name);
  _note('$name: indexing=${texts.where((t) => t.contains('אינדוקס')).toList()} '
      'progress=${find.byType(LinearProgressIndicator).evaluate().length + find.byType(CircularProgressIndicator).evaluate().length} '
      'dialogs=${find.byType(Dialog).evaluate().length} '
      'nav labels ${['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'].where(texts.contains).toList()}');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('in-book search word options, empty engine (#7977)', timeout: Timeout.none, (tester) async {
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
    _note('phase=$_phase paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    await windowManager.setSize(const Size(1400, 900));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    final appCtx = tester.element(find.byType(App));
    appCtx.read<TabsBloc>().add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));

    final library = await DataRepository.instance.library;
    final books = library.getAllBooks().whereType<TextBook>().where((b) => b.title == 'תורת הבית הארוך').toList();
    _note('books titled "תורת הבית הארוך": ${books.length} ids=${books.map((b) => b.id).toList()}');
    final provider = TantivyDataProvider.instance;
    await provider.indexedBooksReady();
    final id = books.first.id;
    _note('index: indexedFilePaths=${provider.indexedFilePaths.length} '
        'containsBook=${provider.indexedFilePaths.where((p) => p == 'id:$id' || p.endsWith('/$id') || p.contains('תורת הבית הארוך')).toList()}');
    if (_prep) {
      final engine = await provider.engine;
      await engine.deleteDocumentsByFilePath(filePath: 'id:$id');
      await engine.commit();
      _note('PREP: deleted index documents of id:$id and committed');
      File('$_dir/finished.txt').writeAsStringSync('ok');
      return;
    }
    final tab = TextBookTab(book: books.first, index: _line);
    appCtx.read<TabsBloc>().add(AddTab(tab));
    appCtx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    for (var i = 0; i < 120; i++) {
      await _pumpFor(tester, const Duration(milliseconds: 500));
      if (tab.bloc.state is TextBookLoaded) break;
    }
    await _pumpFor(tester, const Duration(seconds: 3));
    var st = tab.bloc.state;
    _note('book state=${st.runtimeType} lines=${st is TextBookLoaded ? st.content.length : null} '
        'leftPane=${st is TextBookLoaded ? st.showLeftPane : null}');
    if (st is TextBookLoaded) {
      for (final l in [_line - 2, _line - 1, _line, _line + 1, _line + 2]) {
        if (l < st.content.length) {
          final c = st.content[l].replaceAll(RegExp('<[^>]*>'), '');
          final m = RegExp(r'\S*ע[י]?רוי\S*').allMatches(c).map((m) => m.group(0)).toList();
          _note('content[$l] word forms=$m');
        }
      }
    }
    if (st is TextBookLoaded && !st.showLeftPane) {
      tab.bloc.add(const ToggleLeftPane(true));
      await _pumpFor(tester, const Duration(seconds: 3));
    }
    final searchTab = find.descendant(of: find.byType(Tab), matching: find.text('חיפוש'));
    _note('search tab labels=${searchTab.evaluate().length}');
    await tester.tap(searchTab.first, warnIfMissed: false);
    await _pumpFor(tester, const Duration(seconds: 2));
    final field = find.descendant(of: find.byType(TextBookSearchView), matching: find.byType(TextField));
    _note('search field=${field.evaluate().length}');
    await tester.enterText(field.first, 'עירוי');
    await _pumpFor(tester, const Duration(seconds: 4));
    _logState(tester, 'plain query (no options)');
    final gear = find.descendant(of: find.byType(TextBookSearchView), matching: find.byTooltip('הגדרות חיפוש'));
    _note('advanced button=${gear.evaluate().length}');
    await tester.tap(gear.first, warnIfMissed: false);
    await _pumpFor(tester, const Duration(seconds: 3));
    for (final key in ['קידומות דקדוקיות', 'סיומות דקדוקיות', 'כתיב מלא/חסר']) {
      final chip = find.widgetWithText(FilterChip, key);
      _note('chip "$key"=${chip.evaluate().length} selected=${chip.evaluate().isEmpty ? null : (chip.evaluate().first.widget as FilterChip).selected}');
      if (chip.evaluate().isNotEmpty && !(chip.evaluate().first.widget as FilterChip).selected) {
        await tester.tap(chip.first, warnIfMissed: false);
        await _pumpFor(tester, const Duration(seconds: 1));
      }
      _note('chip "$key" after tap selected=${chip.evaluate().isEmpty ? null : (chip.evaluate().first.widget as FilterChip).selected}');
    }
    final submit = find.byKey(const ValueKey('search-dialog-submit'));
    _note('submit=${submit.evaluate().length}');
    await tester.tap(submit.first, warnIfMissed: false);
    await _pumpFor(tester, const Duration(seconds: 8));
    st = tab.bloc.state;
    if (st is TextBookLoaded) {
      _note('bloc searchText="${st.searchText}" options=${st.searchOptions}');
    }
    final booklet = find.descendant(of: find.byType(TextBookSearchView), matching: find.byType(Tooltip));
    _note('pane tooltips=${booklet.evaluate().map((e) => (e.widget as Tooltip).message).whereType<String>().toList()}');
    await _shot(tester, '2_whole_book');
    final limit = find.descendant(of: find.byType(TextBookSearchView), matching: find.byTooltip('חפש רק בקטע הנוכחי'));
    _note('limit-to-section button=${limit.evaluate().length}');
    if (limit.evaluate().isNotEmpty) {
      await tester.tap(limit.first, warnIfMissed: false);
      await _pumpFor(tester, const Duration(seconds: 6));
    }
    // גוללים את רשימת התוצאות (בלי לגעת בקורא) עד שורת תוצאה עם "ועירוי"/"וערוי".
    final prefixedRow = find.descendant(
      of: find.byType(TextBookSearchView),
      matching: find.byWidgetPredicate((w) => w is RichText &&
          RegExp(r'(^|\s)וע[י]?רוי').hasMatch(w.text.toPlainText()) &&
          !RegExp(r'(^|\s)עירוי').hasMatch(w.text.toPlainText())),
    );
    final scrollables = find.descendant(of: find.byType(TextBookSearchView), matching: find.byType(Scrollable));
    _note('results scrollables=${scrollables.evaluate().length} prefixed rows built=${prefixedRow.evaluate().length}');
    try {
      await tester.scrollUntilVisible(prefixedRow.first, 150, scrollable: scrollables.last, maxScrolls: 60);
      await _pumpFor(tester, const Duration(seconds: 1));
      await tester.drag(scrollables.last, const Offset(0, 250));
      await _pumpFor(tester, const Duration(seconds: 1));
      _note('scrolled the results list to the first row with a ו-prefixed form only (no bare עירוי in the row)');
    } catch (e) {
      _note('no result row with a ו-prefixed form only (no bare עירוי in the row) in the list (${e.runtimeType})');
    }
    _note('pane tooltips after limit=${find.descendant(of: find.byType(TextBookSearchView), matching: find.byType(Tooltip)).evaluate().map((e) => (e.widget as Tooltip).message).whereType<String>().toList()}');
    await _shot(tester, '1_search_panel');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
