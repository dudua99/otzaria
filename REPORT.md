DONE

# Real-app shots 7982 (personal notes screen: full-width rows + expand)

Env: fresh container, Ubuntu 24.04 native, Flutter 3.50.1, rustup toolchain from rust-toolchain.toml, WPE runtime SDK 2.48.7 (sha-verified script) + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5, WITH_SIMD=OFF), clang-14, he_IL.UTF-8, Xvfb 1920x1080 + openbox, RUST_BACKTRACE unset. Font: NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular". Window 1920x1080, DPR 1.0.
Library v41 (v41-20261126162443): DB parts + joined zst sha256 verified (9ab3a8f4…, ae0cd413…, f768b8f8…); search index archive verified (2f5dbbec…) and installed.
BEFORE = upstream/dev f25feaa3b06ee3c806b9aa9f925800f3a5deb652. AFTER = feat/notes-screen-full-width-7982 @ f854917a414a6f5e5bd0fc220a6aa944a48036b2 (995975a54 test + f854917a4 fix directly on the same dev). No app code changed by the harness.
Data: 8 personal notes created through PersonalNotesRepository.createNote in the harness (same data in both phases): בראשית 5 (one long), ברכות 1 (long), שמות 2. Sort = default 'לפי ספר ומיקום'. Screen opened with openToolTabById('builtin.notes').

## Result (card rects from the widget tree, AppCard, x,y width x height)
| | BEFORE | AFTER |
|---|---|---|
| ברכות (1 note) | 1066,576 513x170 (2 empty slots) | 16,576 1563x170 |
| שמות (2 notes) | 1066,802 + 541,802 513x170 (1 empty slot) | 804,802 + 16,802 776x170 |
| בראשית (5 notes) | 3+2 at 513 | 3+2 at 513 (unchanged: last row of a bigger book keeps the grid) |
| expand button 'פתח' | 0 | 8 (one per card) |

Expanded (AFTER shot 2): the long בראשית card grows 170→314 and shows the tail text (tail shown=1, collapsed=0); the other cards stay 170.
Not captured: 1280 width — a second windowManager.setSize under openbox hangs frame pumping (tried twice), dropped.

Images (qa-shots/7982-real @ 267883cb14c8fcd6294e23df71467249864da54c):
- before_1_wide_1920: https://raw.githubusercontent.com/dudua99/otzaria/267883cb14c8fcd6294e23df71467249864da54c/before_1_wide_1920.png
- after_1_wide_1920: https://raw.githubusercontent.com/dudua99/otzaria/267883cb14c8fcd6294e23df71467249864da54c/after_1_wide_1920.png
- after_2_expanded_1920: https://raw.githubusercontent.com/dudua99/otzaria/267883cb14c8fcd6294e23df71467249864da54c/after_2_expanded_1920.png
- compare_wide_before_above_after: https://raw.githubusercontent.com/dudua99/otzaria/267883cb14c8fcd6294e23df71467249864da54c/compare_wide_before_above_after.png

## BEFORE log
```
phase=before paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
existing note books=[בראשית:4, ברכות:1, שמות:2]
added long genesis note
notes screen=1
1_wide_1920: cards=(1066,168 513x170) (541,168 513x170) (16,168 513x170) (1066,350 513x170) (541,350 513x170) (1066,576 513x170) (1066,802 513x170) (541,802 513x170)
1_wide_1920: toggles פתח=0 סגור=1
1_wide_1920: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1_wide_1920 window=1920x1080
genesis long collapsed tail=0
long card found=0 preview has tail=0
toggle in long card=0
finished
```
## AFTER log
```
phase=after paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
existing note books=[בראשית:5, ברכות:1, שמות:2]
notes screen=1
1_wide_1920: cards=(1066,168 513x170) (541,168 513x170) (16,168 513x170) (1066,350 513x170) (541,350 513x170) (16,576 1563x170) (804,802 776x170) (16,802 776x170)
1_wide_1920: toggles פתח=8 סגור=1
1_wide_1920: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1_wide_1920 window=1920x1080
genesis long collapsed tail=0
long card found=0 preview has tail=0
toggle in long card=1
after expand: tail shown=1
2_expanded_1920: cards=(1058,168 509x170) (537,168 509x170) (16,168 509x170) (1058,350 509x170) (537,350 509x314) (16,720 1551x170) (798,946 770x170) (16,946 770x170)
2_expanded_1920: toggles פתח=7 סגור=2
2_expanded_1920: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 2_expanded_1920 window=1920x1080
finished
```
## watch.log
```
07:40:00 watching /tmp/w/shots_before
07:40:47 captured 1_wide_1920 wid=8388611 size=1920x1080
07:40:47 finished
07:42:51 watching /tmp/w/shots_after
07:43:38 captured 1_wide_1920 wid=8388611 size=1920x1080
07:43:43 captured 2_expanded_1920 wid=8388611 size=1920x1080
07:43:46 finished
```
## PNGs
```
after_1_wide_1920.png 1920x1080 119362B
after_2_expanded_1920.png 1920x1080 143542B
before_1_wide_1920.png 1920x1080 114840B
compare_wide_before_above_after.png 960x1080 242702B
```

