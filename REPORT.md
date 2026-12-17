DONE

# 7632 — real-app shots for QA of feat/copy-with-section-link-7632 (head 4c6c9bf30)

## Environment
Ubuntu 24.04.5 LTS native (cloud), 4 cores; Flutter 3.50.1; WPE 2.48.7 SDK + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (same env as prbody/7673a-shots); Xvfb :99 3000x2000 + openbox; LANG=he_IL.UTF-8; GDK_SCALE=2 (window 1280x800, view 2560x1600, dpr 2.0); light theme; RUST_BACKTRACE unset. Library: SeforimLibrary v41-20261126162443 (sha256 verified in the 7673a run).
BEFORE = e0293da15 (upstream/dev). AFTER = 4c6c9bf30 (branch head, 2 commits on e0293da15). No app code changed; the test below lived only in the local worktrees.
Book: בראשית, tab index 3. Selection = real primary-mouse drag over the first line of verse (ד) (≈212 logical px, RTL), then real secondary-button click inside it, then tap on the icon-row label "קישור". Regular view = CombinedView; page shape = TextBookTab(showPageShapeView: true), main-text SimpleTextViewer (isMainText).
Clipboard check (AFTER, regular view): debugSelectedTextCopyHandler (existing @visibleForTesting hook) captured what "העתק עם קישור" writes; not invoked in page shape.

## Not as planned
- 1st/2nd before runs: page shape not shown — after CloseAllTabs the app left the reading screen; fixed by NavigateToScreen(Screen.reading) after AddTab (state showPageShapeView was already true).
- flutter test ends with 'did not complete' / EXIT 79 because the test calls exit(0) after finished.txt (as the template).
- Observation for QA: the copied link is otzaria://open/book/1?index=5 for a selection in verse (ד) opened at tab index 3 — check that index matches what "העתק קישור למקטע זה" gives for the same line (same builder buildSectionLink, so expected identical).

## PNGs (qa-shots/7632-real @ 74575329bbabf7b38ca5078f82c3124af9eac38d)
```
after_1_regular_link_submenu.png 2560x1600
after_2_page_shape_link_submenu.png 2560x1600
before_1_regular_link_submenu.png 2560x1600
before_2_page_shape_link_submenu.png 2560x1600
before_left_after_right_1_regular_link_submenu.png 5120x1600
before_left_after_right_2_page_shape_link_submenu.png 5120x1600
```

## [SHOTS] log — before
```
phase=before lib=/root/.local/share/otzaria/books
env LANG=he_IL.UTF-8 GDK_SCALE=2 settingsLanguage=he dark=false
book בראשית cat=תנ״ך, תורה
combined views=1
1_regular viewer=Rect.fromLTRB(0.0, 96.0, 1205.0, 795.0) paragraph=Rect.fromLTRB(44.0, 214.9, 1161.0, 252.9) text="(ד) וַיַּ֧רְא אֱלֹהִ֛ים אֶת־הָא֖וֹר כִּי־ט֑וֹב וַי"
1_regular menu "קישור" icon count=1 "העתק" count=0
1_regular submenu labels=[העתק קישור ישיר=0, העתק קישור למקטע זה=1, העתק קישור עם הדגשת הטקסט=1, העתק עם קישור=0] copyTextsInOrder=[העתקה, העתק קישור למקטע זה, העתק קישור עם הדגשת המקטע, העתק קישור עם הדגשת הטקסט, העתק כ..., העתק את כל הפסקה]
ready 1_regular_link_submenu navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} indexingTexts=[] progress=0 window=1280x800 view=2560x1600 dpr=2.0
page shape state=TextBookLoaded show=true fixed=false commentatorsLoaded=true pageShapeScreens=1
simple viewers=[רש"י על בראשית/false, MAIN/true, רמב"ן על בראשית/false, תרגום אונקלוס על בראשית/false]
page shape main viewers=1
2_page_shape viewer=Rect.fromLTRB(226.0, 96.0, 979.0, 590.3) paragraph=Rect.fromLTRB(242.0, 242.7, 951.0, 280.7) text="(ד) וַיַּ֧רְא אֱלֹהִ֛ים אֶת־הָא֖וֹר כִּי־ט֑וֹב וַי"
2_page_shape menu "קישור" icon count=1 "העתק" count=0
2_page_shape submenu labels=[העתק קישור ישיר=0, העתק קישור למקטע זה=1, העתק קישור עם הדגשת הטקסט=1, העתק עם קישור=0] copyTextsInOrder=[העתקה, העתק קישור למקטע זה, העתק קישור עם הדגשת המקטע, העתק קישור עם הדגשת הטקסט, העתק כ..., העתק את כל הפסקה]
ready 2_page_shape_link_submenu navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} indexingTexts=[] progress=0 window=1280x800 view=2560x1600 dpr=2.0
finished
14:00:01 watching /home/user/sw/s7632_before
14:01:08 captured 1_regular_link_submenu wid=8388611 size=2560x1600
14:01:35 captured 2_page_shape_link_submenu wid=8388611 size=2560x1600
14:01:35 finished
```

