DONE

# Real-app screenshots for #7003 (fix/sefaria-report-free-text-hint-7003) — Linux

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
arch x86_64 nproc 4
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
rustc 1.100.1 (20ddd0171 2026-11-25)
Ubuntu clang version 14.0.6
WPE runtime SDK 2.48.7 in /opt/wpe-sdk + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5, WITH_SIMD=OFF)
NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he; RUST_BACKTRACE unset; Xvfb :99 1920x1080 + openbox
```

## Code
- BEFORE = upstream/dev ea86a4da06db67a4069b173c30a8f0d9d0a2db33
- AFTER = fix/sefaria-report-free-text-hint-7003 af309646c040f1ff51aa8655830c69076d2e8cdc (dev + 2 commits, no cherry-pick needed)
- Library v41-20261126162443 DB + index (sha256 verified). Window 1280x800, DPR 1.0, light theme.
- The dialog is opened with ErrorReportHelper.showErrorReportDialog(state, savedSelectedIndex, selectedText=a word of the line) — the same call the reader report shortcut makes (text_book_screen.dart).
- A first BEFORE attempt failed (test passed a context above the Navigator; the app also started full indexing because the index was not installed yet). Data root was wiped, the v41 index installed, and both phases re-run.

## [SHOTS] log — before
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
language code=system locale=he LANG=he_IL.UTF-8
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
tabs closed; dark=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off
text books 8270
sefaria book="משנה ברכות" source="BookSource(o)" sourceFolder="Sefaria" isSefaria=true official=true
sefaria line=3 selected word="יְהוֹשֻׁעַ" line="(ב) מֵאֵימָתַי קוֹרִין אֶת שְׁמַע בְּשַׁחֲרִית. מִשֶּׁיַּכִּיר בֵּין תְּכֵלֶת לְלָבָן. רַבִּי אֱלִיעֶזֶר אוֹמֵר, בֵּין ת"
sefaria editor=1 freeTextSegment=0 mentionsFreeText=1
sefaria dialog text: דיווח על טעות בספר
sefaria dialog text: משנה ברכות
sefaria dialog text: הדיווח יישלח לספריא. דווחו רק על טעות בטקסט עצמו (כתיב, הקלדה, מילה חסרה או מיותרת) — לא על פתיחת ראשי תיבות, מראי מקומות חסרים או עיצוב.
sefaria dialog text: טקסט המקור (לא ניתן לעריכה):
sefaria dialog text: (ב) מֵאֵימָתַי קוֹרִין אֶת שְׁמַע בְּשַׁחֲרִית. מִשֶּׁיַּכִּיר בֵּין תְּכֵלֶת לְלָבָן. רַבִּי אֱלִיעֶזֶר אוֹמֵר, בֵּין תְּכֵלֶת לְכַרְתִּי. וְגוֹמְרָהּ עַד הָנֵץ הַחַמָּה. רַבִּי יְהוֹשֻׁעַ אוֹמֵר, עַד שָׁלֹשׁ שָׁעוֹת, שֶׁכֵּן דֶּרֶךְ בְּנֵי מְלָכִים לַעֲמֹד בְּשָׁלֹשׁ שָׁעוֹת. הַקּוֹרֵא מִכָּאן וְאֵילָךְ לֹא הִפְסִיד, כְּאָדָם הַקּוֹרֵא בַתּוֹרָה:
sefaria dialog text: טקסט מוצע
sefaria dialog text: מחיקת הקטע
sefaria dialog text: הנוסח המתוקן
sefaria dialog text: ההצעה זהה למקור. יש לשנות את הטקסט או לבחור "מחיקת הקטע". אם אין הצעה — יש לבחור "דיווח חופשי".
sefaria dialog text: הסבר לתיקון (רשות)
sefaria dialog text: מה לא תקין כאן? בלא פירוט לא נוכל לטפל
sefaria dialog text: דואר אלקטרוני לחזרה אליך
sefaria dialog text: name@example.com
sefaria dialog text: כדי לשלוח או לשמור בתור, נדרשת הצעת תיקון תקינה ששונה מהמקור.
sefaria dialog text: השלך טיוטה
sefaria dialog text: שמור טיוטה וצא זמנית
sefaria dialog text: שמור לשליחה מאוחרת
sefaria dialog text: שלח ישירות לספריא
sefaria indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1
pre-shot sefaria indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready sefaria window=1280x800 view=1280x800 dpr=1.0
otzaria book="מנורת המאור (אבוהב)" source="BookSource(o)" sourceFolder="ToratEmetToOtzaria" isSefaria=false official=true
otzaria line=4 selected word="החכם" line="עם פירוש נפש יהודה חברו החכם מוהר"ר משה פרנקפורט דיין ק"ק אמשטרדם"
otzaria editor=1 freeTextSegment=1 mentionsFreeText=2
otzaria dialog text: דיווח על טעות בספר
otzaria dialog text: מנורת המאור (אבוהב)
otzaria dialog text: הצעת תיקון
otzaria dialog text: דיווח חופשי
otzaria dialog text: טקסט המקור (לא ניתן לעריכה):
otzaria dialog text: עם פירוש נפש יהודה חברו החכם מוהר"ר משה פרנקפורט דיין ק"ק אמשטרדם
otzaria dialog text: טקסט מוצע
otzaria dialog text: מחיקת הקטע
otzaria dialog text: הנוסח המתוקן
otzaria dialog text: ההצעה זהה למקור. יש לשנות את הטקסט או לבחור "מחיקת הקטע". אם אין הצעה — יש לבחור "דיווח חופשי".
otzaria dialog text: הסבר לתיקון (רשות)
otzaria dialog text: מה לא תקין כאן? בלא פירוט לא נוכל לטפל
otzaria dialog text: דואר אלקטרוני לחזרה אליך
otzaria dialog text: name@example.com
otzaria dialog text: כדי לשלוח או לשמור בתור, נדרשת הצעת תיקון תקינה ששונה מהמקור.
otzaria dialog text: השלך טיוטה
otzaria dialog text: שמור טיוטה וצא זמנית
otzaria dialog text: שמור לשליחה מאוחרת
otzaria dialog text: שלח ישירות לאוצריא
otzaria indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1
pre-shot otzaria indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready otzaria window=1280x800 view=1280x800 dpr=1.0
finished
```
## watch.log before
```
18:46:22 watching /tmp/w/shots_before
18:47:13 captured sefaria wid=8388611 size=1280x800
18:47:29 captured otzaria wid=8388611 size=1280x800
18:47:29 captured otzaria wid=8388611 size=1280x800
18:47:31 finished
18:47:31 finished
```
## [SHOTS] log — after
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
language code=system locale=he LANG=he_IL.UTF-8
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
tabs closed; dark=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off
text books 8270
sefaria book="משנה ברכות" source="BookSource(o)" sourceFolder="Sefaria" isSefaria=true official=true
sefaria line=3 selected word="יְהוֹשֻׁעַ" line="(ב) מֵאֵימָתַי קוֹרִין אֶת שְׁמַע בְּשַׁחֲרִית. מִשֶּׁיַּכִּיר בֵּין תְּכֵלֶת לְלָבָן. רַבִּי אֱלִיעֶזֶר אוֹמֵר, בֵּין ת"
sefaria editor=1 freeTextSegment=0 mentionsFreeText=0
sefaria dialog text: דיווח על טעות בספר
sefaria dialog text: משנה ברכות
sefaria dialog text: הדיווח יישלח לספריא. דווחו רק על טעות בטקסט עצמו (כתיב, הקלדה, מילה חסרה או מיותרת) — לא על פתיחת ראשי תיבות, מראי מקומות חסרים או עיצוב.
sefaria dialog text: טקסט המקור (לא ניתן לעריכה):
sefaria dialog text: (ב) מֵאֵימָתַי קוֹרִין אֶת שְׁמַע בְּשַׁחֲרִית. מִשֶּׁיַּכִּיר בֵּין תְּכֵלֶת לְלָבָן. רַבִּי אֱלִיעֶזֶר אוֹמֵר, בֵּין תְּכֵלֶת לְכַרְתִּי. וְגוֹמְרָהּ עַד הָנֵץ הַחַמָּה. רַבִּי יְהוֹשֻׁעַ אוֹמֵר, עַד שָׁלֹשׁ שָׁעוֹת, שֶׁכֵּן דֶּרֶךְ בְּנֵי מְלָכִים לַעֲמֹד בְּשָׁלֹשׁ שָׁעוֹת. הַקּוֹרֵא מִכָּאן וְאֵילָךְ לֹא הִפְסִיד, כְּאָדָם הַקּוֹרֵא בַתּוֹרָה:
sefaria dialog text: טקסט מוצע
sefaria dialog text: מחיקת הקטע
sefaria dialog text: הנוסח המתוקן
sefaria dialog text: ההצעה זהה למקור. יש לשנות את הטקסט או לבחור "מחיקת הקטע".
sefaria dialog text: הסבר לתיקון (רשות)
sefaria dialog text: מה לא תקין כאן? בלא פירוט לא נוכל לטפל
sefaria dialog text: דואר אלקטרוני לחזרה אליך
sefaria dialog text: name@example.com
sefaria dialog text: כדי לשלוח או לשמור בתור, נדרשת הצעת תיקון תקינה ששונה מהמקור.
sefaria dialog text: השלך טיוטה
sefaria dialog text: שמור טיוטה וצא זמנית
sefaria dialog text: שמור לשליחה מאוחרת
sefaria dialog text: שלח ישירות לספריא
sefaria indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1
pre-shot sefaria indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready sefaria window=1280x800 view=1280x800 dpr=1.0
otzaria book="מנורת המאור (אבוהב)" source="BookSource(o)" sourceFolder="ToratEmetToOtzaria" isSefaria=false official=true
otzaria line=4 selected word="החכם" line="עם פירוש נפש יהודה חברו החכם מוהר"ר משה פרנקפורט דיין ק"ק אמשטרדם"
otzaria editor=1 freeTextSegment=1 mentionsFreeText=2
otzaria dialog text: דיווח על טעות בספר
otzaria dialog text: מנורת המאור (אבוהב)
otzaria dialog text: הצעת תיקון
otzaria dialog text: דיווח חופשי
otzaria dialog text: טקסט המקור (לא ניתן לעריכה):
otzaria dialog text: עם פירוש נפש יהודה חברו החכם מוהר"ר משה פרנקפורט דיין ק"ק אמשטרדם
otzaria dialog text: טקסט מוצע
otzaria dialog text: מחיקת הקטע
otzaria dialog text: הנוסח המתוקן
otzaria dialog text: ההצעה זהה למקור. יש לשנות את הטקסט או לבחור "מחיקת הקטע". אם אין הצעה — יש לבחור "דיווח חופשי".
otzaria dialog text: הסבר לתיקון (רשות)
otzaria dialog text: מה לא תקין כאן? בלא פירוט לא נוכל לטפל
otzaria dialog text: דואר אלקטרוני לחזרה אליך
otzaria dialog text: name@example.com
otzaria dialog text: כדי לשלוח או לשמור בתור, נדרשת הצעת תיקון תקינה ששונה מהמקור.
otzaria dialog text: השלך טיוטה
otzaria dialog text: שמור טיוטה וצא זמנית
otzaria dialog text: שמור לשליחה מאוחרת
otzaria dialog text: שלח ישירות לאוצריא
otzaria indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1
pre-shot otzaria indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=1 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready otzaria window=1280x800 view=1280x800 dpr=1.0
finished
```
## watch.log after
```
18:47:39 watching /tmp/w/shots_after
18:49:19 captured sefaria wid=8388611 size=1280x800
18:49:35 captured otzaria wid=8388611 size=1280x800
18:49:37 finished
```

## PNGs (qa-shots/7003-real a8213d378680f927477bd3cde47c4574b721ddf2)
```
after_otzaria.png 1280x800
after_sefaria.png 1280x800
before_otzaria.png 1280x800
before_sefaria.png 1280x800
sbs_otzaria.png 2560x800
sbs_sefaria.png 2560x800
```
sbs_* = before (left) +append after (right).

## Test file (local only, never committed)
```dart
// Local-only helper for the #7003 screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_7003_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';