## What did not go as planned
- The first BEFORE runs hung inside createNote/resize awaits (futures awaited without pumping frames); fixed by pumping while awaiting. One early run created 7 of the planned notes (תהלים not created); later runs only added the long בראשית note. Only the last BEFORE run and the last AFTER run are used, both with the same 8 notes.

## Harness (integration_test/shots_7982_test.dart, local only; flutter test integration_test/shots_7982_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=... --dart-define=PHASE=before|after)
```dart
// Local-only helper for the #7982 screenshots (never committed).
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/repository/personal_notes_repository.dart';
import 'package:otzaria/personal_notes/utils/personal_notes_book_key.dart';
import 'package:otzaria/personal_notes/view/personal_notes_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tools/open_tool_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/layout/app_card.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');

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

String _cards() {
  final out = <String>[];
  for (final e in find.byType(AppCard).evaluate()) {
    final ro = e.renderObject;
    if (ro is! RenderBox || !ro.attached || !ro.hasSize) continue;
    final r = ro.localToGlobal(Offset.zero) & ro.size;
    if (r.width < 100) continue;
    out.add(
      '(${r.left.round()},${r.top.round()} ${r.width.round()}x${r.height.round()})',
    );
  }
  return out.join(' ');
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  final texts = _texts();
  _note('$name: cards=${_cards()}');
  _note(
    '$name: toggles פתח=${find.byTooltip('פתח').evaluate().length} סגור=${find.byTooltip('סגור').evaluate().length}',
  );
  _note(
    '$name: indexing=${texts.where((t) => t.contains('אינדוקס')).toList()} '
    'nav labels ${['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'].where(texts.contains).toList()}',
  );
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

Future<T> _pumped<T>(WidgetTester tester, Future<T> f, String what) async {
  var done = false;
  late T value;
  Object? error;
  f.then(
    (v) {
      value = v;
      done = true;
    },
    onError: (Object e) {
      error = e;
      done = true;
    },
  );
  await _waitUntil(tester, () => done, timeout: const Duration(minutes: 4));
  if (error != null) {
    _note('ERROR in $what: $error');
    throw error!;
  }
  return value;
}

const _long =
    'כאן מתבאר שהברכה נאמרת דווקא בשעה שרואים את הדבר בפעם הראשונה, ולא בכל פעם ופעם. '
    'יש לעיין בדברי המפרשים שם, שחלקו אם הכוונה לראייה ממש או גם לשמיעה, ומה הדין במי שראה '
    'ולא בירך מיד. לכאורה נראה שאם עבר זמן מועט עדיין יכול לברך, אבל אחר זמן רב כבר אינו '
    'מברך, וכך משמע גם מהלשון שבסוגיה. צריך לבדוק עוד במקורות המקבילים ולהשוות לשיטות '
    'הראשונים, ולראות אם יש נפקא מינה למעשה בזמננו. סוף ההערה הארוכה.';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('personal notes screen full width (#7982)', timeout: Timeout.none, (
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
    _note(
      'phase=$_phase paths root=${await AppPaths.getDataRootPath()} lib=$libPath',
    );
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    await windowManager.setSize(const Size(1920, 1080));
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

    final repo = PersonalNotesRepository();
    final existing = await _pumped(tester, repo.listBooksWithNotes(), 'list');
    _note(
      'existing note books=${existing.map((b) => '${b.bookId}:${b.noteCount}').toList()}',
    );
    if (existing.isEmpty) {
      _note('loading library');
      final library = await _pumped(
        tester,
        DataRepository.instance.library,
        'library',
      );
      _note('library loaded');
      final books = library.getAllBooks().whereType<TextBook>().toList();
      TextBook book(String t) => books.firstWhere((b) => b.title == t);
      final plan = <String, List<(int, String)>>{
        'בראשית': [
          (3, 'לשים לב לסדר הבריאה: האור נברא לפני המאורות.'),
          (10, 'הקשר בין היום השני ליום השלישי — מדוע לא נאמר "כי טוב".'),
          (25, 'להשוות ללשון הפסוק בפרק ב.'),
          (40, 'שאלה לחברותא: מה נלמד מכאן לדין?'),
        ],
        'ברכות': [(20, _long)],
        'שמות': [
          (5, 'שמות השבטים נמנו שוב אף שכבר נמנו בבראשית.'),
          (30, 'עיין ברש"י כאן, וברמב"ן שחולק עליו.'),
        ],
        'תהלים': [(12, 'לחזור על המזמור הזה בשבת.')],
      };
      for (final MapEntry(key: title, value: notes) in plan.entries) {
        final b = book(title);
        for (final (line, text) in notes) {
          _note('create $title:$line');
          await _pumped(
            tester,
            repo.createNote(
              bookId: personalNotesBookKey(b),
              lineNumber: line,
              content: jsonEncode([
                {'insert': '$text\n'},
              ]),
              contentPlain: text,
              contentFormat: PersonalNoteContentFormat.quillDelta,
              categoryId: b.categoryId,
            ),
            'create',
          );
        }
      }
      _note(
        'created notes=${(await repo.listBooksWithNotes()).map((b) => '${b.bookId}:${b.noteCount}').toList()}',
      );
    }

    final genesisCount = existing
        .where((b) => b.bookId.contains('בראשית'))
        .map((b) => b.noteCount)
        .fold(0, (a, b) => a + b);
    if (genesisCount == 4) {
      final library = await _pumped(
        tester,
        DataRepository.instance.library,
        'library',
      );
      final b = library.getAllBooks().whereType<TextBook>().firstWhere(
        (b) => b.title == 'בראשית',
      );
      final text =
          'הערה ארוכה בבראשית: ${_long.replaceAll('סוף ההערה הארוכה', 'סוף ההערה בבראשית')}';
      await _pumped(
        tester,
        repo.createNote(
          bookId: personalNotesBookKey(b),
          lineNumber: 50,
          content: jsonEncode([
            {'insert': '$text\n'},
          ]),
          contentPlain: text,
          contentFormat: PersonalNoteContentFormat.quillDelta,
          categoryId: b.categoryId,
        ),
        'create genesis long',
      );
      _note('added long genesis note');
    }
    openToolTabById(appCtx, 'builtin.notes');
    await _waitUntil(
      tester,
      () => find.byType(PersonalNotesManagerScreen).evaluate().isNotEmpty,
    );
    await _pumpFor(tester, const Duration(seconds: 6));
    _note(
      'notes screen=${find.byType(PersonalNotesManagerScreen).evaluate().length}',
    );
    await _shot(tester, '1_wide_1920');

    final longCard = find.ancestor(
      of: find.textContaining('סוף ההערה הארוכה', findRichText: true),
      matching: find.byType(AppCard),
    );
    _note(
      'genesis long collapsed tail=${find.textContaining('סוף ההערה בבראשית', findRichText: true).evaluate().length}',
    );
    _note(
      'long card found=${longCard.evaluate().length} preview has tail=${find.textContaining('סוף ההערה הארוכה', findRichText: true).evaluate().length}',
    );
    final cardOfLong = find.ancestor(
      of: find.textContaining('הערה ארוכה בבראשית', findRichText: true),
      matching: find.byType(AppCard),
    );
    final toggle = find.descendant(
      of: cardOfLong.first,
      matching: find.byTooltip('פתח'),
    );
    _note('toggle in long card=${toggle.evaluate().length}');
    if (toggle.evaluate().isNotEmpty) {
      await tester.tap(toggle.first);
      await _pumpFor(tester, const Duration(seconds: 2));
      _note(
        'after expand: tail shown=${find.textContaining('סוף ההערה בבראשית', findRichText: true).evaluate().length}',
      );
      await _shot(tester, '2_expanded_1920');
      await tester.tap(
        find
            .descendant(of: cardOfLong.first, matching: find.byTooltip('סגור'))
            .first,
      );
      await _pumpFor(tester, const Duration(seconds: 2));
    }

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