## [SHOTS] log — after
```
phase=after lib=/root/.local/share/otzaria/books
env LANG=he_IL.UTF-8 GDK_SCALE=2 settingsLanguage=he dark=false
book בראשית cat=תנ״ך, תורה
combined views=1
1_regular viewer=Rect.fromLTRB(0.0, 96.0, 1205.0, 795.0) paragraph=Rect.fromLTRB(44.0, 214.9, 1161.0, 252.9) text="(ד) וַיַּ֧רְא אֱלֹהִ֛ים אֶת־הָא֖וֹר כִּי־ט֑וֹב וַי"
1_regular menu "קישור" icon count=1 "העתק" count=0
1_regular submenu labels=[העתק קישור ישיר=0, העתק קישור למקטע זה=1, העתק קישור עם הדגשת הטקסט=1, העתק עם קישור=1] copyTextsInOrder=[העתקה, העתק קישור למקטע זה, העתק קישור עם הדגשת המקטע, העתק קישור עם הדגשת הטקסט, העתק עם קישור, העתק כ..., העתק את כל הפסקה]
ready 1_regular_link_submenu navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} indexingTexts=[] progress=0 window=1280x800 view=2560x1600 dpr=2.0
copies=1
clipboard plain lines=2 first="ד) וַיַּ֧רְא אֱלֹהִ֛ים אֶת־הָא֖וֹר" last="otzaria://open/book/1?index=5"
clipboard html nonEmptyLines=1 allWrapped=true first="<a href="otzaria://open/book/1?index=5">ד) וַיַּ֧רְא אֱלֹהִ֛ים אֶת־הָא֖וֹר</a>"
page shape state=TextBookLoaded show=true fixed=false commentatorsLoaded=true pageShapeScreens=1
simple viewers=[רש"י על בראשית/false, MAIN/true, רמב"ן על בראשית/false, תרגום אונקלוס על בראשית/false]
page shape main viewers=1
2_page_shape viewer=Rect.fromLTRB(226.0, 96.0, 979.0, 590.3) paragraph=Rect.fromLTRB(242.0, 242.7, 951.0, 280.7) text="(ד) וַיַּ֧רְא אֱלֹהִ֛ים אֶת־הָא֖וֹר כִּי־ט֑וֹב וַי"
2_page_shape menu "קישור" icon count=1 "העתק" count=0
2_page_shape submenu labels=[העתק קישור ישיר=0, העתק קישור למקטע זה=1, העתק קישור עם הדגשת הטקסט=1, העתק עם קישור=1] copyTextsInOrder=[העתקה, העתק קישור למקטע זה, העתק קישור עם הדגשת המקטע, העתק קישור עם הדגשת הטקסט, העתק עם קישור, העתק כ..., העתק את כל הפסקה]
ready 2_page_shape_link_submenu navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} indexingTexts=[] progress=0 window=1280x800 view=2560x1600 dpr=2.0
finished
14:03:48 watching /home/user/sw/s7632_after
14:05:50 captured 1_regular_link_submenu wid=8388611 size=2560x1600
14:06:15 captured 2_page_shape_link_submenu wid=8388611 size=2560x1600
14:06:16 finished
```

