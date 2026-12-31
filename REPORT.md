DONE

eng6351s (#6351) real-app captures. Ubuntu 24.04.5 native build (no chroot), x86_64, 4 cpu, 15 GB; Flutter 3.50.1; rustup stable; clang-14; WPE 2.48.7 (sha256 verified) + lunar libicu72/libavif15/libdav1d6 (old-releases universe pool for avif/dav1d) + libjpeg-turbo 2.1.5 in /opt/wpe-sdk/lib. Debug build, Xvfb :99 1920x1080 + openbox, window 1280x860, DPR 1, LANG=he_IL.UTF-8.
BEFORE: upstream/dev aa70ad07f. AFTER: fix/multiword-alternative-6351 @ fe4b7b46b (6 commits directly on aa70ad07f).
Library: SeforimLibrary v44-20261218123905 DB (part sha256 896855774120baf636bb44a144102b4cebd7a0558fe02667736bcd5fe304e279 / dfbd9a0eb8bec6d43cdfc28c085e6fdfb7160e0632c5c0ac5d6b73e7e25e9ba3).
Index: the v44 prebuilt index (otzaria-library-index.tar.zst, 2 parts, part sha256 2c32300992973ba7… / 3bc43fa13bfe2ce2…, whole a59ace02468b3ed7…) is the OLD engine's format: dev moved it aside and built index/library itself. index_6351_test.dart (below) ran StartIndexing to IndexingComplete (8372 books, ~10 min on 4 cores once alone). Lesson: an app process of a finished flutter test run can keep running (indexing) — pkill the bundle binary after every run.
Captures: qa-shots/eng6351-real @ e779f4b52c91e6f32e887f3425e4520ada6fb6e3: before_single, after_single, before_multi_any_order, after_multi_any_order, after_results (1280x860), compare_single, compare_multi_any_order (2560x860, left=before right=after).

## [SHOTS] log BEFORE
```
phase=before paths lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
open search: panel=SidePanel.search dialogs=1 textFields=3 mainWindows=1
pre-shot single nav={ספרייה: 1, איתור: 1, עיון: 2, חיפוש: 1, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0 snackbars=0 panel=SidePanel.search
  query field="י"א"
  alternative field text="אחד עשר" errorText="מילה חילופית יכולה להיות מילה אחת בלבד"
  alternative chips=[]
  word order ordered=false
  message "מילה חילופית יכולה להיות מילה אחת בלבד" x1
  message "חלופה של כמה מילים נמצאת רק כשכל המילים נדרשות, לפי הסדר שהוקלד ובמרווח מוגדר" x0
  row "או אחת מהמילים האלה במקום "י"א"" marked=[]
  rows with the word: 1
ready single window=1280x860
open search: panel=SidePanel.search dialogs=1 textFields=3 mainWindows=1
pre-shot multi_any_order nav={ספרייה: 1, איתור: 1, עיון: 2, חיפוש: 1, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0 snackbars=0 panel=SidePanel.search
  query field="פרק י"א"
  alternative field text="אחד עשר" errorText="מילה חילופית יכולה להיות מילה אחת בלבד"
  alternative chips=[]
  word order ordered=false
  message "מילה חילופית יכולה להיות מילה אחת בלבד" x1
  message "חלופה של כמה מילים נמצאת רק כשכל המילים נדרשות, לפי הסדר שהוקלד ובמרווח מוגדר" x0
  row "או אחת מהמילים האלה במקום "י"א"" marked=[]
  rows with the word: 1
ready multi_any_order window=1280x860
finished
```
## [SHOTS] log AFTER
```
phase=after paths lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
open search: panel=SidePanel.search dialogs=1 textFields=3 mainWindows=1
pre-shot single nav={ספרייה: 1, איתור: 1, עיון: 2, חיפוש: 1, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0 snackbars=0 panel=SidePanel.search
  query field="י"א"
  alternative field text="" errorText="null"
  alternative chips=[אחד עשר]
  word order ordered=false
  message "מילה חילופית יכולה להיות מילה אחת בלבד" x0
  message "חלופה של כמה מילים נמצאת רק כשכל המילים נדרשות, לפי הסדר שהוקלד ובמרווח מוגדר" x0
  row "או אחת מהמילים האלה במקום "י"א"" marked=[] at=869,225
  rows with the word: 1
ready single window=1280x860
open search: panel=SidePanel.search dialogs=1 textFields=3 mainWindows=1
pre-shot multi_any_order nav={ספרייה: 1, איתור: 1, עיון: 2, חיפוש: 1, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0 snackbars=0 panel=SidePanel.search
  query field="פרק י"א"
  alternative field text="אחד עשר" errorText="חלופה של כמה מילים נמצאת רק כשכל המילים נדרשות, לפי הסדר שהוקלד ובמרווח מוגדר"
  alternative chips=[]
  word order ordered=false
  message "מילה חילופית יכולה להיות מילה אחת בלבד" x0
  message "חלופה של כמה מילים נמצאת רק כשכל המילים נדרשות, לפי הסדר שהוקלד ובמרווח מוגדר" x1
  row "או אחת מהמילים האלה במקום "י"א"" marked=[] at=869,239
  rows with the word: 1
ready multi_any_order window=1280x860
open search: panel=SidePanel.search dialogs=1 textFields=3 mainWindows=1
current tab SearchingTab query=י"א alternatives={0: [אחד עשר]}
search state loading=false total=114517 results=100
  result בראשית | בראשית, פרק לב | (כג) וַיָּ֣קׇם&thinsp;׀ בַּלַּ֣יְלָה ה֗וּא וַיִּקַּ֞ח אֶת־שְׁתֵּ֤י נָשָׁיו֙ וְאֶת־שְׁתֵּ֣י | raw=(כג) וַיָּ֣קׇם&thinsp;׀ בַּלַּ֣יְלָה ה֗וּא וַיִּקַּ֞ח אֶת־שְׁתֵּ֤י נָשָׁיו֙ וְאֶת־שְׁתֵּ֣י שִׁפְחֹתָ֔יו וְאֶת־<mark>אַחַ֥ד</mark> <mark>עָשָׂ֖ר</mark> יְלָדָ֑יו
  result דברים | דברים, פרק א | (ב) אַחַ֨ד עָשָׂ֥ר יוֹם֙ מֵֽחֹרֵ֔ב דֶּ֖רֶךְ הַר־שֵׂעִ֑יר עַ֖ד קָדֵ֥שׁ בַּרְנֵֽעַ׃ | raw=(ב) <mark>אַחַ֨ד</mark> <mark>עָשָׂ֥ר</mark> יוֹם֙ מֵֽחֹרֵ֔ב דֶּ֖רֶךְ הַר־שֵׂעִ֑יר עַ֖ד קָדֵ֥שׁ בַּרְנֵֽעַ׃
  result משנה מעשר שני | משנה מעשר שני, פרק ד | (ח) הַמַּנִּיחַ אִסָּר וְאָכַל עָלָיו חֶצְיוֹ, וְהָלַךְ לְמָקוֹם אַחֵר וַהֲרֵי הוּא יֹצֵא  | raw=(ח) הַמַּנִּיחַ אִסָּר וְאָכַל עָלָיו חֶצְיוֹ, וְהָלַךְ לְמָקוֹם אַחֵר וַהֲרֵי הוּא יֹצֵא בְּפֻנְדְּיוֹן, אוֹכֵל עָלָיו עוֹד אִסָּר. הַמַּנִּיחַ פֻּנְדְּיוֹן וְ
  result משנה מגילה | משנה מגילה, פרק ד | (י) מַעֲשֵׂה רְאוּבֵן (בראשית לה), נִקְרָא וְלֹא מִתַּרְגֵּם. מַעֲשֵׂה תָמָר (בראשית לח),  | raw=(י) מַעֲשֵׂה רְאוּבֵן (בראשית לה), נִקְרָא וְלֹא מִתַּרְגֵּם. מַעֲשֵׂה תָמָר (בראשית לח), נִקְרָא וּמִתַּרְגֵּם. מַעֲשֵׂה עֵגֶל הָרִאשׁוֹן (שמות לב), נִקְרָא וּ
  result משנה נזיר | משנה נזיר, פרק ה | ... לַתְּשִׁיעִי עֲשִׂירִי וְלָעֲשִׂירִי תְשִׁיעִי וְלָאַחַד עָשָׂר עֲשִׂירִי שֶׁהוּא מְקֻ | raw=... לַתְּשִׁיעִי עֲשִׂירִי וְלָעֲשִׂירִי תְשִׁיעִי וְלָאַחַד עָשָׂר עֲשִׂירִי שֶׁהוּא מְקֻדָּשׁ. אָמְרוּ לָהֶם בֵּית הִלֵּל, לֹא הַשֵּׁבֶט קִדְּשׁוֹ. וּמָה אִלּ
  result משנה סנהדרין | משנה סנהדרין, פרק ה | ... מְלַמֵּד זְכוּת, אֲבָל הַמְלַמֵּד זְכוּת אֵינוֹ יָכוֹל לַחֲזֹר וּלְלַמֵּד חוֹבָה. טָעו | raw=... מְלַמֵּד זְכוּת, אֲבָל הַמְלַמֵּד זְכוּת אֵינוֹ יָכוֹל לַחֲזֹר וּלְלַמֵּד חוֹבָה. טָעוּ בְדָּבָר, שְׁנֵי סוֹפְרֵי הַדַּיָּנִין מַזְכִּירִין אוֹתָן. אִם מָצְ
  result משנה מנחות | משנה מנחות, פרק יא | (ט) שְׁתֵּי הַלֶּחֶם נֶאֱכָלוֹת אֵין פָּחוֹת מִשְּׁנַיִם, וְלֹא יָתֵר עַל שְׁלשָׁה. כֵּיצַ | raw=(ט) שְׁתֵּי הַלֶּחֶם נֶאֱכָלוֹת אֵין פָּחוֹת מִשְּׁנַיִם, וְלֹא יָתֵר עַל שְׁלשָׁה. כֵּיצַד. נֶאֱפוֹת מֵעֶרֶב יוֹם טוֹב וְנֶאֱכָלוֹת בְּיוֹם טוֹב, לִשְׁנָיִם. ח
  result משנה בכורות | משנה בכורות, פרק ט | ... נֶאֱכָל בְּמוּמוֹ, וְהָעֲשִׂירִי מַעֲשֵׂר, וְאַחַד עָשָׂר קָרֵב שְׁלָמִים וְעוֹשֶׂה תְ | raw=... נֶאֱכָל בְּמוּמוֹ, וְהָעֲשִׂירִי מַעֲשֵׂר, וְאַחַד עָשָׂר קָרֵב שְׁלָמִים וְעוֹשֶׂה תְמוּרָה, דִּבְרֵי רַבִּי מֵאִיר. אָמַר רַבִּי יְהוּדָה, וְכִי יֵשׁ תְּמ
pre-shot results nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0 snackbars=0 panel=null
  alternative chips=[]
  message "מילה חילופית יכולה להיות מילה אחת בלבד" x0
  message "חלופה של כמה מילים נמצאת רק כשכל המילים נדרשות, לפי הסדר שהוקלד ובמרווח מוגדר" x0
  row "(כג) ויקם  בלילה הוא ויקח אתשתי נשיו ואתשתי שפחתיו ואתאחד עש" marked=[אחד, עשר] at=63,177
  row "(ב) אחד עשר יום מחרב דרך הרשעיר עד קדש ברנע" marked=[אחד, עשר] at=479,300
  row "(ח) המניח אסר ואכל עליו חציו, והלך למקום אחר והרי הוא יצא בפ" marked=[אחד, עשר, אחד, עשר] at=20,423
  row "(י) מעשה ראובן (בראשית לה), נקרא ולא מתרגם. מעשה תמר (בראשית" marked=[י״א] at=20,660
  row "... לתשיעי עשירי ולעשירי תשיעי ולאחד עשר עשירי שהוא מקדש. אמ" marked=[אחד, עשר] at=20,897
  rows with the word: 5
ready results window=1280x860
finished
```
## watch.log
```
09:56:14 watching /tmp/shots_before
09:56:53 captured single wid=8388611 size=1280x860
09:57:06 captured multi_any_order wid=8388611 size=1280x860
09:57:08 finished
10:02:16 watching /tmp/shots_after
10:03:03 captured single wid=8388611 size=1280x860
10:03:16 captured multi_any_order wid=8388611 size=1280x860
10:04:04 captured results wid=8388611 size=1280x860
10:04:07 finished
```
## index run
```
2026-12-31T09:46:31.079970Z state at start IndexingInitial null/null
2026-12-31T09:47:01.250340Z IndexingInProgress 6749/8372 finalizing=false scanning=false
...
2026-12-31T09:55:05.345726Z IndexingInProgress 8308/8372 finalizing=false scanning=false
2026-12-31T09:55:35.426371Z IndexingInProgress 8355/8372 finalizing=false scanning=false
2026-12-31T09:55:40.203876Z END IndexingComplete null/null 
```
## Harness integration_test/shots_6351_test.dart (local only)
```dart
// Local-only helper for the #6351 screenshots (never committed).
// Run: flutter test integration_test/shots_6351_test.dart -d linux
//   --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=before|after

import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/side_panels/side_panels_controller.dart';
import 'package:otzaria/navigation/view/main_window_screen.dart';
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/view/search_panel_rows.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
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

final _altField = find.byKey(const ValueKey('search-alternative-field'));

String _clip(String s, [int n = 60]) => s.length > n ? s.substring(0, n) : s;

void _state(String name) {
  final nav = <String, int>{
    for (final l in ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'])
      l: find.text(l).evaluate().length,
  };
  final indexing = <String>{
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').contains('אינדוקס'))
        (e.widget as Text).data!,
  };
  _note(
    'pre-shot $name nav=$nav indexing=$indexing '
    'progress=${find.byType(ProgressIndicator).evaluate().length} '
    'dialogs=${find.byType(Dialog).evaluate().length} '
    'snackbars=${find.byType(SnackBar).evaluate().length} '
    'panel=${SidePanelsController.current.panel}',
  );
  final q = find.descendant(of: find.byType(SearchDialog), matching: find.byType(TextField));
  if (q.evaluate().isNotEmpty) {
    final first = q.evaluate().first.widget as TextField;
    _note('  query field="${first.controller?.text}"');
  }
  final fields = find.descendant(of: _altField, matching: find.byType(TextField));
  for (final e in fields.evaluate()) {
    final tf = e.widget as TextField;
    _note('  alternative field text="${tf.controller?.text}" '
        'errorText="${tf.decoration?.errorText}"');
  }
  final chips = [
    for (final e in find.byType(InputChip).evaluate())
      (((e.widget as InputChip).label as Text).data ?? ''),
  ];
  _note('  alternative chips=$chips');
  final order = find.byKey(const ValueKey('search-word-order'));
  if (order.evaluate().isNotEmpty) {
    _note('  word order ordered=${(order.evaluate().first.widget as SearchSwitchRow).value}');
  }
  for (final msg in [
    'מילה חילופית יכולה להיות מילה אחת בלבד',
    'חלופה של כמה מילים נמצאת רק כשכל המילים נדרשות, לפי הסדר שהוקלד ובמרווח מוגדר',
  ]) {
    _note('  message "$msg" x${find.text(msg).evaluate().length}');
  }
  // result rows with "אחד עשר": which spans are styled apart (highlight)
  var rows = 0;
  for (final e in find.byType(RichText).evaluate()) {
    final rt = e.widget as RichText;
    final plain = rt.text.toPlainText().replaceAll(RegExp('[\u0591-\u05C7]'), '');
    if (!plain.contains('אחד עשר') && !plain.contains('י"א') && !plain.contains('י״א')) continue;
    if (plain.length < 15) continue;
    rows++;
    if (rows > 10) continue;
    final marked = <String>[];
    rt.text.visitChildren((s) {
      if (s is TextSpan && (s.text ?? '').trim().isNotEmpty) {
        final st = s.style;
        if (st?.backgroundColor != null ||
            (st?.fontWeight != null &&
                st!.fontWeight!.index >= FontWeight.w600.index)) {
          marked.add(s.text!.replaceAll(RegExp('[\u0591-\u05C7]'), ''));
        }
      }
      return true;
    });
    final box = e.renderObject as RenderBox?;
    final at = box != null && box.hasSize ? box.localToGlobal(Offset.zero) : null;
    _note('  row "${_clip(plain)}" marked=$marked at=${at?.dx.round()},${at?.dy.round()}');
  }
  _note('  rows with the word: $rows');
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  _state(name);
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

SidePanelsController _panels(WidgetTester tester) =>
    SidePanelsController.of(tester.element(find.byType(MainWindowScreen)));

Future<void> _openAdvanced(WidgetTester tester, String query) async {
  _panels(tester).close();
  await _pumpFor(tester, const Duration(seconds: 1));
  _panels(tester).openSearch(
    const SearchPanelRequest(initialSearchMode: SearchMode.advanced),
  );
  await _pumpFor(tester, const Duration(seconds: 2));
  _note('open search: panel=${_panels(tester).panel} '
      'dialogs=${find.byType(SearchDialog).evaluate().length} '
      'textFields=${find.byType(TextField).evaluate().length} '
      'mainWindows=${find.byType(MainWindowScreen).evaluate().length}');
  await _waitUntil(
    tester,
    () => find.descendant(of: find.byType(SearchDialog), matching: find.byType(TextField)).evaluate().isNotEmpty,
    timeout: const Duration(seconds: 30),
  );
  final field = find.descendant(of: find.byType(SearchDialog), matching: find.byType(TextField)).first;
  await tester.enterText(field, query);
  await _pumpFor(tester, const Duration(seconds: 2));
}

Future<void> _addAlternative(WidgetTester tester, int word, String text) async {
  final target = find.byKey(ValueKey('search-word-target-$word'));
  await tester.ensureVisible(target);
  await tester.tap(target);
  await _pumpFor(tester, const Duration(seconds: 1));
  await tester.ensureVisible(_altField);
  await tester.enterText(_altField, text);
  await _pumpFor(tester, const Duration(milliseconds: 500));
  await tester.testTextInput.receiveAction(TextInputAction.done);
  await _pumpFor(tester, const Duration(seconds: 1));
  await tester.ensureVisible(_altField);
  await _pumpFor(tester, const Duration(seconds: 1));
}

Future<void> _setOrdered(WidgetTester tester, bool ordered) async {
  final row = find.byKey(const ValueKey('search-word-order'));
  await tester.ensureVisible(row);
  if ((row.evaluate().first.widget as SearchSwitchRow).value != ordered) {
    await tester.tap(row);
    await _pumpFor(tester, const Duration(seconds: 1));
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('multi-word alternative (#6351) $_phase', timeout: Timeout.none, (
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
    _note('phase=$_phase paths lib=$libPath index=${await AppPaths.getIndexPath()}');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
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
    await windowManager.setSize(const Size(1280, 860));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 3));

    // 1. one word: י"א with the alternative "אחד עשר"
    await _openAdvanced(tester, 'י"א');
    await _addAlternative(tester, 0, 'אחד עשר');
    await _shot(tester, 'single');

    // 2. "פרק י"א" in any order
    await _openAdvanced(tester, 'פרק י"א');
    await _setOrdered(tester, false);
    await _addAlternative(tester, 1, 'אחד עשר');
    await _shot(tester, 'multi_any_order');

    if (_phase == 'after') {
      // 3. results of י"א / "אחד עשר"
      await _openAdvanced(tester, 'י"א');
      await _addAlternative(tester, 0, 'אחד עשר');
      final submit = find.byKey(const ValueKey('search-dialog-submit'));
      await tester.ensureVisible(submit);
      await tester.tap(submit);
      await _pumpFor(tester, const Duration(seconds: 30));
      final t = tabs.state.currentTab;
      _note('current tab ${t.runtimeType} '
          '${t is SearchingTab ? 'query=${t.queryController.text} alternatives=${t.alternativeWords}' : ''}');
      if (t is SearchingTab) {
        await _waitUntil(tester, () => !t.searchBloc.state.isLoading && t.searchBloc.state.results.isNotEmpty, timeout: const Duration(minutes: 2));
        await _pumpFor(tester, const Duration(seconds: 5));
        final st = t.searchBloc.state;
        _note('search state loading=${st.isLoading} total=${st.totalResults} results=${st.results.length}');
        for (final r in st.results.take(8)) {
          _note('  result ${r.title} | ${r.reference} | ${_clip(r.text.replaceAll(RegExp('<[^>]*>'), ''), 90)} | raw=${_clip(r.text, 160)}');
        }
      }
      await _shot(tester, 'results');
    }

    SidePanelsController.current.close();
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
## integration_test/index_6351_test.dart (local only)
```dart
// Local-only: let the app build its search index of the v44 library once.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/indexing/bloc/indexing_event.dart';
import 'package:otzaria/indexing/bloc/indexing_state.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tour/models/tour_steps.dart';

void _note(String s) {
  // ignore: avoid_print
  print('[INDEX] ${DateTime.now().toUtc().toIso8601String()} $s');
  File('/work/index_log.txt').writeAsStringSync('${DateTime.now().toUtc().toIso8601String()} $s\n', mode: FileMode.append);
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  testWidgets('index', timeout: Timeout.none, (tester) async {
    app.main(const <String>[]);
    while (find.byType(App).evaluate().isEmpty) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final ctx = tester.element(find.byType(App));
    final bloc = ctx.read<IndexingBloc>();
    final library = await DataRepository.instance.library;
    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(milliseconds: 250));
    }
    _note('state at start ${bloc.state.runtimeType} ${bloc.state.booksProcessed}/${bloc.state.totalBooks}');
    if (bloc.state is! IndexingInProgress) bloc.add(StartIndexing(library));
    final end = DateTime.now().add(const Duration(minutes: 150));
    var last = DateTime.now();
    var sawProgress = false;
    while (DateTime.now().isBefore(end)) {
      await tester.pump(const Duration(milliseconds: 500));
      final s = bloc.state;
      if (s is IndexingInProgress) sawProgress = true;
      if (DateTime.now().difference(last).inSeconds >= 30) {
        last = DateTime.now();
        _note('${s.runtimeType} ${s.booksProcessed}/${s.totalBooks}${s is IndexingInProgress ? ' finalizing=${s.isFinalizing} scanning=${s.isScanning}' : ''}');
      }
      if (sawProgress && (s is IndexingComplete || s is IndexingError || s is IndexingStopped)) {
        _note('END ${s.runtimeType} ${s.booksProcessed}/${s.totalBooks} ${s is IndexingError ? (s as dynamic).toString() : ''}');
        break;
      }
    }
    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(milliseconds: 250));
    }
  });
}
```
