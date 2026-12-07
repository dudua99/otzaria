DONE

# Real-app screenshots for issue #6822 (notes date filter, Hebrew dates) — Linux

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
arch=x86_64 nproc=4 uid=0
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
rustc 1.97.0 (2d8144b78 2026-07-07)
Ubuntu clang version 14.0.6
native build (no chroot), Ubuntu 24.04 + bookworm sonames for the WPE SDK (SHOTS.md section 1); WPE runtime SDK 2.48.7 sha256 verified (release-URL fallback, api.github.com 403)
Xvfb :99 1920x1080x24 + openbox; NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"; LANG/LC_ALL=he_IL.UTF-8 LANGUAGE=he; RUST_BACKTRACE unset
```

## Code
- BEFORE = upstream/dev 58d40113891cc67f5dd49a9dfd5aee671a6068dd
- AFTER = feat/notes-hebrew-date-filter-6822 13135db2dc9bbad4e9fb7e3359ec94ded455eea6 (= BEFORE + 16567f135 test + 13135db2d fix, no cherry-pick needed)
- Library SeforimLibrary v41-20261126162443 seforim.db (parts 9ab3a8f4…/ae0cd413…, whole f768b8f8… verified). No search index (BEFORE run shows the 'אינדוקס ספרים' corner toast; AFTER run did not).
- Window 1280x800 at (0,0), DPR 1.0, light theme. Three general notes inserted through PersonalNotesDatabase.insertNote with updatedAt today-60, today-20, today (removed at the end). Notes tool opened with openToolTabById(ctx, 'builtin.notes'); filter button tapped by tooltip 'סנן לפי תאריך'; start = today-30 picked in the open picker (BEFORE: Material grid via previousMonthTooltip + day; AFTER: Hebrew grid via 'חודש קודם' + Hebrew day); end = default (today).

## [SHOTS] log — BEFORE
```
paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 1
dark=false brightness=Brightness.light locale=he_IL dpr=1.0
nav hebrew labels found: {ספרייה, איתור, עיון, חיפוש, כלים, הגדרות}
nav english labels found: {}
notes inserted: [2026-10-08=כ״ז תשרי תשפ״ז, 2026-11-17=ז׳ כסלו תשפ״ז, 2026-12-07=כ״ז כסלו תשפ״ז]
notes screen open; visible notes: [הערה מלפני חודשיים, הערה מלפני שלושה שבועות, הערה מהיום]
start picker: CalendarDatePickerPanel=0 DatePickerDialog=1 title "בחר תאריך התחלה"=1
hebrew month title "כסלו ה׳תשפ״ז" shown=0
noise: indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=0 snackbars=0
ready picker window=1280x800
end picker title "בחר תאריך סיום"=1
banner: [מציג הערות מ-7/11/2026 עד 7/12/2026]
visible notes after filter: [הערה מלפני שלושה שבועות, הערה מהיום]
active filter tooltip=1
nav hebrew labels found: {ספרייה, איתור, עיון, חיפוש, כלים, הגדרות}
nav english labels found: {}
noise: indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=0 snackbars=0
ready banner window=1280x800
finished
13:47:56 watching /tmp/claude-0/-home-user-otzaria/ca5df333-b7ff-5bec-aa93-50383382e028/scratchpad/shots_before
13:51:31 captured picker wid=8388611 size=1280x800
13:51:43 captured banner wid=8388611 size=1280x800
13:51:43 finished
```

## [SHOTS] log — AFTER
```
paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
dark=false brightness=Brightness.light locale=he_IL dpr=1.0
nav hebrew labels found: {ספרייה, איתור, עיון, חיפוש, כלים, הגדרות}
nav english labels found: {}
notes inserted: [2026-10-08=כ״ז תשרי תשפ״ז, 2026-11-17=ז׳ כסלו תשפ״ז, 2026-12-07=כ״ז כסלו תשפ״ז]
notes screen open; visible notes: [הערה מלפני חודשיים, הערה מלפני שלושה שבועות, הערה מהיום]
start picker: CalendarDatePickerPanel=1 DatePickerDialog=0 title "בחר תאריך התחלה"=1
hebrew month title "כסלו ה׳תשפ״ז" shown=1
noise: indexingTexts=[] progressIndicators=0 snackbars=0
ready picker window=1280x800
end picker title "בחר תאריך סיום"=1
banner: [מציג הערות מ-כ״ז חשוון תשפ״ז עד כ״ז כסלו תשפ״ז]
visible notes after filter: [הערה מלפני שלושה שבועות, הערה מהיום]
active filter tooltip=1
nav hebrew labels found: {ספרייה, איתור, עיון, חיפוש, כלים, הגדרות}
nav english labels found: {}
noise: indexingTexts=[] progressIndicators=0 snackbars=0
ready banner window=1280x800
finished
13:51:51 watching /tmp/claude-0/-home-user-otzaria/ca5df333-b7ff-5bec-aa93-50383382e028/scratchpad/shots_after
13:53:47 captured picker wid=8388611 size=1280x800
13:53:59 captured banner wid=8388611 size=1280x800
13:53:59 finished
```

## PNGs (qa-shots/6822-real @ c634aff110187af600a506fedfa24a979910d942)
```
6822-after_banner.png 1280x800 48540BB
6822-after_picker.png 1280x800 55450BB
6822-before_banner.png 1280x800 59766BB
6822-before_picker.png 1280x800 75588BB
```

## Test file (local only, never committed)
```dart
// Local-only helper for the #6822 screenshots (never committed).
// Opens the personal-notes manager, the date-filter picker and the filter banner.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/storage/personal_notes_database.dart';
import 'package:otzaria/personal_notes/view/personal_notes_screen.dart';
import 'package:otzaria/tools/calendar/widgets/calendar_date_picker_panel.dart';
import 'package:otzaria/tools/open_tool_tab.dart';
import 'package:kosher_dart/kosher_dart.dart';
import 'package:otzaria/tools/calendar/helpers/calendar_date_helpers.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/view/main_window_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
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

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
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

