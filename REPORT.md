DONE

# 7631 — real shots: report button in the floating link preview

## Environment
"Ubuntu 24.04.5 LTS" native (cloud), 4 cores; Flutter 3.50.1; rustc 1.97.0 (2d8144b78 2026-07-07); WPE 2.48.7 SDK + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5 WITH_SIMD=OFF); Xvfb :99 3000x2000 + openbox; LANG=he_IL.UTF-8; GDK_SCALE=2 (window 1280x800, view 2560x1600, dpr 2.0); RUST_BACKTRACE unset.
Library: SeforimLibrary v41-20261126162443 DB (sha256 verified), no search index (indexing toast appears in the AFTER run).
BEFORE = e0293da15 (upstream/dev). AFTER = 713a8922f (fix/link-preview-report-target-7631: f16cfbc40 + 713a8922f on e0293da15). Test file below lived only in a local worktree.

## [SHOTS] log — before
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
env LANG=he_IL.UTF-8 GDK_SCALE=2 platformLocale=he settingsLanguage=null
tour visible: 0
loaded מלכים ב line15 links=[LINKER:בראשית:בראשית, לז, א:null, QUOTATION:ילקוט שמעוני על התורה:ילקוט שמעוני על התורה, תתקנא, י:null, OTHER:מדרש תנאים על ספר דברים:מדרש תנאים על ספר דברים, לג, א, כ:null, OTHER:מחברת מנחם:מחברת מנחם, א,  כד, ז:null, OTHER:מלבי"ם על איוב:מלבי"ם על איוב,  ח, א, יא:null, OTHER:מנורת המאור:מנורת המאור, ד; פרק הענווה, גדולה ענוה,  כח:null, OTHER:ספרי דברים:ספרי דברים, שמב, ו:null, OTHER:עקידת יצחק:עקידת יצחק,  לה, א, ד:null, OTHER:עקידת יצחק:עקידת יצחק,  קג, א, ה:null, OTHER:פירושים והערות מהרב יהושע הרטמן על אור חדש:פירושים והערות מהרב יהושע הרטמן על אור חדש,  ג, ב, טו:null, OTHER:רבנו בחיי:רבנו בחיי, ויקרא,  יג, ה, א:null, OTHER:תקון מדות הנפש:תקון מדות הנפש,  א, ב, ג:null]
smart texts with line 14 anchors: 1
anchor urls: [otzaria://anchor?ref=14_0&range=1]
line rect L44.0 T131.0 R1161.0 B207.0
hover otzaria://anchor?ref=14_0&range=1 -> בראשית, לז, א (LINKER)
preview rect L198.5 T167.0 R602.5 B327.0
report button in preview: 0
pre-shot 1_preview navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 1_preview window=1280x800 view=2560x1600 dpr=2.0
finished
```
## [SHOTS] log — after
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
env LANG=he_IL.UTF-8 GDK_SCALE=2 platformLocale=he settingsLanguage=null
tour visible: 1
loaded מלכים ב line15 links=[LINKER:בראשית:בראשית, לז, א:null, QUOTATION:ילקוט שמעוני על התורה:ילקוט שמעוני על התורה, תתקנא, י:null, OTHER:מדרש תנאים על ספר דברים:מדרש תנאים על ספר דברים, לג, א, כ:null, OTHER:מחברת מנחם:מחברת מנחם, א,  כד, ז:null, OTHER:מלבי"ם על איוב:מלבי"ם על איוב,  ח, א, יא:null, OTHER:מנורת המאור:מנורת המאור, ד; פרק הענווה, גדולה ענוה,  כח:null, OTHER:ספרי דברים:ספרי דברים, שמב, ו:null, OTHER:עקידת יצחק:עקידת יצחק,  לה, א, ד:null, OTHER:עקידת יצחק:עקידת יצחק,  קג, א, ה:null, OTHER:פירושים והערות מהרב יהושע הרטמן על אור חדש:פירושים והערות מהרב יהושע הרטמן על אור חדש,  ג, ב, טו:null, OTHER:רבנו בחיי:רבנו בחיי, ויקרא,  יג, ה, א:null, OTHER:תקון מדות הנפש:תקון מדות הנפש,  א, ב, ג:null]
smart texts with line 14 anchors: 1
anchor urls: [otzaria://anchor?ref=14_0&range=1]
line rect L44.0 T131.0 R1161.0 B207.0
hover otzaria://anchor?ref=14_0&range=1 -> בראשית, לז, א (LINKER)
preview rect L198.5 T167.0 R602.5 B329.0
report button in preview: 1 rect L198.5 T167.0 R220.5 B189.0
pre-shot 1_preview navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
ready 1_preview window=1280x800 view=2560x1600 dpr=2.0
after tap: preview=0 dialogs=1 texts=[הצעת יעד מדויק לקישור, מלכים ב, ההצעה תישלח לצוות אוצריא לבדיקת יעד הקישור. השינוי ייבחן בידי עורך., מקור הקישור, מלכים ב, פרק א, תווית הקישור, בראשית, לז, א, היעד הנוכחי, בראשית, לז, א — בראשית, מ, כג, היעד המדויק המוצע (חובה), ציינו ספר, פרק או סימן ופסקה, או קישור לקטע המדויק, הסבר להצעת היעד (רשות), מה בקישור הנוכחי דורש שינוי?, דואר אלקטרוני לחזרה אליך, name@example.com, יש לציין יעד מדויק מוצע, עד 2000 תווים. אפשר לשמור טיוטה חלקית בכל עת., השלך טיוטה, שמור טיוטה וצא זמנית, שמור לשליחה מאוחרת, שלח ישירות לאוצריא]
pre-shot 2_report_dialog navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=1
ready 2_report_dialog window=1280x800 view=2560x1600 dpr=2.0
finished
```
## watch.log
```
13:15:13 watching /tmp/shots_before
13:18:04 captured 1_preview wid=8388611 size=2560x1600
13:18:05 finished
13:11:39 watching /tmp/shots_after
13:14:18 captured 1_preview wid=8388611 size=2560x1600
13:14:27 captured 2_report_dialog wid=8388611 size=2560x1600
13:14:28 finished
```
## PNGs (qa-shots/7631-real @ 961e2b237)
```
before_1_preview.png 2560x1600
after_1_preview.png 2560x1600
after_2_report_dialog.png 2560x1600
crop_before_1_preview.png 1060x500
crop_after_1_preview.png 1060x500
preview_before_left_after_right.png 2120x500
```
Crop = window px 1060x500+280+230 (logical L140 T115 R670 B365, around preview rect L198.5 T167 R602.5 B329). compare -metric AE: whole window 263752 px differ (includes the indexing toast in AFTER), crop 65498.

## Not as planned
- First build: 'File modified during build' — rerun succeeded. AFTER run had the indexing toast (no index downloaded); BEFORE run did not.

## shots_7631_test.dart
```dart
// Local-only helper for the #7631 screenshots (never committed).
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
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/misc/link_context_menu_entry.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';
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

String _rect(Rect r) =>
    'L${r.left.toStringAsFixed(1)} T${r.top.toStringAsFixed(1)} R${r.right.toStringAsFixed(1)} B${r.bottom.toStringAsFixed(1)}';

void _preShot(WidgetTester tester, String name) {
  int count(String t) => find.text(t).evaluate().length;
  final he = {
    for (final t in ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'])
      t: count(t),
  };
  final idx = [
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').contains('אינדוקס'))
        (e.widget as Text).data,
  ];
  _note(
    'pre-shot $name navRail he=$he indexingTexts=$idx '
    'progressIndicators=${find.byType(LinearProgressIndicator).evaluate().length + find.byType(CircularProgressIndicator).evaluate().length} '
    'snackbars=${find.byType(SnackBar).evaluate().length} dialogs=${find.byType(Dialog).evaluate().length}',
  );
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  _preShot(tester, name);
  final size = await windowManager.getSize();
  final view = tester.view;
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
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

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('7631 link preview report', timeout: Timeout.none, (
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
      'phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath',
    );
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library');
      exit(3);
    }
    _note(
      'env LANG=${Platform.environment['LANG']} GDK_SCALE=${Platform.environment['GDK_SCALE']} '
      'platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${Settings.getValue<String>(SettingsRepository.keySettingsLanguage)}',
    );
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final library = await DataRepository.instance.library;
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
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);

    final book = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == 'מלכים ב',
    );
    final tab = TextBookTab(
      book: book,
      index: 14,
      splitedView: false,
      showPageShapeView: false,
      commentators: const [],
    );
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded);
    await _pumpFor(tester, const Duration(seconds: 6));
    final st = tab.bloc.state as TextBookLoaded;
    final links = st.linksByLine[15] ?? const [];
    _note(
      'loaded ${st.book.title} line15 links=${[for (final l in links) '${l.connectionType}:${l.path2.split('/').last}:${l.heRef}:${l.linkedAnchorStart}']}',
    );

    final texts = find.byType(SmartTextWidget).evaluate().where(
      (e) => (e.widget as SmartTextWidget).text.contains('otzaria://anchor?ref=14_'),
    );
    _note('smart texts with line 14 anchors: ${texts.length}');
    final element = texts.first;
    final widget = element.widget as SmartTextWidget;
    final urls = RegExp(r'href="(otzaria://anchor\?ref=14_[^"]*)"')
        .allMatches(widget.text)
        .map((m) => m.group(1)!.replaceAll('&amp;', '&'))
        .toSet()
        .toList();
    _note('anchor urls: $urls');
    final box = element.renderObject as RenderBox;
    final r = box.localToGlobal(Offset.zero) & box.size;
    _note('line rect ${_rect(r)}');
    LinkHoverPreviewContent? preview;
    for (final url in urls) {
      widget.onAnchorHover!(url, Offset(r.center.dx, r.top + 14));
      await _pumpFor(tester, const Duration(milliseconds: 900));
      final found = find.byType(LinkHoverPreviewContent).evaluate();
      if (found.isEmpty) continue;
      preview = found.first.widget as LinkHoverPreviewContent;
      _note('hover $url -> ${preview.link.heRef} (${preview.link.connectionType})');
      if (preview.link.heRef.contains('בראשית')) break;
    }
    await _pumpFor(tester, const Duration(seconds: 2));
    final panel = find.byType(LinkHoverPreviewContent);
    if (panel.evaluate().isNotEmpty) {
      _note('preview rect ${_rect(tester.getRect(panel))}');
    }
    final report = find.byTooltip('דווח על יעד הקישור');
    _note('report button in preview: ${report.evaluate().length}'
        '${report.evaluate().isEmpty ? '' : ' rect ${_rect(tester.getRect(report.first))}'}');
    await _shot(tester, '1_preview');
    if (report.evaluate().isNotEmpty) {
      await tester.tap(report.first);
      await _pumpFor(tester, const Duration(seconds: 4));
      _note(
        'after tap: preview=${find.byType(LinkHoverPreviewContent).evaluate().length} '
        'dialogs=${find.byType(Dialog).evaluate().length} '
        'texts=${[for (final e in find.descendant(of: find.byType(Dialog), matching: find.byType(Text)).evaluate().take(25)) (e.widget as Text).data]}',
      );
      await _shot(tester, '2_report_dialog');
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
