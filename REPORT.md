DONE

# 7384sh — real-app shots for 7384s15 (fix/page-shape-link-target-report-7384 @ 02eea9274f)

- Ubuntu 24.04 native (cloud), 4 CPU, Flutter 3.50.1, rustc 1.100.1 (20ddd0171 2026-11-25), WPE 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (SHOTS.md recipe). New: the libjpeg-turbo archive URL (archive/refs/tags) is 403; the release asset URL github.com/libjpeg-turbo/libjpeg-turbo/releases/download/2.1.5/libjpeg-turbo-2.1.5.tar.gz works.
- Xvfb :99 1920x1080 + openbox, LANG=he_IL.UTF-8; window 1536x864, DPR 1; Noto Sans Hebrew
- BEFORE upstream/dev 7ebeda0f25c1033acf315e418bab87676ed42c2d; AFTER local shots-after 88e9e7bb53f6121756e59660ecaeb6851ad2417d = eb82a06ca + 02eea9274 cherry-picked cleanly on the same dev
- Library v41-20261126162443 (sha256 of parts and archive verified), no search index (auto index off; no indexing toast in either phase)
- Shots: qa-shots/7384-real @ a014f33124270a26b46dddd9848dd63b61796d54
- Right-click = real mouse secondary-button gesture (tester.createGesture kind mouse, kSecondaryMouseButton) at the 'יום אחד' line of the Rashi column (Rashi line 17, linked from the book by a dependent-text link).
- Not as planned: first runs did not find the line text (columns render text without RichText widgets) → read RenderParagraph text instead; nav-rail log switched to Text lookup. No app code changed.