List<String> _texts() => [
  for (final e in find.byType(Text).evaluate())
    ((e.widget as Text).data ?? (e.widget as Text).textSpan?.toPlainText() ?? ''),
];

void _logNoise() {
  final all = _texts();
  final idx = all.where((t) => t.contains('אינדוקס')).toList();
  final prog = find.byType(ProgressIndicator).evaluate().length;
  final snack = find.byType(SnackBar).evaluate().length;
  _note('noise: indexingTexts=$idx progressIndicators=$prog snackbars=$snack');
}

void _logNav() {
  const he = ['ספרייה', 'ספריה', 'חיפוש', 'עיון', 'לימוד', 'כלים', 'הגדרות', 'איתור'];
  const en = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];
  final scope = find.byType(MainWindowScreen);
  final all = <String>[
    for (final e in find
        .descendant(of: scope, matching: find.byType(Text))
        .evaluate())
      ((e.widget as Text).data ?? ''),
  ];
  _note('nav hebrew labels found: ${all.where(he.contains).toSet()}');
  _note('nav english labels found: ${all.where(en.contains).toSet()}');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('notes date filter (#6822)', timeout: Timeout.none, (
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
    final home = Platform.environment['HOME'];
    _note(
      'paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath',
    );
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    await _waitUntil(
      tester,
      () => find.byType(MainWindowScreen).evaluate().isNotEmpty,
    );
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
    final ctxApp = tester.element(find.byType(MainWindowScreen));
    final settings = ctxApp.read<SettingsBloc>();
    settings.add(const UpdateFollowSystemTheme(false));
    settings.add(const UpdateDarkMode(false));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 3));
    _note(
      'dark=${settings.state.isDarkMode} brightness=${Theme.of(ctxApp).brightness} '
      'locale=${Localizations.maybeLocaleOf(ctxApp)} dpr=${View.of(ctxApp).devicePixelRatio}',
    );
    _logNav();

    // שלוש הערות כלליות בתאריכי עדכון שונים (אותן בשני השלבים).
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    DateTime ago(int d) => DateTime(today.year, today.month, today.day - d, 12);
    final db = PersonalNotesDatabase.instance;
    for (final (id, text, date) in [
      ('shots6822-a', 'הערה מלפני חודשיים', ago(60)),
      ('shots6822-b', 'הערה מלפני שלושה שבועות', ago(20)),
      ('shots6822-c', 'הערה מהיום', ago(0)),
    ]) {
      await db.deleteNote(id);
      await db.insertNote(
        PersonalNote(
          id: id,
          bookId: PersonalNote.generalBookId,
          lineNumber: null,
          displayTitle: text,
          lastKnownLineNumber: null,
          status: PersonalNoteStatus.located,
          content: text,
          contentPlain: text,
          contentFormat: PersonalNoteContentFormat.plain,
          createdAt: date,
          updatedAt: date,
        ),
      );
    }
    _note('notes inserted: ${[for (final d in [ago(60), ago(20), ago(0)]) '${d.toIso8601String().substring(0, 10)}=${getHebrewDateFormattedAsString(d)}']}');

    openToolTabById(ctxApp, 'builtin.notes');
    await _waitUntil(
      tester,
      () => find.byType(PersonalNotesManagerScreen).evaluate().isNotEmpty,
      timeout: const Duration(seconds: 60),
    );
    await _pumpFor(tester, const Duration(seconds: 5));
    List<String> visibleNotes() => [
      for (final t in ['הערה מלפני חודשיים', 'הערה מלפני שלושה שבועות', 'הערה מהיום'])
        if (find.text(t).evaluate().isNotEmpty) t,
    ];
    _note('notes screen open; visible notes: ${visibleNotes()}');

    await tester.tap(find.byTooltip('סנן לפי תאריך').first);
    await _pumpFor(tester, const Duration(seconds: 2));
    final hebrewPanel = find.byType(CalendarDatePickerPanel).evaluate().length;
    final materialPicker = find.byType(DatePickerDialog).evaluate().length;
    _note('start picker: CalendarDatePickerPanel=$hebrewPanel DatePickerDialog=$materialPicker '
        'title "בחר תאריך התחלה"=${find.text('בחר תאריך התחלה').evaluate().length}');
    final jd = JewishDate.fromDateTime(today);
    final hebTitle = '${getHebrewMonthNameFor(jd)} ${formatHebrewYear(jd.getJewishYear())}';
    _note('hebrew month title "$hebTitle" shown=${find.text(hebTitle).evaluate().length}');
    _logNoise();
    await _shot(tester, 'picker');

    // תאריך התחלה: לפני 30 יום.
    final start = ago(30);
    if (hebrewPanel > 0) {
      final target = JewishDate.fromDateTime(start);
      final title = '${getHebrewMonthNameFor(target)} ${formatHebrewYear(target.getJewishYear())}';
      for (var i = 0; i < 3 && find.text(title).evaluate().isEmpty; i++) {
        await tester.tap(find.byTooltip('חודש קודם'));
        await _pumpFor(tester, const Duration(milliseconds: 600));
      }
      await tester.tap(find.widgetWithText(InkWell, formatHebrewDay(target.getJewishDayOfMonth())));
    } else {
      final loc = MaterialLocalizations.of(tester.element(find.byType(DatePickerDialog)));
      final back = (today.year * 12 + today.month) - (start.year * 12 + start.month);
      for (var i = 0; i < back; i++) {
        await tester.tap(find.byTooltip(loc.previousMonthTooltip));
        await _pumpFor(tester, const Duration(milliseconds: 800));
      }
      await tester.tap(find.descendant(of: find.byType(DatePickerDialog), matching: find.text(loc.formatDecimal(start.day))).last);
    }
    await _pumpFor(tester, const Duration(seconds: 1));
    await tester.tap(find.text('הבא').last);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('end picker title "בחר תאריך סיום"=${find.text('בחר תאריך סיום').evaluate().length}');
    await tester.tap(find.text('סנן').last);
    await _pumpFor(tester, const Duration(seconds: 4));
    final banner = [
      for (final t in _texts())
        if (t.startsWith('מציג הערות מ-')) t,
    ];
    _note('banner: $banner');
    _note('visible notes after filter: ${visibleNotes()}');
    _note('active filter tooltip=${find.byTooltip('סינון תאריך פעיל - לחץ לשינוי').evaluate().length}');
    _logNav();
    _logNoise();
    await _shot(tester, 'banner');
    for (final id in ['shots6822-a', 'shots6822-b', 'shots6822-c']) {
      await db.deleteNote(id);
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
