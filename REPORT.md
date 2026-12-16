DONE

# #7392 real-app shots (QA 7392q, worker 00-B, 16.12)
Env: PRETTY_NAME="Ubuntu 24.04.5 LTS", native (no chroot), Flutter 3.50.1, rustc 1.100.1 (20ddd0171 2026-11-25), WPE runtime 2.48.7 + lunar sonames + libjpeg 2.1.5 (SHOTS.md recipe).
BEFORE = upstream/dev 4a51d40eb; AFTER = 4a51d40eb + cherry-pick 96740e113 ff4229172 2c223b55e 7c5cf52e6 (local 115b06531, not pushed). Library v41-20261126162443 (sha verified). Window sizes 1280x860, 1000x760, 1920x1080; LANG=he_IL.UTF-8. No index archive (BEFORE shows the indexing toast, AFTER not — index created during the first run).

## BEFORE log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
nav labels: [ספרייה=2, איתור=1, חיפוש=1, הגדרות=1, Library=0]
library text fields: 1
noise: indexingTexts=2 progress=1 snack=0 dialogs=0
book cards: 72
row#0 links=[תלמוד בבלי, סדר קדשים] width=260 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "סדר קדשים" w=61]
row#1 links=[משנה, סדר קדשים] width=260 paragraphs=["משנה" w=30, ", " w=8, "סדר קדשים" w=61]
row#2 links=[תוספתא, דפוס וילנא, סדר קדשים] width=260 paragraphs=["תוספתא" w=45, ", " w=8, "דפוס וילנא" w=57, ", " w=8, "סדר קדשים" w=61]
row#3 links=[רבנו יצחק אלפסי [הרי"ף]] width=260 paragraphs=["רבנו יצחק אלפסי [הרי"ף]" w=137]
row#4 links=[תלמוד בבלי, ראשונים, רי״ף, סדר קדשים] width=260 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "ראשונים" w=45, ", " w=8, "רי״ף" w=23, ", " w=8, "סדר קדשים" w=61]
row#5 links=[רבנו נסים [הר"ן] גירונדי] width=260 paragraphs=["רבנו נסים [הר"ן] גירונדי" w=128]
row#6 links=[תלמוד בבלי, ראשונים, רי״ף, מפרשים, ר״ן] width=260 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "ראשונים" w=45, ", " w=8, "רי״ף" w=23, ", " w=8, "מפרשים" w=44, ", " w=8, "ר״ן" w=16]
row#7 links=[רש״י] width=260 paragraphs=["רש״י" w=25]
row#8 links=[תלמוד בבלי, ראשונים, רש״י, סדר קדשים] width=260 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "ראשונים" w=45, ", " w=8, "רש״י" w=25, ", " w=8, "סדר קדשים" w=61]
row#9 links=[רבנו שלמה אבן אדרת [הרשב"א]] width=260 paragraphs=["רבנו שלמה אבן אדרת [הרשב"א]" w=173]
row#10 links=[תלמוד בבלי, ראשונים, רשב״א, סדר קדשים] width=260 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "ראשונים" w=45, ", " w=8, "רשב״א" w=36, ", " w=8, "סדר קדשים" w=61]
row#11 links=[רבנו מנחם לבית מאיר [המאירי]] width=260 paragraphs=["רבנו מנחם לבית מאיר [המאירי]" w=168]
ready p1280 window=1280x860
noise: indexingTexts=2 progress=1 snack=0 dialogs=0
book cards: 72
row#0 links=[תלמוד בבלי, סדר קדשים] width=169 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "סדר קדשים" w=61]
row#1 links=[משנה, סדר קדשים] width=169 paragraphs=["משנה" w=30, ", " w=8, "סדר קדשים" w=61]
row#2 links=[תוספתא, דפוס וילנא, סדר קדשים] width=169 paragraphs=["תוספתא"[CUT] w=42, ", " w=8, "דפוס וילנא"[CUT] w=54, ", " w=8, "סדר קדשים"[CUT] w=58]
row#3 links=[רבנו יצחק אלפסי [הרי"ף]] width=169 paragraphs=["רבנו יצחק אלפסי [הרי"ף]" w=137]
row#4 links=[תלמוד בבלי, ראשונים, רי״ף, סדר קדשים] width=169 paragraphs=["תלמוד בבלי"[CUT] w=48, ", " w=8, "ראשונים"[CUT] w=34, ", " w=8, "רי״ף"[CUT] w=18, ", " w=8, "סדר קדשים"[CUT] w=46]
row#5 links=[רבנו נסים [הר"ן] גירונדי] width=169 paragraphs=["רבנו נסים [הר"ן] גירונדי" w=128]
row#6 links=[תלמוד בבלי, ראשונים, רי״ף, מפרשים, ר״ן] width=169 paragraphs=["תלמוד בבלי"[CUT] w=46, ", " w=8, "ראשונים"[CUT] w=32, ", " w=8, "רי״ף"[CUT] w=17, ", " w=8, "מפרשים"[CUT] w=31, ", " w=8, "ר״ן"[CUT] w=11]
row#7 links=[רש״י] width=169 paragraphs=["רש״י" w=25]
row#8 links=[תלמוד בבלי, ראשונים, רש״י, סדר קדשים] width=169 paragraphs=["תלמוד בבלי"[CUT] w=48, ", " w=8, "ראשונים"[CUT] w=33, ", " w=8, "רש״י"[CUT] w=19, ", " w=8, "סדר קדשים"[CUT] w=46]
row#9 links=[רבנו שלמה אבן אדרת [הרשב"א]] width=169 paragraphs=["רבנו שלמה אבן אדרת [הרשב"א]" w=169]
row#10 links=[תלמוד בבלי, ראשונים, רשב״א, סדר קדשים] width=169 paragraphs=["תלמוד בבלי"[CUT] w=45, ", " w=8, "ראשונים"[CUT] w=32, ", " w=8, "רשב״א"[CUT] w=25, ", " w=8, "סדר קדשים"[CUT] w=44]
row#11 links=[רבנו מנחם לבית מאיר [המאירי]] width=169 paragraphs=["רבנו מנחם לבית מאיר [המאירי]" w=168]
ready p1000 window=1000x760
noise: indexingTexts=2 progress=1 snack=0 dialogs=0
book cards: 72
row#0 links=[תלמוד בבלי, סדר קדשים] width=188 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "סדר קדשים" w=61]
row#1 links=[משנה, סדר קדשים] width=188 paragraphs=["משנה" w=30, ", " w=8, "סדר קדשים" w=61]
row#2 links=[תוספתא, דפוס וילנא, סדר קדשים] width=188 paragraphs=["תוספתא" w=45, ", " w=8, "דפוס וילנא" w=57, ", " w=8, "סדר קדשים" w=61]
row#3 links=[רבנו יצחק אלפסי [הרי"ף]] width=188 paragraphs=["רבנו יצחק אלפסי [הרי"ף]" w=137]
row#4 links=[תלמוד בבלי, ראשונים, רי״ף, סדר קדשים] width=188 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "ראשונים" w=45, ", " w=8, "רי״ף" w=23, ", " w=8, "סדר קדשים" w=61]
row#5 links=[רבנו נסים [הר"ן] גירונדי] width=188 paragraphs=["רבנו נסים [הר"ן] גירונדי" w=128]
row#6 links=[תלמוד בבלי, ראשונים, רי״ף, מפרשים, ר״ן] width=188 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "ראשונים" w=45, ", " w=8, "רי״ף" w=23, ", " w=8, "מפרשים" w=44, ", " w=8, "ר״ן" w=16]
row#7 links=[רש״י] width=188 paragraphs=["רש״י" w=25]
row#8 links=[תלמוד בבלי, ראשונים, רש״י, סדר קדשים] width=188 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "ראשונים" w=45, ", " w=8, "רש״י" w=25, ", " w=8, "סדר קדשים" w=61]
row#9 links=[רבנו שלמה אבן אדרת [הרשב"א]] width=188 paragraphs=["רבנו שלמה אבן אדרת [הרשב"א]" w=173]
row#10 links=[תלמוד בבלי, ראשונים, רשב״א, סדר קדשים] width=188 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "ראשונים" w=45, ", " w=8, "רשב״א" w=36, ", " w=8, "סדר קדשים" w=61]
row#11 links=[רבנו מנחם לבית מאיר [המאירי]] width=188 paragraphs=["רבנו מנחם לבית מאיר [המאירי]" w=168]
ready p1920 window=1920x1080
finished
03:39:58 watching /tmp/shots_before
03:43:03 captured p1280 wid=8388611 size=1280x860
03:43:10 captured p1000 wid=8388611 size=1000x760
03:43:18 captured p1920 wid=8388611 size=1920x1080
03:43:18 finished
```
## AFTER log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
nav labels: [ספרייה=2, איתור=1, חיפוש=1, הגדרות=1, Library=0]
library text fields: 1
noise: indexingTexts=0 progress=0 snack=0 dialogs=0
book cards: 72
row#0 links=[תלמוד בבלי, סדר קדשים] width=260 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "סדר קדשים" w=61]
row#1 links=[משנה, סדר קדשים] width=260 paragraphs=["משנה" w=30, ", " w=8, "סדר קדשים" w=61]
row#2 links=[תוספתא, דפוס וילנא, סדר קדשים] width=260 paragraphs=["תוספתא" w=45, ", " w=8, "דפוס וילנא" w=57, ", " w=8, "סדר קדשים" w=61]
row#3 links=[רבנו יצחק אלפסי [הרי"ף]] width=260 paragraphs=["רבנו יצחק אלפסי [הרי"ף]" w=137]
row#4 links=[תלמוד בבלי, ראשונים, רי״ף, סדר קדשים] width=260 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "ראשונים" w=45, ", " w=8, "רי״ף" w=23, ", " w=8, "סדר קדשים" w=61]
row#5 links=[רבנו נסים [הר"ן] גירונדי] width=260 paragraphs=["רבנו נסים [הר"ן] גירונדי" w=128]
row#6 links=[תלמוד בבלי, ראשונים, רי״ף, מפרשים, ר״ן] width=260 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "ראשונים" w=45, ", " w=8, "רי״ף" w=23, ", " w=8, "מפרשים" w=44, ", " w=8, "ר״ן" w=16]
row#7 links=[רש״י] width=260 paragraphs=["רש״י" w=25]
row#8 links=[תלמוד בבלי, ראשונים, רש״י, סדר קדשים] width=260 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "ראשונים" w=45, ", " w=8, "רש״י" w=25, ", " w=8, "סדר קדשים" w=61]
row#9 links=[רבנו שלמה אבן אדרת [הרשב"א]] width=260 paragraphs=["רבנו שלמה אבן אדרת [הרשב"א]" w=173]
row#10 links=[תלמוד בבלי, ראשונים, רשב״א, סדר קדשים] width=260 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "ראשונים" w=45, ", " w=8, "רשב״א" w=36, ", " w=8, "סדר קדשים" w=61]
row#11 links=[רבנו מנחם לבית מאיר [המאירי]] width=260 paragraphs=["רבנו מנחם לבית מאיר [המאירי]" w=168]
ready p1280 window=1280x860
noise: indexingTexts=0 progress=0 snack=0 dialogs=0
book cards: 72
row#0 links=[תלמוד בבלי, סדר קדשים] width=169 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "סדר קדשים" w=61]
row#1 links=[משנה, סדר קדשים] width=169 paragraphs=["משנה" w=30, ", " w=8, "סדר קדשים" w=61]
row#2 links=[תוספתא, דפוס וילנא, סדר קדשים] width=169 paragraphs=["תוספתא" w=45, ", " w=8, "דפוס וילנא" w=57, ", " w=8, "סדר קדשים"[CUT] w=51]
row#3 links=[רבנו יצחק אלפסי [הרי"ף]] width=169 paragraphs=["רבנו יצחק אלפסי [הרי"ף]" w=137]
row#4 links=[תלמוד בבלי, ראשונים, רי״ף, סדר קדשים] width=169 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "ראשונים" w=45, ", " w=8, "רי״ף, סדר קדשים"[CUT] w=45]
row#5 links=[רבנו נסים [הר"ן] גירונדי] width=169 paragraphs=["רבנו נסים [הר"ן] גירונדי" w=128]
row#6 links=[תלמוד בבלי, ראשונים, רי״ף, מפרשים, ר״ן] width=169 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "ראשונים" w=45, ", " w=8, "רי״ף, מפרשים, ר״ן"[CUT] w=45]
row#7 links=[רש״י] width=169 paragraphs=["רש״י" w=25]
row#8 links=[תלמוד בבלי, ראשונים, רש״י, סדר קדשים] width=169 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "ראשונים" w=45, ", " w=8, "רש״י, סדר קדשים"[CUT] w=45]
row#9 links=[רבנו שלמה אבן אדרת [הרשב"א]] width=169 paragraphs=["רבנו שלמה אבן אדרת [הרשב"א]" w=169]
row#10 links=[תלמוד בבלי, ראשונים, רשב״א, סדר קדשים] width=169 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "ראשונים" w=45, ", " w=8, "רשב״א, סדר קדשים"[CUT] w=45]
row#11 links=[רבנו מנחם לבית מאיר [המאירי]] width=169 paragraphs=["רבנו מנחם לבית מאיר [המאירי]" w=168]
ready p1000 window=1000x760
noise: indexingTexts=0 progress=0 snack=0 dialogs=0
book cards: 72
row#0 links=[תלמוד בבלי, סדר קדשים] width=188 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "סדר קדשים" w=61]
row#1 links=[משנה, סדר קדשים] width=188 paragraphs=["משנה" w=30, ", " w=8, "סדר קדשים" w=61]
row#2 links=[תוספתא, דפוס וילנא, סדר קדשים] width=188 paragraphs=["תוספתא" w=45, ", " w=8, "דפוס וילנא" w=57, ", " w=8, "סדר קדשים" w=61]
row#3 links=[רבנו יצחק אלפסי [הרי"ף]] width=188 paragraphs=["רבנו יצחק אלפסי [הרי"ף]" w=137]
row#4 links=[תלמוד בבלי, ראשונים, רי״ף, סדר קדשים] width=188 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "ראשונים" w=45, ", " w=8, "רי״ף" w=23, ", " w=8, "סדר קדשים" w=61]
row#5 links=[רבנו נסים [הר"ן] גירונדי] width=188 paragraphs=["רבנו נסים [הר"ן] גירונדי" w=128]
row#6 links=[תלמוד בבלי, ראשונים, רי״ף, מפרשים, ר״ן] width=188 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "ראשונים" w=45, ", " w=8, "רי״ף" w=23, ", " w=8, "מפרשים" w=44, ", " w=8, "ר״ן" w=16]
row#7 links=[רש״י] width=188 paragraphs=["רש״י" w=25]
row#8 links=[תלמוד בבלי, ראשונים, רש״י, סדר קדשים] width=188 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "ראשונים" w=45, ", " w=8, "רש״י" w=25, ", " w=8, "סדר קדשים" w=61]
row#9 links=[רבנו שלמה אבן אדרת [הרשב"א]] width=188 paragraphs=["רבנו שלמה אבן אדרת [הרשב"א]" w=173]
row#10 links=[תלמוד בבלי, ראשונים, רשב״א, סדר קדשים] width=188 paragraphs=["תלמוד בבלי" w=63, ", " w=8, "ראשונים" w=45, ", " w=8, "רשב״א" w=36, ", " w=8, "סדר קדשים" w=61]
row#11 links=[רבנו מנחם לבית מאיר [המאירי]] width=188 paragraphs=["רבנו מנחם לבית מאיר [המאירי]" w=168]
ready p1920 window=1920x1080
finished
03:44:08 watching /tmp/shots_after
03:46:01 captured p1280 wid=8388611 size=1280x860
03:46:09 captured p1000 wid=8388611 size=1000x760
03:46:16 captured p1920 wid=8388611 size=1920x1080
03:46:16 finished
```
## PNGs
after_p1000.png 1000x760 148690B
after_p1280.png 1280x860 183331B
after_p1920.png 1920x1080 319764B
before_p1000.png 1000x760 154966B
before_p1280.png 1280x860 192266B
before_p1920.png 1920x1080 331133B