## Test file (integration_test/shots_7632_test.dart, local only)
```dart
// Local-only helper for the #7632 screenshots (never committed).
// flutter test integration_test/shots_7632_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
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
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';
import 'package:otzaria/text_book/view/page_shape/page_shape_screen.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/view/selection/selected_text_copy.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Never _abort(String why, int code) {
  _note('ABORT: $why');
  File('$_dir/finished.txt').writeAsStringSync('fail');
  exit(code);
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
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) return false;
    await tester.pump(const Duration(milliseconds: 200));
  }
  return true;
}

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];

List<String> _allTexts() => [
  for (final e in find.byType(RichText).evaluate())
    (e.widget as RichText).text.toPlainText().trim(),
].where((t) => t.isNotEmpty).toList();

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final busy = _allTexts().where((t) => t.contains('אינדוקס')).toList();
  final prog =
      find.byType(CircularProgressIndicator).evaluate().length +
      find.byType(LinearProgressIndicator).evaluate().length;
  final size = await windowManager.getSize();
  final view = tester.view;
  _note(
    'ready $name navRail he=$he indexingTexts=$busy progress=$prog '
    'window=${size.width.round()}x${size.height.round()} '
    'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

/// A visible RenderParagraph under [scope] with enough Hebrew text.
(Rect, String)? _pickParagraph(WidgetTester tester, Finder scope, Rect within) {
  final root = scope.evaluate().first.renderObject!;
  (Rect, String)? best;
  void visit(RenderObject o) {
    if (best != null) return;
    if (o is RenderParagraph && o.hasSize && o.attached) {
      final t = o.text.toPlainText();
      final r = o.localToGlobal(Offset.zero) & o.size;
      if (t.trim().length > 60 &&
          r.height > 20 &&
          r.width > 300 &&
          r.top > within.top + 40 &&
          r.bottom < within.bottom - 40) {
        best = (r, t);
        return;
      }
    }
    o.visitChildren(visit);
  }

  visit(root);
  return best;
}

Future<void> _selectAndOpenMenu(
  WidgetTester tester,
  Finder viewer,
  String name,
) async {
  final vr = tester.getRect(viewer.first);
  final pick = _pickParagraph(tester, viewer, vr);
  if (pick == null) _abort('$name: no paragraph', 4);
  final (r, t) = pick;
  _note('$name viewer=$vr paragraph=$r text="${t.substring(0, 50)}"');
  // RTL: drag from near the right edge of the first line leftwards.
  final from = Offset(r.right - 8, r.top + 10);
  final to = Offset(r.right - 220, r.top + 10);
  final g = await tester.createGesture(kind: PointerDeviceKind.mouse);
  await g.addPointer(location: from);
  await g.down(from);
  await tester.pump(const Duration(milliseconds: 50));
  for (var i = 1; i <= 10; i++) {
    await g.moveTo(Offset.lerp(from, to, i / 10)!);
    await tester.pump(const Duration(milliseconds: 30));
  }
  await g.up();
  await g.removePointer();
  await _pumpFor(tester, const Duration(seconds: 1));
  final at = Offset.lerp(from, to, 0.5)!;
  final g2 = await tester.createGesture(
    kind: PointerDeviceKind.mouse,
    buttons: kSecondaryMouseButton,
  );
  await g2.addPointer(location: at);
  await g2.down(at);
  await tester.pump(const Duration(milliseconds: 50));
  await g2.up();
  await g2.removePointer();
  await _pumpFor(tester, const Duration(seconds: 2));
  final link = find.text('קישור');
  _note('$name menu "קישור" icon count=${link.evaluate().length} "העתק" count=${find.text('העתק').evaluate().length}');
  if (link.evaluate().isEmpty) _abort('$name: no link icon in menu', 5);
  await tester.tap(link.last);
  await _pumpFor(tester, const Duration(seconds: 2));
  final labels = [
    for (final l in [
      'העתק קישור ישיר',
      'העתק קישור למקטע זה',
      'העתק קישור עם הדגשת הטקסט',
      'העתק עם קישור',
    ])
      '$l=${find.text(l).evaluate().length}',
  ];
  final linkish = _allTexts()
      .where((s) => s.startsWith('העתק') && s.length < 40)
      .toList();
  _note('$name submenu labels=$labels copyTextsInOrder=$linkish');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('copy with link (#7632) $_phase', timeout: Timeout.none, (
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
    await Settings.setValue<String>(
      SettingsRepository.keySettingsLanguage,
      'he',
    );
    final libPath = await AppPaths.getLibraryPath();
    _note('phase=$_phase lib=$libPath');
    if (libPath !=
        '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _abort('wrong library path', 3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    final library = await DataRepository.instance.library;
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
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} GDK_SCALE=${Platform.environment['GDK_SCALE']} settingsLanguage=${settings.state.settingsLanguageCode} dark=${settings.state.isDarkMode}',
    );
    final bereshit = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == 'בראשית',
    );
    _note('book ${bereshit.title} cat=${bereshit.categoryPath}');
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));

    Future<TextBookTab> open({required bool pageShape}) async {
      final tab = TextBookTab(
        book: bereshit,
        index: 3,
        commentators: const [],
        splitedView: false,
        showPageShapeView: pageShape,
      );
      tabs.add(AddTab(tab));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      for (var i = 0; i < 60; i++) {
        await _pumpFor(tester, const Duration(seconds: 1));
        final s = tab.bloc.state;
        if (s is TextBookLoaded && (!pageShape || s.commentatorsLoaded)) {
          break;
        }
      }
      await _pumpFor(tester, const Duration(seconds: 5));
      return tab;
    }

    // Clipboard capture (the hook exists on dev and on the branch).
    final copies = <({String plainText, String htmlText})>[];
    debugSelectedTextCopyHandler = copies.add;

    // 1: regular view
    await open(pageShape: false);
    final combined = find.byType(CombinedView);
    _note('combined views=${combined.evaluate().length}');
    if (combined.evaluate().isEmpty) _abort('no CombinedView', 6);
    await _selectAndOpenMenu(tester, combined, '1_regular');
    await _shot(tester, '1_regular_link_submenu');
    if (_phase == 'after') {
      final item = find.text('העתק עם קישור');
      if (item.evaluate().isNotEmpty) {
        await tester.tap(item.last);
        await _pumpFor(tester, const Duration(seconds: 2));
        _note('copies=${copies.length}');
        if (copies.isNotEmpty) {
          final c = copies.last;
          final pl = c.plainText.split('\n');
          final hl = c.htmlText
              .split('\n')
              .where((l) => l.trim().isNotEmpty)
              .toList();
          _note('clipboard plain lines=${pl.length} first="${pl.first.length > 40 ? pl.first.substring(0, 40) : pl.first}" last="${pl.last}"');
          _note('clipboard html nonEmptyLines=${hl.length} allWrapped=${hl.every((l) => l.startsWith('<a href="otzaria://open/book/') && l.endsWith('</a>'))} first="${hl.first.length > 120 ? hl.first.substring(0, 120) : hl.first}"');
        }
      }
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));

    // 2: page shape, main text column
    final psTab = await open(pageShape: true);
    {
      final st = psTab.bloc.state;
      _note(
        'page shape state=${st.runtimeType} show=${st is TextBookLoaded ? st.showPageShapeView : null} fixed=${st is TextBookLoaded ? st.showFixedPageView : null} commentatorsLoaded=${st is TextBookLoaded ? st.commentatorsLoaded : null} pageShapeScreens=${find.byType(PageShapeScreen).evaluate().length}',
      );
      if (st is TextBookLoaded && !st.showPageShapeView) {
        psTab.bloc.add(const TogglePageShapeView(true));
        await _pumpFor(tester, const Duration(seconds: 8));
        _note('toggled; pageShapeScreens=${find.byType(PageShapeScreen).evaluate().length}');
      }
    }
    final mainViewer = find.byWidgetPredicate(
      (w) => w is SimpleTextViewer && w.isMainText,
    );
    await _waitUntil(
      tester,
      () => mainViewer.evaluate().isNotEmpty,
      timeout: const Duration(seconds: 30),
    );
    _note(
      'simple viewers=${find.byType(SimpleTextViewer).evaluate().map((e) => '${(e.widget as SimpleTextViewer).bookTitle ?? 'MAIN'}/${(e.widget as SimpleTextViewer).isMainText}').toList()}',
    );
    _note('page shape main viewers=${mainViewer.evaluate().length}');
    if (mainViewer.evaluate().isNotEmpty) {
      await _selectAndOpenMenu(tester, mainViewer, '2_page_shape');
      await _shot(tester, '2_page_shape_link_submenu');
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    exit(0);
  });
}
```