## before log
```
paths lib=/root/.local/share/otzaria/books
book: בראשית cat=תנ״ך, תורה
rashi=רש"י על בראשית
stored=null
viewers=[רש"י על בראשית/false, MAIN/true, רמב"ן על בראשית/false, תרגום אונקלוס על בראשית/false]
page shape screens=1
links=21266 linkedRashiLines=296
rashiViewer rect=Rect.fromLTRB(1199.5, 96.0, 1437.0, 637.0) lines=3141
regions=5 linkedSample=[5, 6, 7, 9, 10, 11, 12, 13, 15, 17, 19, 20, 22, 23, 25, 27, 29, 31, 32, 33]
cand rect=Rect.fromLTRB(1211.5, 24.3, 1413.0, 244.3) raw="וירא אלהים את האור כי טוב ויבדל. אַף בָּזֶה אָנוּ "
cand rect=Rect.fromLTRB(1211.5, 244.3, 1413.0, 276.3) raw="פסוק ה"
cand rect=Rect.fromLTRB(1211.5, 276.3, 1413.0, 448.3) raw="יום אחד. לְפִי סֵדֶר לְשׁוֹן הַפָּרָשָׁה הָיָה לוֹ"
region rect=Rect.fromLTRB(1211.5, 276.3, 1413.0, 448.3) text="יום אחד לפי סדר לשון הפרשה היה לו לכתב י" linkedLine=[17]
ready 1_page_shape window=1536x864 progress=0 indexText=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
menu at=Offset(1312.3, 288.3) texts(from error report)=[דווח על טעות בספר, העתק את כל הפסקה]
linkTargetEntry=0
ready 2_commentary_menu window=1536x864 progress=0 indexText=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
finished

07:15:54 watching /tmp/shots_before
07:16:43 captured 1_page_shape wid=8388611 size=1536x864
07:16:48 captured 2_commentary_menu wid=8388611 size=1536x864
07:16:49 finished
```
## after log
```
paths lib=/root/.local/share/otzaria/books
book: בראשית cat=תנ״ך, תורה
rashi=רש"י על בראשית
stored=null
viewers=[רש"י על בראשית/false, MAIN/true, רמב"ן על בראשית/false, תרגום אונקלוס על בראשית/false]
page shape screens=1
links=21266 linkedRashiLines=296
rashiViewer rect=Rect.fromLTRB(1199.5, 96.0, 1437.0, 637.0) lines=3141
regions=5 linkedSample=[5, 6, 7, 9, 10, 11, 12, 13, 15, 17, 19, 20, 22, 23, 25, 27, 29, 31, 32, 33]
cand rect=Rect.fromLTRB(1211.5, 24.3, 1413.0, 244.3) raw="וירא אלהים את האור כי טוב ויבדל. אַף בָּזֶה אָנוּ "
cand rect=Rect.fromLTRB(1211.5, 244.3, 1413.0, 276.3) raw="פסוק ה"
cand rect=Rect.fromLTRB(1211.5, 276.3, 1413.0, 448.3) raw="יום אחד. לְפִי סֵדֶר לְשׁוֹן הַפָּרָשָׁה הָיָה לוֹ"
region rect=Rect.fromLTRB(1211.5, 276.3, 1413.0, 448.3) text="יום אחד לפי סדר לשון הפרשה היה לו לכתב י" linkedLine=[17]
ready 1_page_shape window=1536x864 progress=0 indexText=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
menu at=Offset(1312.3, 288.3) texts(from error report)=[דווח על טעות בספר, דווח על יעד הקישור, העתק את כל הפסקה]
linkTargetEntry=1
ready 2_commentary_menu window=1536x864 progress=0 indexText=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
finished

07:16:57 watching /tmp/shots_after
07:18:49 captured 1_page_shape wid=8388611 size=1536x864
07:18:55 captured 2_commentary_menu wid=8388611 size=1536x864
07:18:55 finished
```
## pixel / OCR checks
```
before_1_page_shape vs after_1_page_shape: AE=0 (identical)
OCR crop before: 'דוח על טעות בספר' / 'העתק את כל הפסקה'
OCR crop after: 'דוח על טעות בספר' / 'דווח על יעד הקישור' / 'העתק את כל הפסקה'
```
## PNGs
```
after_1_page_shape.png 1536x864
after_2_commentary_menu.png 1536x864
before_1_page_shape.png 1536x864
before_2_commentary_menu.png 1536x864
crop_after_commentary_menu.png 360x430
crop_before_commentary_menu.png 360x430
menu_before_left_after_right.png 720x430
```
## shots_7384_test.dart (local only)
```dart
// Local-only real-app shots for #7384 (never committed).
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
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/link_types.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/page_shape/page_shape_screen.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';
import 'package:otzaria/text_book/view/page_shape/utils/page_shape_settings_manager.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/utils/text/text_manipulation.dart' as utils;
import 'package:otzaria/widgets/misc/app_context_menu.dart';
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

List<String> _allTexts(Finder scope) {
  final out = <String>[];
  for (final e
      in find
          .descendant(of: scope, matching: find.byType(Text))
          .evaluate()) {
    final w = e.widget as Text;
    final s = w.data ?? w.textSpan?.toPlainText() ?? '';
    if (s.trim().isEmpty) continue;
    out.add(s.length > 60 ? '${s.substring(0, 60)}…' : s);
  }
  return out;
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  final size = await windowManager.getSize();
  final busy =
      find.byType(CircularProgressIndicator).evaluate().length +
      find.byType(LinearProgressIndicator).evaluate().length;
  final idx = find.textContaining('אינדוקס').evaluate().length;
  final snacks = find.byType(SnackBar).evaluate().length;
  final rail = [
    for (final l in ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות',
        'Library', 'Settings'])
      if (find.text(l).evaluate().isNotEmpty) l,
  ];
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'progress=$busy indexText=$idx snackbars=$snacks rail=$rail',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

String _norm(String s) => utils
    .removeVolwels(s.replaceAll(RegExp(r'<[^>]*>'), ''))
    .replaceAll(RegExp(r'[^א-ת ]'), '')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();

String _paraText(RenderObject root) {
  final out = <String>[];
  void visit(RenderObject o) {
    if (o is RenderParagraph) out.add(o.text.toPlainText());
    o.visitChildren(visit);
  }

  visit(root);
  return out.join(' ');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('page shape commentary menu (#7384)', timeout: Timeout.none, (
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
      _note('ABORT: wrong library path');
      exit(3);
    }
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
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1536, 864));
    await windowManager.setPosition(Offset.zero);
    final books = library.getAllBooks();
    final bereshit = books.whereType<TextBook>().firstWhere(
      (b) => b.title == 'בראשית',
    );
    _note('book: ${bereshit.title} cat=${bereshit.categoryPath}');

    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    Future<TextBookTab> open() async {
      final tab = TextBookTab(
        book: bereshit,
        index: 3,
        commentators: const [],
        splitedView: false,
        showPageShapeView: true,
      );
      tabs.add(AddTab(tab));
      for (var i = 0; i < 60; i++) {
        await _pumpFor(tester, const Duration(seconds: 1));
        final s = tab.bloc.state;
        if (s is TextBookLoaded && s.commentatorsLoaded) break;
      }
      await _pumpFor(tester, const Duration(seconds: 5));
      return tab;
    }

    var tab = await open();
    var st = tab.bloc.state as TextBookLoaded;
    final rashi = st.availableCommentators.firstWhere(
      (c) => c.startsWith('רש"י') || c.startsWith('רש״י'),
    );
    _note('rashi=$rashi');
    final cfg = PageShapeSettingsManager.loadConfiguration(
      st.book.title,
      heCategories: st.book.heCategories,
    );
    _note('stored=$cfg');
    Iterable<SimpleTextViewer> viewers() => find
        .byType(SimpleTextViewer)
        .evaluate()
        .map((e) => e.widget as SimpleTextViewer);
    _note(
      'viewers=${viewers().map((v) => '${v.bookTitle ?? 'MAIN'}/${v.isMainText}').toList()}',
    );
    if (!viewers().any((v) => v.bookTitle == rashi)) {
      await PageShapeSettingsManager.saveConfiguration(st.book.title, {
        'left': null,
        'right': rashi,
        'bottom': null,
        'bottomRight': null,
      });
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      tab = await open();
      st = tab.bloc.state as TextBookLoaded;
      _note(
        'reopened viewers=${viewers().map((v) => '${v.bookTitle ?? 'MAIN'}/${v.isMainText}').toList()}',
      );
    }
    _note('page shape screens=${find.byType(PageShapeScreen).evaluate().length}');

    // Rashi lines the book links to (same filter as _refreshRelevantLinks).
    final linked = <int>{};
    for (final l in st.links) {
      if (LinkTypes.isDependentTextLink(l.connectionType) &&
          utils.getTitleFromPath(l.path2) == rashi) {
        for (var i = l.index2; i <= (l.index2End ?? l.index2); i++) {
          linked.add(i);
        }
      }
    }
    _note('links=${st.links.length} linkedRashiLines=${linked.length}');

    final rashiViewer = find.byWidgetPredicate(
      (w) => w is SimpleTextViewer && w.bookTitle == rashi,
    );
    final content = (tester.widget(rashiViewer.first) as SimpleTextViewer)
        .content;
    final linkedNorm = {
      for (final i in linked)
        if (i - 1 < content.length) i: _norm(content[i - 1]),
    };
    final viewerRect = tester.getRect(rashiViewer.first);
    _note('rashiViewer rect=$viewerRect lines=${content.length}');
    final regions = find.descendant(
      of: rashiViewer.first,
      matching: find.byType(AppContextMenuRegion),
    );
    Offset? target;
    _note('regions=${regions.evaluate().length} linkedSample=${(linked.toList()..sort()).take(20).toList()}');
    for (final e in regions.evaluate()) {
      final box = e.renderObject as RenderBox?;
      if (box == null || !box.hasSize) continue;
      final r = box.localToGlobal(Offset.zero) & box.size;
      final raw = _paraText(box);
      _note('cand rect=$r raw="${raw.length > 50 ? raw.substring(0, 50) : raw}"');
      if (r.top < viewerRect.top + 4 || r.bottom > viewerRect.bottom - 4) {
        continue;
      }
      final text = raw;
      final n = _norm(text);
      if (n.length < 12) continue;
      final head = n.substring(0, 12);
      final match = linkedNorm.entries.where((m) => m.value.contains(head));
      _note('region rect=$r text="${n.length > 40 ? n.substring(0, 40) : n}" linkedLine=${match.map((m) => m.key).toList()}');
      if (match.isNotEmpty) {
        target = Offset(r.center.dx, r.top + 12);
        break;
      }
    }
    if (target == null) {
      _note('ABORT: no linked Rashi line on screen');
      File('$_dir/finished.txt').writeAsStringSync('fail');
      exit(4);
    }
    await _shot(tester, '1_page_shape');

    final g = await tester.createGesture(
      kind: PointerDeviceKind.mouse,
      buttons: kSecondaryMouseButton,
    );
    await g.addPointer(location: target);
    await g.down(target);
    await tester.pump(const Duration(milliseconds: 50));
    await g.up();
    await _pumpFor(tester, const Duration(seconds: 2));
    final all = _allTexts(find.byType(Overlay).first);
    final i = all.indexOf('דווח על טעות בספר');
    _note('menu at=$target texts(from error report)=${i < 0 ? all.where((t) => t.length < 40).toList() : all.sublist(i, (i + 6).clamp(0, all.length))}');
    _note('linkTargetEntry=${find.text('דווח על יעד הקישור').evaluate().length}');
    await _shot(tester, '2_commentary_menu');

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