import 'package:flutter/material.dart';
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
import 'package:otzaria/services/book_details_service.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/error_report_dialog.dart';
import 'package:otzaria/text_book/view/text_correction_editor.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/navigation/nav_rail_column.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _sefariaTitle = String.fromEnvironment('SEFARIA_BOOK');
const _otzariaTitle = String.fromEnvironment('OTZARIA_BOOK');
const _line = int.fromEnvironment('LINE', defaultValue: 3);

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

final _letters = RegExp(r'[֐-׿A-Za-z0-9]');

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

String _noise() {
  final idx = find.textContaining('אינדוקס').evaluate().length;
  final prog =
      find.byType(LinearProgressIndicator).evaluate().length +
      find.byType(CircularProgressIndicator).evaluate().length;
  final snacks = find.byType(SnackBar).evaluate().length;
  return 'indexingTexts=$idx progressIndicators=$prog snackbars=$snacks '
      'dialogs=${find.byType(Dialog).evaluate().length}';
}

/// All texts inside the report dialog, in order.
List<String> _dialogTexts() {
  final d = find.byType(TabbedReportDialog);
  if (d.evaluate().isEmpty) return const ['<no TabbedReportDialog>'];
  final out = <String>[];
  for (final e in find
      .descendant(of: d.first, matching: find.byWidgetPredicate((w) => w is Text || w is RichText))
      .evaluate()) {
    final w = e.widget;
    final s = w is Text
        ? (w.data ?? w.textSpan?.toPlainText() ?? '')
        : (w as RichText).text.toPlainText();
    final t = s.trim();
    if (_letters.hasMatch(t) && (out.isEmpty || out.last != t)) out.add(t);
  }
  return out;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('sefaria report hint (#7003) $_phase', timeout: Timeout.none, (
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
    final expected =
        '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note(
      'phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath',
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
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    await _pumpFor(tester, const Duration(seconds: 1));
    _note(
      'language code=${settings.state.settingsLanguageCode} '
      'locale=${Platform.localeName} LANG=${Platform.environment['LANG']}',
    );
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
    _note(
      'tabs closed; dark=${settings.state.isDarkMode} '
      'autoUpdateIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)} '
      'indexUpdateMode=${IndexUpdateMode.readStored()}',
    );
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 1));

    final all = library.getAllBooks().whereType<TextBook>().toList();
    _note('text books ${all.length}');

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

    Future<void> run(String name, String title) async {
      final book = all.firstWhere((b) => b.title == title);
      final details = await BookDetailsService().getBookDetails(book);
      final source = details['תיקיית המקור'];
      _note(
        '$name book="${book.title}" source="${book.source}" sourceFolder="$source" '
        'isSefaria=${ErrorReportHelper.isSefariaSourceFolder(source)} official=${book.isOfficialLibraryBook}',
      );
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      final tab = TextBookTab(
        book: book,
        index: _line,
        commentators: const [],
        splitedView: false,
        showPageShapeView: false,
      );
      tabs.add(AddTab(tab));
      await _waitUntil(
        tester,
        () => tab.bloc.state is TextBookLoaded,
        timeout: const Duration(seconds: 90),
      );
      await _pumpFor(tester, const Duration(seconds: 4));
      final state = tab.bloc.state as TextBookLoaded;
      var line = _line;
      while (line < state.content.length - 1 &&
          ErrorReportHelper.sanitizeReportText(state.content[line]).length < 60) {
        line++;
      }
      final plain = ErrorReportHelper.sanitizeReportText(state.content[line]);
      final words = plain
          .split(RegExp(r'\s+'))
          .where(
            (w) => RegExp(
              r'^[א-ת]{3,}$',
            ).hasMatch(w.replaceAll(RegExp(r'[\u0591-\u05C7]'), '')),
          )
          .toList();
      final word = words.isEmpty ? '' : words[words.length ~/ 2];
      _note('$name line=$line selected word="$word" line="${plain.length > 120 ? plain.substring(0, 120) : plain}"');
      // Same call as the report shortcut / selection menu of the reader
      // (text_book_screen.dart: ErrorReportHelper.showErrorReportDialog).
      final tabCtx = tester.element(find.byType(NavRailColumn).first);
      ErrorReportHelper.showErrorReportDialog(
        context: tabCtx,
        selectedText: word,
        state: state,
        fontSize: state.fontSize,
        bookTitle: book.title,
        savedSelectedIndex: line,
      );
      await _waitUntil(
        tester,
        () => find.byType(TabbedReportDialog).evaluate().isNotEmpty,
        timeout: const Duration(seconds: 30),
      );
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('$name editor=${find.byType(TextCorrectionEditor).evaluate().length} '
          'freeTextSegment=${find.descendant(of: find.byType(TabbedReportDialog), matching: find.text('דיווח חופשי')).evaluate().length} '
          'mentionsFreeText=${find.descendant(of: find.byType(TabbedReportDialog), matching: find.textContaining('דיווח חופשי')).evaluate().length}');
      for (final t in _dialogTexts()) {
        _note('$name dialog text: $t');
      }
      _note('$name ${_noise()}');
      await shot(name);
      final nav = Navigator.of(tester.element(find.byType(TabbedReportDialog)));
      nav.pop();
      await _pumpFor(tester, const Duration(seconds: 2));
      if (find.byType(TabbedReportDialog).evaluate().isNotEmpty) {
        _note('$name dialog still open after pop');
      }
    }

    await run('sefaria', _sefariaTitle);
    await run('otzaria', _otzariaTitle);

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
