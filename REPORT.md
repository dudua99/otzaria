DONE

taam8469 (#8469) real-app captures. Ubuntu 24.04 native build (no chroot), x86_64, 4 cpu, 15 GB; Flutter 3.50.1; rustc 1.100.1 (20ddd0171 2026-11-25); clang-14; WPE 2.48.7 (sha256 verified) + lunar libicu72/libavif15/libdav1d6 + libjpeg-turbo 2.1.5 in /opt/wpe-sdk/lib. Debug build, Xvfb :99 + openbox, window 1280x860, DPR 1, light theme, LANG=he_IL.UTF-8, nav rail Hebrew.

BEFORE: 26b643ca2 (upstream/dev). AFTER: ee757ebba = fix/search-taamim-font-8469 (3 commits directly on 26b643ca2, no cherry-pick needed).
Library v41-20261126162443: DB + search index (all part sha256 verified). On the first BEFORE run the app re-indexed (toast); the final runs had indexing={} in every pre-shot line.
Font setting: Rubik (the only bundled font without cantillation glyphs), set through UpdateFontFamily in the harness; restored to FrankRuhlCLM at the end.

## Result
- global search 'ויאמר אלהים': 6 result rows with cantillation on screen. BEFORE every span of those rows has fontFamily Rubik; AFTER FrankRuhlCLM. compare -metric AE before_global/after_global = 41275 px.
- in_book shot (בראשית, in-book search 'ברא'): the reader in this library shows בראשית without nikud/taamim, and ApplyDisplayPatch(show) did not change that in the harness, so the snippets have no marks; AE before/after = 0 (identical). Not used; this path is covered by unit tests (highlightLiteral / spansFromRanges).
- BEFORE was run 3 times while building the harness (1st: no diagnostics, 2nd: in-book diagnostics); only the 3rd run's PNGs/log are used. AFTER ran once. No FLUTTER ERROR lines.

Captures: qa-shots/taam8469-real @ d9fd2c374faa483dfda692a86ced577fb4fe7cd7 (before_global.png 1280x860, after_global.png 1280x860, global_side_by_side.png 2560x860: left=before, right=after).

## [SHOTS] log BEFORE
```
paths lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
fontFamily=Rubik
tabs=1 current=TextBookTab
pre-shot in_book nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0 taamimRows=0
  richTexts=65 withBr=8 samples=[בראשית, בראשית, (א) בראשית ברא אלהים את השמים ואת הארץ, (כא) ויברא אלהים את התנינם הגדלים ואת כל נפש החיה ]
ready in_book window=1280x860
pre-shot global nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 3, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0 taamimRows=6
  row (ג) וַיֹּ֥אמֶר אֱלֹהִ֖ים יְהִ֣י א֑וֹר וַ fams={Rubik}
  row (ו) וַיֹּ֣אמֶר אֱלֹהִ֔ים יְהִ֥י רָקִ֖יעַ fams={Rubik}
  row (ט) וַיֹּ֣אמֶר אֱלֹהִ֗ים יִקָּו֨וּ הַמַּ fams={Rubik}
  row (יא) וַיֹּ֣אמֶר אֱלֹהִ֗ים תַּֽדְשֵׁ֤א הָ fams={Rubik}
  row (יד) וַיֹּ֣אמֶר אֱלֹהִ֗ים יְהִ֤י מְאֹרֹת fams={Rubik}
  row (כ) וַיֹּ֣אמֶר אֱלֹהִ֔ים יִשְׁרְצ֣וּ הַמ fams={Rubik}
  richTexts=74 withBr=12 samples=[בראשית, בראשית, פרק א · פרשת בראשית, בראשית, בראשית, פרק א · פרשת בראשית]
ready global window=1280x860
finished
```
## [SHOTS] log AFTER
```
paths lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
fontFamily=Rubik
tabs=1 current=TextBookTab
pre-shot in_book nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0 taamimRows=0
  richTexts=65 withBr=8 samples=[בראשית, בראשית, (א) בראשית ברא אלהים את השמים ואת הארץ, (כא) ויברא אלהים את התנינם הגדלים ואת כל נפש החיה ]
ready in_book window=1280x860
pre-shot global nav={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 3, כלים: 1, הגדרות: 1} indexing={} progress=0 dialogs=0 taamimRows=6
  row (ג) וַיֹּ֥אמֶר אֱלֹהִ֖ים יְהִ֣י א֑וֹר וַ fams={FrankRuhlCLM}
  row (ו) וַיֹּ֣אמֶר אֱלֹהִ֔ים יְהִ֥י רָקִ֖יעַ fams={FrankRuhlCLM}
  row (ט) וַיֹּ֣אמֶר אֱלֹהִ֗ים יִקָּו֨וּ הַמַּ fams={FrankRuhlCLM}
  row (יא) וַיֹּ֣אמֶר אֱלֹהִ֗ים תַּֽדְשֵׁ֤א הָ fams={FrankRuhlCLM}
  row (יד) וַיֹּ֣אמֶר אֱלֹהִ֗ים יְהִ֤י מְאֹרֹת fams={FrankRuhlCLM}
  row (כ) וַיֹּ֣אמֶר אֱלֹהִ֔ים יִשְׁרְצ֣וּ הַמ fams={FrankRuhlCLM}
  richTexts=74 withBr=12 samples=[בראשית, בראשית, פרק א · פרשת בראשית, בראשית, בראשית, פרק א · פרשת בראשית]
ready global window=1280x860
finished
```
## watch.log
```
18:26:24 watching /tmp/shots_before
18:27:43 captured in_book wid=8388611 size=1280x860
18:28:14 captured global wid=8388611 size=1280x860
18:28:17 finished
18:28:28 watching /tmp/shots_after
18:31:34 captured in_book wid=8388611 size=1280x860
18:32:05 captured global wid=8388611 size=1280x860
18:32:08 finished
```
## Harness integration_test/shots_8469_test.dart (local only)
```dart
// Local-only helper for the #8469 screenshots (never committed).
// Font Rubik (no cantillation glyphs); in-book search and global search in
// a Tanakh book whose results carry cantillation marks.
// Run: flutter test integration_test/shots_8469_test.dart -d linux --dart-define=SHOTS_DIR=<dir>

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
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_display/models/text_display_profile.dart';
import 'package:otzaria/text_display/models/text_display_slot.dart';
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

final _taam = RegExp('[\u0591-\u05AF]');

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
  // Every RichText whose text has cantillation marks: the families of its
  // leaf spans.
  final rows = <String>[];
  for (final e in find.byType(RichText).evaluate()) {
    final rt = e.widget as RichText;
    final plain = rt.text.toPlainText();
    if (!_taam.hasMatch(plain)) continue;
    final fams = <String?>{};
    rt.text.visitChildren((s) {
      if (s is TextSpan && (s.text ?? '').isNotEmpty) {
        fams.add(s.style?.fontFamily);
      }
      return true;
    });
    if (rows.length < 12) {
      rows.add(
        '${plain.length > 40 ? plain.substring(0, 40) : plain} fams=$fams',
      );
    }
  }
  _note(
    'pre-shot $name nav=$nav indexing=$indexing '
    'progress=${find.byType(ProgressIndicator).evaluate().length} '
    'dialogs=${find.byType(Dialog).evaluate().length} taamimRows=${rows.length}',
  );
  for (final r in rows) {
    _note('  row $r');
  }
  final all = find.byType(RichText).evaluate().toList();
  final bara = [
    for (final e in all)
      if ((e.widget as RichText).text.toPlainText().contains('בר'))
        (e.widget as RichText).text.toPlainText(),
  ];
  _note('  richTexts=${all.length} withBr=${bara.length} '
      'samples=${bara.take(4).map((t) => t.length > 50 ? t.substring(0, 50) : t).toList()}');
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

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('search results with cantillation in Rubik (#8469)',
      timeout: Timeout.none, (tester) async {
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
    _note('paths lib=$libPath index=${await AppPaths.getIndexPath()}');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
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
    settings.add(const UpdateFontFamily('Rubik'));
    await windowManager.setSize(const Size(1280, 860));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('fontFamily=${settings.state.fontFamily}');

    final bereshit = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == 'בראשית',
    );
    // 1. In-book search pane.
    tabs.add(
      AddTab(
        TextBookTab(
          book: bereshit,
          index: 0,
          searchText: 'ברא',
          openLeftPane: true,
        ),
      ),
    );
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 20));
    final bookTab = tabs.state.currentTab! as TextBookTab;
    // The reader shows this book without marks here: show nikud and
    // cantillation in this tab only (not saved to the book).
    bookTab.bloc.add(
      const ApplyDisplayPatch(
        target: TextTarget.body,
        patch: TextDisplayPatch(
          nikud: MarkVisibility.show,
          teamim: TeamimVisibility.show,
        ),
      ),
    );
    await _pumpFor(tester, const Duration(seconds: 15));
    _note('tabs=${tabs.state.tabs.length} current=${tabs.state.currentTab?.runtimeType}');
    await _shot(tester, 'in_book');

    // 2. Global search.
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    tabs.add(AddTab(SearchingTab('חיפוש', 'ויאמר אלהים')));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.search));
    await _pumpFor(tester, const Duration(seconds: 25));
    await _shot(tester, 'global');

    tabs.add(CloseAllTabs());
    settings.add(const UpdateFontFamily('FrankRuhlCLM'));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
