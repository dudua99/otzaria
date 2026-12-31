DONE

twin8554m (#8554, PR #8593) real-app captures of mixed twin/regular tabs. Ubuntu 24.04 native build (no chroot), x86_64, 4 cpu, 15 GB; Flutter 3.50.1; rustc 1.100.1 (20ddd0171 2026-11-25); clang-14; WPE 2.48.7 (sha256 verified) + lunar libicu72/libavif15/libdav1d6 + libjpeg-turbo 2.1.5 in /opt/wpe-sdk/lib. Debug build (flutter test -d linux), Xvfb :99 + openbox, window 1280x800, DPR 1, light theme, LANG=he_IL.UTF-8, nav rail Hebrew.

BEFORE: aa70ad07f (upstream/dev = PR base). AFTER: 673f4d925 = PR #8593 head (4 commits on aa70ad07f, checked out as is).
Library v44-20261218123905 seforim-schema7.db.zst (parts and whole sha256 verified against its manifest). The v44 prebuilt index is the old engine's root-level Tantivy layout (current dev reads index/library), so it was not used; keyAutoUpdateIndex=false; indexing={} before every shot.

Not as planned: 1st BEFORE run: indexing toast (first start, setting not yet stored), the pinned tab survived CloseAllTabs into the next set (13 tabs), and משנה ברורה opened as a combined tab. Harness fixed (unpin before close, ערוך השולחן instead). 2nd BEFORE run without the text-width log. Only the 3rd BEFORE run is used. The 1st AFTER run was cut by a container restart after 2 shots; AFTER was re-run whole. No FLUTTER ERROR lines in the used runs. AE dev vs PR: 8=1220 px, 12=1496, 16=1526; the diff bounding box is only y 15..28 (the tab titles).

Captures: qa-shots/8554-mixed-real @ 11a84a0910a2aa7af4460747681f7bcfa1fe61b0
- dev_mixed_tabs12.png 1280x800
- dev_mixed_tabs16.png 1280x800
- dev_mixed_tabs8.png 1280x800
- pr_mixed_tabs12.png 1280x800
- pr_mixed_tabs16.png 1280x800
- pr_mixed_tabs8.png 1280x800
- strip_tabs12_dev_pr.png 1280x108
- strip_tabs12_dev_pr_zoom.png 2560x216
- strip_tabs16_dev_pr.png 1280x108
- strip_tabs16_dev_pr_zoom.png 2560x216
- strip_tabs8_dev_pr.png 1280x108
- strip_tabs8_dev_pr_zoom.png 2560x216
strip_*: top 48 px of dev (top) and PR (bottom), 6 px white gap; _zoom = x2 nearest neighbour.

## [SHOTS] log BEFORE
```
paths lib=/root/.local/share/otzaria/books
pre-shot tabs8 nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0 tabs=8 twins=4 current=4
  tab x=949 w=102.4 twin=true pinned=false title="שולחן ערוך, אורח חיים" loc="סימן סא"
    text "סימן סא" full=48.4 clip=54.4
  tab x=846 w=102.4 twin=false pinned=true title="שמות" loc="פרק יד"
    text "שמות" full=32.4 clip=26.9
  tab x=744 w=102.4 twin=true pinned=false title="בראשית" loc="פרק ג"
    text "פרק ג" full=36.8 clip=48.9
  tab x=641 w=102.4 twin=false pinned=false title="מסילת ישרים" loc="פרק יא"
    text "מסילת ישרים" full=76.7 clip=48.9
  tab x=539 w=102.4 twin=true pinned=false title="שולחן ערוך, אורח חיים" loc="סימן שמא"
    text "סימן שמא" full=64.4 clip=46.2
  tab x=437 w=102.4 twin=false pinned=false title="אור החיים על בראשית" loc="פרק יא, פסוק לב"
    text "אור החיים על בראשית" full=132.6 clip=48.9
  tab x=334 w=102.4 twin=true pinned=false title="בראשית" loc="פרק לב"
    text "פרק לב" full=47.1 clip=48.9
  tab x=232 w=102.4 twin=false pinned=false title="איוב" loc="פרק כב"
    text "איוב" full=24.4 clip=48.9
ready tabs8 window=1280x800
pre-shot tabs12 nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0 tabs=12 twins=6 current=6
  tab x=983 w=68.2 twin=true pinned=false title="שולחן ערוך, אורח חיים" loc="סימן סא"
    text "סימן סא" full=48.4 clip=49.1
  tab x=914 w=68.2 twin=false pinned=true title="שמות" loc="פרק יד"
    text "שמות" full=32.4 clip=23.7
  tab x=846 w=68.2 twin=true pinned=false title="בראשית" loc="פרק ג"
    text "פרק ג" full=36.8 clip=43.9
  tab x=778 w=68.2 twin=false pinned=false title="מסילת ישרים" loc="פרק יא"
    text "מסילת ישרים" full=76.7 clip=43.9
  tab x=710 w=68.2 twin=true pinned=false title="ערוך השולחן" loc="אורח חיים, סימן שח"
    text "אורח חיים, סימן שח" full=117.3 clip=43.9
  tab x=641 w=68.2 twin=false pinned=false title="חיי אדם" loc="כלל סב"
    text "חיי אדם" full=46.1 clip=43.9
  tab x=573 w=68.2 twin=true pinned=false title="שולחן ערוך, אורח חיים" loc="סימן שמא"
    text "סימן שמא" full=64.4 clip=26.6
  tab x=505 w=68.2 twin=false pinned=false title="אור החיים על בראשית" loc="פרק יא, פסוק לב"
    text "אור החיים על בראשית" full=132.6 clip=43.9
  tab x=437 w=68.2 twin=true pinned=false title="בראשית" loc="פרק לב"
    text "פרק לב" full=47.1 clip=43.9
  tab x=368 w=68.2 twin=false pinned=false title="איוב" loc="פרק כב"
    text "איוב" full=24.4 clip=43.9
  tab x=300 w=68.2 twin=false pinned=false title="ספר החינוך" loc="מצוה קנא"
    text "ספר החינוך" full=68.5 clip=43.9
  tab x=232 w=68.2 twin=true pinned=false title="ערוך השולחן" loc="אבן העזר, סימן קכט"
    text "אבן העזר, סימן קכט" full=121.7 clip=43.9
ready tabs12 window=1280x800
pre-shot tabs16 nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0 tabs=16 twins=8 current=8
  tab x=1000 w=50.6 twin=true pinned=false title="שולחן ערוך, אורח חיים" loc="סימן סא"
    text "סימן סא" full=48.4 clip=37.2
  tab x=950 w=50.6 twin=false pinned=true title="שמות" loc="פרק יד"
    text "שמות" full=32.4 clip=15.8
  tab x=899 w=50.6 twin=true pinned=false title="ברכות" loc="דף ח."
    text "דף ח." full=34.6 clip=33.4
  tab x=849 w=50.6 twin=false pinned=false title="מורה נבוכים" loc="חלק א', פרק עב"
    text "מורה נבוכים" full=72.2 clip=33.4
  tab x=798 w=50.6 twin=true pinned=false title="בראשית" loc="פרק ג"
    text "פרק ג" full=36.8 clip=33.4
  tab x=747 w=50.6 twin=false pinned=false title="מסילת ישרים" loc="פרק יא"
    text "מסילת ישרים" full=76.7 clip=33.4
  tab x=697 w=50.6 twin=true pinned=false title="ערוך השולחן" loc="אורח חיים, סימן שח"
    text "אורח חיים, סימן שח" full=117.3 clip=33.4
  tab x=646 w=50.6 twin=false pinned=false title="חיי אדם" loc="כלל סב"
    text "חיי אדם" full=46.1 clip=33.4
  tab x=586 w=60.0 twin=true pinned=false title="שולחן ערוך, אורח חיים" loc="סימן שמא"
    text "סימן שמא" full=64.4 clip=23.3
  tab x=536 w=50.6 twin=false pinned=false title="אור החיים על בראשית" loc="פרק יא, פסוק לב"
    text "אור החיים על בראשית" full=132.6 clip=33.4
  tab x=485 w=50.6 twin=false pinned=false title="משנה תורה, הלכות תפילה וברכת כהנים" loc="פרק ד"
    text "משנה תורה, הלכות תפילה וברכת כהנים" full=237.6 clip=33.4
  tab x=434 w=50.6 twin=true pinned=false title="ברכות" loc="דף מ:"
    text "דף מ:" full=35.3 clip=33.4
  tab x=384 w=50.6 twin=true pinned=false title="בראשית" loc="פרק לב"
    text "פרק לב" full=47.1 clip=33.4
  tab x=333 w=50.6 twin=false pinned=false title="איוב" loc="פרק כב"
    text "איוב" full=24.4 clip=33.4
  tab x=283 w=50.6 twin=false pinned=false title="ספר החינוך" loc="מצוה קנא"
    text "ספר החינוך" full=68.5 clip=33.4
  tab x=232 w=50.6 twin=true pinned=false title="ערוך השולחן" loc="אבן העזר, סימן קכט"
    text "אבן העזר, סימן קכט" full=121.7 clip=33.4
ready tabs16 window=1280x800
finished
```
## [SHOTS] log AFTER
```
paths lib=/root/.local/share/otzaria/books
pre-shot tabs8 nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0 tabs=8 twins=4 current=4
  tab x=949 w=102.4 twin=true pinned=false title="שולחן ערוך, אורח חיים" loc="סימן סא"
    text "שולחן ערוך, אורח חיים" full=135.4 clip=24.0
    text ", סימן סא" full=57.3 clip=30.4
  tab x=846 w=102.4 twin=false pinned=true title="שמות" loc="פרק יד"
    text "שמות" full=32.4 clip=26.9
  tab x=744 w=102.4 twin=true pinned=false title="בראשית" loc="פרק ג"
    text "בראשית" full=47.6 clip=24.0
    text ", פרק ג" full=45.7 clip=24.9
  tab x=641 w=102.4 twin=false pinned=false title="מסילת ישרים" loc="פרק יא"
    text "מסילת ישרים" full=76.7 clip=48.9
  tab x=539 w=102.4 twin=true pinned=false title="שולחן ערוך, אורח חיים" loc="סימן שמא"
    text "שולחן ערוך, אורח חיים" full=149.6 clip=24.0
    text ", סימן שמא" full=74.6 clip=22.2
  tab x=437 w=102.4 twin=false pinned=false title="אור החיים על בראשית" loc="פרק יא, פסוק לב"
    text "אור החיים על בראשית" full=132.6 clip=48.9
  tab x=334 w=102.4 twin=true pinned=false title="בראשית" loc="פרק לב"
    text "בראשית" full=47.6 clip=24.0
    text ", פרק לב" full=56.0 clip=24.9
  tab x=232 w=102.4 twin=false pinned=false title="איוב" loc="פרק כב"
    text "איוב" full=24.4 clip=48.9
ready tabs8 window=1280x800
pre-shot tabs12 nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0 tabs=12 twins=6 current=6
  tab x=983 w=68.2 twin=true pinned=false title="שולחן ערוך, אורח חיים" loc="סימן סא"
    text "שולחן ערוך, אורח חיים" full=135.4 clip=24.0
    text ", סימן סא" full=57.3 clip=25.1
  tab x=914 w=68.2 twin=false pinned=true title="שמות" loc="פרק יד"
    text "שמות" full=32.4 clip=23.7
  tab x=846 w=68.2 twin=true pinned=false title="בראשית" loc="פרק ג"
    text "בראשית" full=47.6 clip=24.0
    text ", פרק ג" full=45.7 clip=19.9
  tab x=778 w=68.2 twin=false pinned=false title="מסילת ישרים" loc="פרק יא"
    text "מסילת ישרים" full=76.7 clip=43.9
  tab x=710 w=68.2 twin=true pinned=false title="ערוך השולחן" loc="אורח חיים, סימן שח"
    text "ערוך השולחן" full=76.2 clip=24.0
    text ", אורח חיים, סימן שח" full=126.2 clip=19.9
  tab x=641 w=68.2 twin=false pinned=false title="חיי אדם" loc="כלל סב"
    text "חיי אדם" full=46.1 clip=43.9
  tab x=573 w=68.2 twin=true pinned=false title="שולחן ערוך, אורח חיים" loc="סימן שמא"
    text "שולחן ערוך, אורח חיים" full=149.6 clip=24.0
    text ", סימן שמא" full=74.6 clip=2.6
  tab x=505 w=68.2 twin=false pinned=false title="אור החיים על בראשית" loc="פרק יא, פסוק לב"
    text "אור החיים על בראשית" full=132.6 clip=43.9
  tab x=437 w=68.2 twin=true pinned=false title="בראשית" loc="פרק לב"
    text "בראשית" full=47.6 clip=24.0
    text ", פרק לב" full=56.0 clip=19.9
  tab x=368 w=68.2 twin=false pinned=false title="איוב" loc="פרק כב"
    text "איוב" full=24.4 clip=43.9
  tab x=300 w=68.2 twin=false pinned=false title="ספר החינוך" loc="מצוה קנא"
    text "ספר החינוך" full=68.5 clip=43.9
  tab x=232 w=68.2 twin=true pinned=false title="ערוך השולחן" loc="אבן העזר, סימן קכט"
    text "ערוך השולחן" full=76.2 clip=24.0
    text ", אבן העזר, סימן קכט" full=130.6 clip=19.9
ready tabs12 window=1280x800
pre-shot tabs16 nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0 tabs=16 twins=8 current=8
  tab x=1000 w=50.6 twin=true pinned=false title="שולחן ערוך, אורח חיים" loc="סימן סא"
    text "שולחן ערוך, אורח חיים" full=135.4 clip=24.0
    text ", סימן סא" full=57.3 clip=13.2
  tab x=950 w=50.6 twin=false pinned=true title="שמות" loc="פרק יד"
    text "שמות" full=32.4 clip=15.8
  tab x=899 w=50.6 twin=true pinned=false title="ברכות" loc="דף ח."
    text "ברכות" full=36.4 clip=24.0
    text ", דף ח." full=43.5 clip=9.4
  tab x=849 w=50.6 twin=false pinned=false title="מורה נבוכים" loc="חלק א', פרק עב"
    text "מורה נבוכים" full=72.2 clip=33.4
  tab x=798 w=50.6 twin=true pinned=false title="בראשית" loc="פרק ג"
    text "בראשית" full=47.6 clip=24.0
    text ", פרק ג" full=45.7 clip=9.4
  tab x=747 w=50.6 twin=false pinned=false title="מסילת ישרים" loc="פרק יא"
    text "מסילת ישרים" full=76.7 clip=33.4
  tab x=697 w=50.6 twin=true pinned=false title="ערוך השולחן" loc="אורח חיים, סימן שח"
    text "ערוך השולחן" full=76.2 clip=24.0
    text ", אורח חיים, סימן שח" full=126.2 clip=9.4
  tab x=646 w=50.6 twin=false pinned=false title="חיי אדם" loc="כלל סב"
    text "חיי אדם" full=46.1 clip=33.4
  tab x=586 w=60.0 twin=true pinned=false title="שולחן ערוך, אורח חיים" loc="סימן שמא"
    text "שולחן ערוך, אורח חיים" full=149.6 clip=23.3
    text ", סימן שמא" full=74.6 clip=0.0
  tab x=536 w=50.6 twin=false pinned=false title="אור החיים על בראשית" loc="פרק יא, פסוק לב"
    text "אור החיים על בראשית" full=132.6 clip=33.4
  tab x=485 w=50.6 twin=false pinned=false title="משנה תורה, הלכות תפילה וברכת כהנים" loc="פרק ד"
    text "משנה תורה, הלכות תפילה וברכת כהנים" full=237.6 clip=33.4
  tab x=434 w=50.6 twin=true pinned=false title="ברכות" loc="דף מ:"
    text "ברכות" full=36.4 clip=24.0
    text ", דף מ:" full=44.2 clip=9.4
  tab x=384 w=50.6 twin=true pinned=false title="בראשית" loc="פרק לב"
    text "בראשית" full=47.6 clip=24.0
    text ", פרק לב" full=56.0 clip=9.4
  tab x=333 w=50.6 twin=false pinned=false title="איוב" loc="פרק כב"
    text "איוב" full=24.4 clip=33.4
  tab x=283 w=50.6 twin=false pinned=false title="ספר החינוך" loc="מצוה קנא"
    text "ספר החינוך" full=68.5 clip=33.4
  tab x=232 w=50.6 twin=true pinned=false title="ערוך השולחן" loc="אבן העזר, סימן קכט"
    text "ערוך השולחן" full=76.2 clip=24.0
    text ", אבן העזר, סימן קכט" full=130.6 clip=9.4
ready tabs16 window=1280x800
finished
```
## watch.log
```
13:54:15 watching /tmp/w/shots_before
13:55:15 captured tabs8 wid=8388611 size=1280x800
13:55:49 captured tabs12 wid=8388611 size=1280x800
13:56:24 captured tabs16 wid=8388611 size=1280x800
13:56:27 finished
14:01:31 watching /tmp/w/shots_after
14:03:25 captured tabs8 wid=8388611 size=1280x800
14:04:01 captured tabs12 wid=8388611 size=1280x800
14:04:38 captured tabs16 wid=8388611 size=1280x800
14:04:41 finished
```
## integration_test/shots_8554m_test.dart (local only)
```dart
// Local-only helper for the #8554 mixed-tab screenshots (never committed).
// One strip with twin tabs (the same book open twice at another place) and
// regular tabs, mixed order, long and short names, one pinned tab.
// Run: flutter test integration_test/shots_8554m_test.dart -d linux --dart-define=SHOTS_DIR=<dir>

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
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/navigation/view/tab_visuals.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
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

// (title, fraction of the book) in strip order. A title that appears twice
// is a twin pair. PIN marks the pinned tab.
const _base = <(String, double)>[
  ('שולחן ערוך, אורח חיים', 0.10),
  ('שמות', 0.30),
  ('בראשית', 0.05),
  ('מסילת ישרים', 0.40),
  ('שולחן ערוך, אורח חיים', 0.55),
  ('אור החיים על בראשית', 0.20),
  ('בראשית', 0.62),
  ('איוב', 0.50),
];
const _more12 = <(String, double)>[
  ('ערוך השולחן', 0.15),
  ('חיי אדם', 0.30),
  ('ספר החינוך', 0.25),
  ('ערוך השולחן', 0.70),
];
const _more16 = <(String, double)>[
  ('ברכות', 0.12),
  ('מורה נבוכים', 0.35),
  ('משנה תורה, הלכות תפילה וברכת כהנים', 0.20),
  ('ברכות', 0.66),
];
const _pinTitle = 'שמות';
// book.totalLines in library v44 (seforim-schema7).
const _totals = <String, int>{
  'שולחן ערוך, אורח חיים': 5554,
  'שמות': 1251,
  'בראשית': 1584,
  'מסילת ישרים': 955,
  'אור החיים על בראשית': 2204,
  'איוב': 1113,
  'ערוך השולחן': 27681,
  'חיי אדם': 3333,
  'ספר החינוך': 3284,
  'ברכות': 2875,
  'מורה נבוכים': 1662,
  'משנה תורה, הלכות תפילה וברכת כהנים': 257,
};

void _state(String name, TabsBloc tabs) {
  final nav = <String, int>{
    for (final l in ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'])
      l: find.text(l).evaluate().length,
  };
  final indexing = <String>{
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').contains('אינדוקס'))
        (e.widget as Text).data!,
  };
  final twins = tabsWithTwinTitle(tabs.state.tabs);
  _note(
    'pre-shot $name nav=$nav indexing=$indexing '
    'progress=${find.byType(ProgressIndicator).evaluate().length} '
    'dialogs=${find.byType(Dialog).evaluate().length} '
    'tabs=${tabs.state.tabs.length} twins=${twins.length} '
    'current=${tabs.state.currentTabIndex}',
  );
  for (final e in find.byType(LiveTabTitleBuilder).evaluate()) {
    final w = e.widget as LiveTabTitleBuilder;
    final t = w.tab;
    final box = e.renderObject as RenderBox?;
    final loc = t is TextBookTab ? t.currentTitle.value : '';
    final x = box != null && box.hasSize
        ? box.localToGlobal(Offset.zero).dx.round()
        : -1;
    _note(
      '  tab x=$x w=${box?.size.width.toStringAsFixed(1)} '
      'twin=${twins.contains(t)} pinned=${t.isPinned} '
      'title="${t.title}" loc="$loc"',
    );
    // What the strip paints: every Text in the tab, its full width and the
    // width of the clip it is painted in (visible part).
    for (final te in find
        .descendant(of: find.byWidget(w), matching: find.byType(Text))
        .evaluate()) {
      final tw = te.widget as Text;
      final rb = te.renderObject as RenderBox?;
      double? clip;
      te.visitAncestorElements((a) {
        final ro = a.renderObject;
        if (ro is RenderClipRect && ro.hasSize) {
          clip = ro.size.width;
          return false;
        }
        return a.widget is! LiveTabTitleBuilder;
      });
      _note(
        '    text "${tw.data}" full=${rb?.size.width.toStringAsFixed(1)} '
        'clip=${clip?.toStringAsFixed(1) ?? '-'}',
      );
    }
  }
}

Future<void> _shot(WidgetTester tester, String name, TabsBloc tabs) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  _state(name, tabs);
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

  testWidgets('mixed twin and regular tabs (#8554)', timeout: Timeout.none, (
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
    final libPath = await AppPaths.getLibraryPath();
    _note('paths lib=$libPath');
    if (libPath !=
        '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final library = await DataRepository.instance.library;
    await _pumpFor(tester, const Duration(seconds: 8));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    tabs.add(CloseAllTabs());
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    final books = {
      for (final b in library.getAllBooks().whereType<TextBook>()) b.title: b,
    };

    Future<void> openSet(List<(String, double)> spec) async {
      // CloseAllTabs keeps pinned tabs: unpin first.
      for (final t in tabs.state.tabs.where((t) => t.isPinned).toList()) {
        tabs.add(TogglePinTab(t));
        await _pumpFor(tester, const Duration(milliseconds: 300));
      }
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      for (final (title, frac) in spec) {
        final book = books[title];
        if (book == null) {
          _note('MISSING book "$title"');
          continue;
        }
        final total = _totals[title]!;
        tabs.add(AddTab(TextBookTab(book: book, index: (total * frac).floor())));
        await _pumpFor(tester, const Duration(milliseconds: 700));
      }
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 4));
      final pin = tabs.state.tabs.firstWhere((t) => t.title == _pinTitle);
      tabs.add(TogglePinTab(pin));
      await _pumpFor(tester, const Duration(seconds: 2));
      // The active tab: the second tab of the first twin pair (the last one
      // opened stays current otherwise); a background twin shows the narrow
      // width.
      final idx = tabs.state.tabs.lastIndexWhere(
        (t) => t.title == 'שולחן ערוך, אורח חיים',
      );
      tabs.add(SetCurrentTab(idx));
      await _pumpFor(tester, const Duration(seconds: 8));
      for (final t in tabs.state.tabs.whereType<TextBookTab>()) {
        await t.ensureLocationTitle();
      }
      await _waitUntil(
        tester,
        () => tabs.state.tabs.whereType<TextBookTab>().every(
          (t) => t.currentTitle.value.isNotEmpty,
        ),
        timeout: const Duration(seconds: 60),
      );
      await _pumpFor(tester, const Duration(seconds: 3));
    }

    final s8 = [..._base];
    final s12 = [..._base.sublist(0, 4), ..._more12.sublist(0, 2),
      ..._base.sublist(4), ..._more12.sublist(2)];
    final s16 = [..._base.sublist(0, 2), ..._more16.sublist(0, 2),
      ..._base.sublist(2, 4), ..._more12.sublist(0, 2), ..._base.sublist(4, 6),
      ..._more16.sublist(2), ..._base.sublist(6), ..._more12.sublist(2)];
    for (final (n, spec) in [(8, s8), (12, s12), (16, s16)]) {
      await openSet(spec);
      await _shot(tester, 'tabs$n', tabs);
    }

    for (final t in tabs.state.tabs.where((t) => t.isPinned).toList()) {
      tabs.add(TogglePinTab(t));
      await _pumpFor(tester, const Duration(milliseconds: 300));
    }
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
