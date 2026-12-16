# 7131r — שחזור באפליקציה האמיתית (לא שוחזר)

- upstream/dev 161265224cc22a5cebbee951a316c2c9efdc8552, ספרייה v43-20261212161059 (אין sha256 פומבי נגיש; מחושב: part-000 6c92da2a…, part-001 4dc17b5c…, db.zst a571e895…), Flutter 3.50.1, Linux/Xvfb, חלון 1280x900, he_IL, מקלדת X ‏il.
- הספר: קצות החושן על שולחן ערוך חושן משפט (id 3862, ‏3766 שורות). השורה הארוכה ביותר: 542, ‏18,620 תווים (HTML), charCount 18,613.
- שאילתות: q1='למאן דאמר' (64 שורות), q2='אפילו הכי' (82 שורות). שתיהן בשורות 6, 18 ו-542. q1 בלבד ב-3239, q2 ב-3481.

## log k3
```
paths lib=/root/.local/share/otzaria/books
opened: searchText="" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=null visible=0..6
opened: body={}
opened: list={}
search view=1
A1 top q1: searchText="למאן דאמר" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=64 visible=0..6
A1 top q1: body={hit:למאן: 1, hit:דאמר: 1}
A1 top q1: list={hit:למאן דאמר: 3}
ready a1_top_q1 window=1280x900
A2 top q2: searchText="אפילו הכי" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=82 visible=0..6
A2 top q2: body={hit:אפילו: 1, hit:הכי: 1}
A2 top q2: list={hit:אפילו הכי: 4}
ready a2_top_q2 window=1280x900
B1 line542 q2: searchText="אפילו הכי" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=82 visible=542..542
B1 line542 q2: body={hit:אפילו: 2, hit:הכי: 2}
B1 line542 q2: list={hit:אפילו הכי: 4}
B2 line542 q1: searchText="למאן דאמר" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=64 visible=542..542
B2 line542 q1: body={hit:למאן: 2, hit:דאמר: 2}
B2 line542 q1: list={hit:למאן דאמר: 4}
ready b2_long_q1 window=1280x900
C1 line3480 q1: searchText="למאן דאמר" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=64 visible=3480..3483
C1 line3480 q1: body={}
C1 line3480 q1: list={hit:למאן דאמר: 4}
C2 line3480 q2: searchText="אפילו הכי" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=82 visible=3480..3483
C2 line3480 q2: body={hit:אפילו: 1, hit:הכי: 1}
C2 line3480 q2: list={hit:אפילו הכי: 4}
ready c2_far_q2 window=1280x900
C3 line3239 q2 (q1-only line): searchText="אפילו הכי" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=82 visible=3239..3239
C3 line3239 q2 (q1-only line): body={}
C3 line3239 q2 (q1-only line): list={hit:אפילו הכי: 4}
D1 back top q2: searchText="אפילו הכי" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=82 visible=0..6
D1 back top q2: body={hit:אפילו: 1, hit:הכי: 1}
D1 back top q2: list={hit:אפילו הכי: 4}
D2 back top q1: searchText="למאן דאמר" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=64 visible=0..6
D2 back top q1: body={hit:למאן: 1, hit:דאמר: 1}
D2 back top q1: list={hit:למאן דאמר: 4}
E1 q1 after Enter: searchText="למאן דאמר" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=64 visible=26..26
E1 q1 after Enter: body={hit:למאן: 3, hit:דאמר: 3}
E1 q1 after Enter: list={hit:למאן דאמר: 4}
E2 q1 after 2nd Enter key: searchText="למאן דאמר" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=64 visible=26..26
E2 q1 after 2nd Enter key: body={hit:למאן: 3, hit:דאמר: 3}
E2 q1 after 2nd Enter key: list={hit:למאן דאמר: 4}
ready e2_q1_current window=1280x900
E3 typed q2: searchText="אפילו הכי" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=82 visible=26..26
E3 typed q2: body={hit:אפילו: 4, hit:הכי: 4}
E3 typed q2: list={hit:אפילו הכי: 5}
ready e3_q2 window=1280x900
E4 q2 after Enter key: searchText="אפילו הכי" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=82 visible=26..26
E4 q2 after Enter key: body={hit:אפילו: 4, hit:הכי: 4}
E4 q2 after Enter key: list={hit:אפילו הכי: 5}
F result items with q1=4
F1 q1 after result tap: searchText="למאן דאמר" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=64 visible=26..26
F1 q1 after result tap: body={hit:למאן: 3, hit:דאמר: 3}
F1 q1 after result tap: list={hit:למאן דאמר: 4}
ready f1_q1_tapped window=1280x900
F2 typed q2: searchText="למאן דאמר" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=64 visible=26..26
F2 typed q2: body={hit:למאן: 3, hit:דאמר: 3}
F2 typed q2: list={hit:למאן דאמר: 4}
ready f2_q2 window=1280x900
G1 long-only a: searchText="למאן דאמר" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=64 visible=26..26
G1 long-only a: body={hit:למאן: 3, hit:דאמר: 3}
G1 long-only a: list={hit:למאן דאמר: 4}
G2 long-only a at 542: searchText="למאן דאמר" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=64 visible=542..542
G2 long-only a at 542: body={hit:למאן: 2, hit:דאמר: 2}
G2 long-only a at 542: list={hit:למאן דאמר: 4}
G3 long-only b at 542: searchText="למאן דאמר" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=64 visible=542..542
G3 long-only b at 542: body={hit:למאן: 2, hit:דאמר: 2}
G3 long-only b at 542: list={hit:למאן דאמר: 4}
ready g3_long_only_b window=1280x900
finished
```
## log k6
```
paths lib=/root/.local/share/otzaria/books
opened: searchText="" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=null visible=0..6
opened: body={}
opened: list={}
search view=1
X1: field text="למאן דאמר" focus=true primaryFocus=Focus
X1 xtype q1: searchText="למאן דאמר" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=64 visible=0..6
X1 xtype q1: body={hit:למאן: 1, hit:דאמר: 1}
X1 xtype q1: list={hit:למאן דאמר: 3}
X2: field text="אפילו הכי" focus=true primaryFocus=Focus
X2 xtype q2: searchText="אפילו הכי" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=82 visible=0..6
X2 xtype q2: body={hit:אפילו: 1, hit:הכי: 1}
X2 xtype q2: list={hit:אפילו הכי: 4}
X3 xtype q1: searchText="למאן דאמר" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=64 visible=0..6
X3 xtype q1: body={hit:למאן: 1, hit:דאמר: 1}
X3 xtype q1: list={hit:למאן דאמר: 3}
X3 result items with q1=3
X4: field text="למאן דאמר" focus=false primaryFocus=navPanelContent
X4 after real result click: searchText="למאן דאמר" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=64 visible=14..14
X4 after real result click: body={hit:למאן: 1, hit:דאמר: 1}
X4 after real result click: list={hit:למאן דאמר: 3}
ready x4_clicked window=1280x900
X5: field text="אפילו הכי" focus=true primaryFocus=Focus
X5 xtype q2 after result click: searchText="אפילו הכי" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=82 visible=14..14
X5 xtype q2 after result click: body={}
X5 xtype q2 after result click: list={hit:אפילו הכי: 5}
ready x5_q2_after_click window=1280x900
R1 q1 + Return: searchText="למאן דאמר" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=64 visible=24..24
R1 q1 + Return: body={hit:למאן: 3, hit:דאמר: 3}
R1 q1 + Return: list={hit:למאן דאמר: 4}
R2 q1 + Return x2: searchText="למאן דאמר" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=64 visible=24..24
R2 q1 + Return x2: body={hit:למאן: 3, hit:דאמר: 3}
R2 q1 + Return x2: list={hit:למאן דאמר: 4}
R3 after result click: searchText="למאן דאמר" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=64 visible=24..24
R3 after result click: body={hit:למאן: 3, hit:דאמר: 3}
R3 after result click: list={hit:למאן דאמר: 4}
R4: field text="אפילו הכי" focus=true primaryFocus=Focus
R4 xtype q2: searchText="אפילו הכי" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=82 visible=24..24
R4 xtype q2: body={}
R4 xtype q2: list={hit:אפילו הכי: 5}
R5 q2 + Return: searchText="אפילו הכי" mode=SearchMode.exact wholeWord=false origin=InBookSearchOrigin.inBook removeNikud=true partial=true resultLines=82 visible=26..26
R5 q2 + Return: body={hit:אפילו: 4, hit:הכי: 4}
R5 q2 + Return: list={hit:אפילו הכי: 5}
ready r5_q2_return window=1280x900
finished
13:28:25 req 1 typed 'למאן דאמר' at 1055,172
13:28:33 req 2 typed 'אפילו הכי' at 1055,172
13:28:41 req 3 typed 'למאן דאמר' at 1055,172
13:28:46 clicked 1049,830
13:28:58 req 4 typed 'אפילו הכי' at 1055,172
13:29:09 req 5 typed 'למאן דאמר' at 1055,172
13:29:14 Return 1
13:29:17 Return 2
13:29:21 clicked 1049,615
13:29:29 req 6 typed 'אפילו הכי' at 1055,172
13:29:34 Return 3
```
## shots_7131_test.dart (גרסת k6; גרסת k3 כללה את תרחישים A–G במקום X/R)
```dart

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/text_book_search_screen.dart';
import 'package:otzaria/text_display/models/text_display_slot.dart';
import 'package:otzaria/text_display/models/text_display_profile.dart';
import 'package:window_manager/window_manager.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:flutter/rendering.dart';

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
  await _waitUntil(tester, () => done.existsSync(),
      timeout: const Duration(seconds: 90));
}

const _q1 = 'למאן דאמר';
const _q2 = 'אפילו הכי';

/// הטקסטים המודגשים: hit = צבע error, cur = רקע (התוצאה הנוכחית).
/// [inList] — רק ברשימת התוצאות; אחרת רק בגוף הספר.
Map<String, int> _highlights(WidgetTester tester, {bool inList = false}) {
  final view = find.byType(TextBookSearchView);
  if (view.evaluate().isEmpty) return const {};
  final listObjs = <RenderObject>{};
  for (final e in find
      .descendant(of: view, matching: find.byWidgetPredicate((w) => w is RichText))
      .evaluate()) {
    final r = e.renderObject;
    if (r != null) listObjs.add(r);
  }
  final err = Theme.of(tester.element(view)).colorScheme.error;
  final counts = <String, int>{};
  for (final e in find.byWidgetPredicate((w) => w is RichText).evaluate()) {
    final r = e.renderObject;
    if (r is! RenderParagraph || !r.attached) continue;
    if (listObjs.contains(r) != inList) continue;
    final buf = StringBuffer();
    var kind = '';
    void flush() {
      final t = buf.toString().trim();
      if (t.isNotEmpty) counts['$kind:$t'] = (counts['$kind:$t'] ?? 0) + 1;
      buf.clear();
      kind = '';
    }
    r.text.visitChildren((span) {
      if (span is TextSpan && span.text != null && span.text!.isNotEmpty) {
        final st = span.style;
        final k = (st?.backgroundColor != null || st?.background != null)
            ? 'cur'
            : (st?.color == err ? 'hit' : '');
        if (k.isEmpty) {
          flush();
        } else {
          if (kind.isNotEmpty && kind != k) flush();
          kind = k;
          buf.write(span.text);
        }
      }
      return true;
    });
    flush();
  }
  return counts;
}

void _log(WidgetTester tester, TextBookTab tab, String step) {
  final s = tab.bloc.state;
  if (s is TextBookLoaded) {
    _note('$step: searchText="${s.searchText}" mode=${s.searchMode} wholeWord=${s.searchWholeWord} '
        'origin=${s.searchOrigin} removeNikud=${s.removeNikud} partial=${s.loadedLineFlags != null} '
        'resultLines=${s.searchResultLines?.length} visible=${s.visibleIndices.isEmpty ? '[]' : '${s.visibleIndices.first}..${s.visibleIndices.last}'}');
  }
  _note('$step: body=${_highlights(tester)}');
  _note('$step: list=${_highlights(tester, inList: true)}');
}

Future<void> _type(WidgetTester tester, Finder field, String text) async {
  // הקלדה הדרגתית כמו משתמש: מחיקה ואז תו אחר תו.
  await tester.enterText(field, '');
  await tester.pump(const Duration(milliseconds: 150));
  for (var i = 1; i <= text.length; i++) {
    await tester.enterText(field, text.substring(0, i));
    await tester.pump(const Duration(milliseconds: 120));
  }
  await _pumpFor(tester, const Duration(seconds: 4));
}


var _xn = 0;

/// הקלדה אמיתית ב-X (xdotool): לחיצה על השדה, בחירת הכל, מחיקה והקלדה.
Future<void> _xtype(WidgetTester tester, Finder field, String text) async {
  final c = tester.getCenter(field);
  _xn++;
  File('$_dir/xreq_$_xn.txt').writeAsStringSync('${c.dx.round()} ${c.dy.round()} $text');
  await _waitUntil(tester, () => File('$_dir/xdone_$_xn.txt').existsSync(),
      timeout: const Duration(seconds: 60));
  await _pumpFor(tester, const Duration(seconds: 4));
}

void _fieldState(WidgetTester tester, Finder field, String step) {
  final tf = tester.widget<TextField>(field);
  final et = tester.state<EditableTextState>(
      find.descendant(of: field, matching: find.byType(EditableText)));
  _note('$step: field text="${tf.controller?.text}" focus=${et.widget.focusNode.hasFocus} '
      'primaryFocus=${FocusManager.instance.primaryFocus?.debugLabel ?? FocusManager.instance.primaryFocus?.context?.widget.runtimeType}');
}

var _kn = 0;
Future<void> _xreturn(WidgetTester tester) async {
  _kn++;
  File('$_dir/xkey_$_kn.txt').writeAsStringSync('Return');
  await _waitUntil(tester, () => File('$_dir/xkey_done_$_kn.txt').existsSync(),
      timeout: const Duration(seconds: 30));
  await _pumpFor(tester, const Duration(seconds: 3));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('in-book search highlights (#7131)', timeout: Timeout.none,
      (tester) async {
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
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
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
    tabs.add(CloseAllTabs());
    await windowManager.setSize(const Size(1280, 900));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    final book = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == 'קצות החושן על שולחן ערוך חושן משפט',
    );
    final tab = TextBookTab(book: book, index: 0, commentators: const []);
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded);
    await _pumpFor(tester, const Duration(seconds: 6));
    final loaded = tab.bloc.state as TextBookLoaded;
    if (!loaded.removeNikud) {
      tab.bloc.add(const ApplyDisplayPatch(
        target: TextTarget.body,
        patch: TextDisplayPatch(nikud: MarkVisibility.hide),
      ));
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    _log(tester, tab, 'opened');

    // Ctrl+F מתוך גוף הספר.
    await tester.tapAt(const Offset(900, 500));
    await _pumpFor(tester, const Duration(seconds: 1));
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await _pumpFor(tester, const Duration(seconds: 3));
    final view = find.byType(TextBookSearchView);
    _note('search view=${view.evaluate().length}');
    final field = find.descendant(of: view, matching: find.byType(TextField)).first;

    binding.shouldPropagateDevicePointerEvents = true;
    // X1: הקלדה אמיתית, ואז חיפוש אחר.
    await _xtype(tester, field, _q1);
    _fieldState(tester, field, 'X1');
    _log(tester, tab, 'X1 xtype q1');
    await _xtype(tester, field, _q2);
    _fieldState(tester, field, 'X2');
    _log(tester, tab, 'X2 xtype q2');

    // X3: חזרה ל-q1, לחיצה אמיתית על תוצאה ברשימה, ואז הקלדה של q2.
    await _xtype(tester, field, _q1);
    _log(tester, tab, 'X3 xtype q1');
    final items = find.descendant(
      of: find.byType(TextBookSearchView),
      matching: find.byWidgetPredicate(
        (w) => w is RichText && w.text.toPlainText().contains('דאמר'),
      ),
    );
    _note('X3 result items with q1=${items.evaluate().length}');
    final at = tester.getCenter(items.at(2));
    File('$_dir/xclick.txt').writeAsStringSync('${at.dx.round()} ${at.dy.round()}');
    await _waitUntil(tester, () => File('$_dir/xclick_done.txt').existsSync(),
        timeout: const Duration(seconds: 30));
    await _pumpFor(tester, const Duration(seconds: 4));
    _fieldState(tester, field, 'X4');
    _log(tester, tab, 'X4 after real result click');
    await _shot(tester, 'x4_clicked');
    await _xtype(tester, field, _q2);
    _fieldState(tester, field, 'X5');
    _log(tester, tab, 'X5 xtype q2 after result click');
    await _shot(tester, 'x5_q2_after_click');

    // R: הקלדה, Enter אמיתי (פעמיים), לחיצה על תוצאה, הקלדה אחרת, Enter.
    await _xtype(tester, field, _q1);
    await _xreturn(tester);
    _log(tester, tab, 'R1 q1 + Return');
    await _xreturn(tester);
    _log(tester, tab, 'R2 q1 + Return x2');
    final at2 = tester.getCenter(items.at(1));
    File('$_dir/xclick.txt').deleteSync();
    File('$_dir/xclick_done.txt').deleteSync();
    File('$_dir/xclick.txt').writeAsStringSync('${at2.dx.round()} ${at2.dy.round()}');
    await _waitUntil(tester, () => File('$_dir/xclick_done.txt').existsSync(),
        timeout: const Duration(seconds: 30));
    await _pumpFor(tester, const Duration(seconds: 4));
    _log(tester, tab, 'R3 after result click');
    await _xtype(tester, field, _q2);
    _fieldState(tester, field, 'R4');
    _log(tester, tab, 'R4 xtype q2');
    await _xreturn(tester);
    _log(tester, tab, 'R5 q2 + Return');
    await _shot(tester, 'r5_q2_return');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
## xtype_driver.sh
```bash
#!/bin/bash
# loop: xreq_<n>.txt = "x y text" (window coords) -> click field, select all, type text -> xdone_<n>.txt
D=$1; export DISPLAY=:99
n=1
while [ ! -f $D/finished.txt ]; do
  if [ -f $D/xreq_$n.txt ]; then
    read x y text < $D/xreq_$n.txt
    xdotool mousemove $x $y click 1; sleep 0.4
    xdotool key End; sleep 0.1
    for i in $(seq 1 25); do xdotool key BackSpace; sleep 0.03; done; sleep 0.3
    xdotool type --delay 120 "$text"; sleep 0.5
    echo "$(date -u +%T) req $n typed '$text' at $x,$y" >> $D/xtype.log
    : > $D/xdone_$n.txt; n=$((n+1))
  fi
  if [ -f $D/xclick.txt ] && [ ! -f $D/xclick_done.txt ]; then
    read x y < $D/xclick.txt
    xdotool mousemove $x $y click 1; sleep 0.3
    echo "$(date -u +%T) clicked $x,$y" >> $D/xtype.log
    : > $D/xclick_done.txt
  fi
  for k in 1 2 3; do
    if [ -f $D/xkey_$k.txt ] && [ ! -f $D/xkey_done_$k.txt ]; then
      xdotool key Return; sleep 0.3
      echo "$(date -u +%T) Return $k" >> $D/xtype.log
      : > $D/xkey_done_$k.txt
    fi
  done
  sleep 0.3
done
```