## shots_7392_test.dart
```dart
// Local-only helper for the #7392 screenshots (never committed).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/library/view/grid_items.dart';
import 'package:otzaria/library/view/library_browser.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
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

void _noiseCheck() {
  final idx = find.byWidgetPredicate(
    (w) => w is Text && (w.data ?? '').contains('אינדוקס'),
  );
  _note(
    'noise: indexingTexts=${idx.evaluate().length} '
    'progress=${find.byType(LinearProgressIndicator).evaluate().length + find.byType(CircularProgressIndicator).evaluate().length} '
    'snack=${find.byType(SnackBar).evaluate().length} dialogs=${find.byType(Dialog).evaluate().length}',
  );
}

void _logCards() {
  final items = find.byType(BookGridItem);
  _note('book cards: ${items.evaluate().length}');
  var n = 0;
  for (final row in find
      .descendant(of: items, matching: find.byType(LibraryRowLinks))
      .evaluate()) {
    final w = row.widget as LibraryRowLinks;
    final box = row.renderObject as RenderBox;
    final paras = <String>[];
    void visit(Element e) {
      final ro = e.renderObject;
      if (e.widget is RichText && ro is RenderParagraph) {
        paras.add(
          '"${ro.text.toPlainText()}"${ro.didExceedMaxLines ? '[CUT]' : ''}'
          ' w=${ro.size.width.toStringAsFixed(0)}',
        );
      }
      e.visitChildren(visit);
    }

    row.visitChildren(visit);
    _note(
      'row#$n links=${[for (final l in w.links) l.$1]} '
      'width=${box.size.width.toStringAsFixed(0)} paragraphs=$paras',
    );
    if (++n >= 12) break;
  }
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  _noiseCheck();
  _logCards();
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

Future<void> _resize(WidgetTester tester, double w, double h) async {
  await windowManager.setSize(Size(w, h));
  await windowManager.setPosition(Offset.zero);
  await _pumpFor(tester, const Duration(seconds: 3));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('library path cut (#7392)', timeout: Timeout.none, (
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
    _note('paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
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
    ctx.read<TabsBloc>().add(CloseAllTabs());
    await _resize(tester, 1280, 860);
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.library));
    await _pumpFor(tester, const Duration(seconds: 3));
    _note(
      'nav labels: ${[for (final t in ['ספרייה', 'איתור', 'חיפוש', 'הגדרות', 'Library']) '$t=${find.text(t).evaluate().length}']}',
    );
    final field = find.descendant(
      of: find.byType(LibraryBrowser),
      matching: find.byType(TextField),
    );
    _note('library text fields: ${field.evaluate().length}');
    await tester.tap(field.first);
    await tester.enterText(field.first, 'חולין');
    await _pumpFor(tester, const Duration(seconds: 6));
    await _waitUntil(
      tester,
      () => find.byType(BookGridItem).evaluate().isNotEmpty,
      timeout: const Duration(seconds: 60),
    );
    // Move the pointer away from any card so no hover state shows.
    await _shot(tester, 'p1280');
    await _resize(tester, 1000, 760);
    await _shot(tester, 'p1000');
    await _resize(tester, 1920, 1080);
    await _shot(tester, 'p1920');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
