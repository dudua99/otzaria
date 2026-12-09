DONE

# Real-app screenshots for #6989 (fix/commentary-below-keep-paragraph-6989) — Linux

Real Otzaria Linux desktop binary (`flutter test integration_test/shots_6989_test.dart -d linux`, Xvfb :99 1920x1080 + openbox), window captured by shot_watch.sh (ImageMagick import). No widget-test rendering.

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
arch x86_64 nproc 4
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
rustc 1.97.0 (2d8144b78 2026-07-07)
Ubuntu clang version 14.0.6
WPE runtime SDK 2.48.7 x86_64 in /opt/wpe-sdk + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5, WITH_SIMD=OFF)
NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he; RUST_BACKTRACE unset
```

## Code
- BEFORE = upstream/dev ea86a4da06db67a4069b173c30a8f0d9d0a2db33
- AFTER = fix/commentary-below-keep-paragraph-6989 f45b7b3582495bc68390abca1f1a896c4a3ef5d8 = upstream/dev + 971d4c9e7 (test) + f45b7b358 (fix)
- Library v41-20261126162443 (DB + index, sha256 verified). Window 1280x800, DPR 1.0, light theme, tour skipped, auto-index off.

## State
Book ברכות (תלמוד בבלי) opened at line 40 in the combined view (showSplitView=false = commentators below), default commentators [רש"י על ברכות, תוספות על ברכות]. A mouse tap at the bottom of one paragraph: "mid" = line 43 (top 371 px), "low" = line 46 (top 573 px).

## Result (from the [SHOTS] logs)
| state | BEFORE (dev) | AFTER |
|---|---|---|
| mid, line 43 at 371 | paragraph → 161 (moved −210), card 201–360 | paragraph stays at 371 (moved 0), card 411–570 |
| low, line 46 at 573 | paragraph → 123 (moved −450), card 201–393 | paragraph → 473 (moved −100, only what the card needs), card 551–743 |

## PNGs (qa-shots/6989-real a59ac0aadce9c99ae207e7b5333e2504a424b565)
```
start.png 1280x800
before_opened.png 1280x800
after_opened.png 1280x800
before_opened_low.png 1280x800
after_opened_low.png 1280x800
compare_mid.png 2560x800
compare_low.png 2560x800
```
start.png = the state before the tap (identical in all four runs). compare_* = before | after (+append).

## [SHOTS] log — before
```
phase=before root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
books 8270; "ברכות" candidates=1 topics=[תלמוד בבלי, סדר זרעים]
available=[אבן העוזר על ברכות, בית מאיר על ברכות, בן יהוידע על ברכות, בני יששכר, בניהו על ברכות, גליון הש"ס על ברכות, דברי חמודות על ברכות, הגהות יעב"ץ על ברכות, הלכות קטנות לרי"ף (מנחות), המאור הקטן על ברכות, חברותא על ברכות, חידושי רבי עקיבא איגר על מסכת ברכות] active=[רש"י על ברכות, תוספות על ברכות]
book "ברכות" topics=תלמוד בבלי, סדר זרעים lines=2875 splitView=false pageShape=false active=[רש"י על ברכות, תוספות על ברכות]
visible lines: [39, 40, 41, 42, 43, 44, 45, 46, 47, 48]
candidates=[43@371, 44@413] withLinks=[43, 44] scrollables=5 viewTop=89
before/before tap: line 43 rect=L28 T371 R1177 B409 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
pre-shot start indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready start window=1280x800 dpr=1.0
before/opened: selected={43} line 43 rect=L28 T161 R1177 B199 (moved -210 px) card=L28 T201 R1177 B360 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
pre-shot opened indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready opened window=1280x800 dpr=1.0
finished
```
## watch.log — before
```
19:38:51 watching /tmp/shots_before
19:39:37 captured start wid=8388611 size=1280x800
19:39:45 captured opened wid=8388611 size=1280x800
19:39:46 finished
```

## [SHOTS] log — after
```
phase=after root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
books 8270; "ברכות" candidates=1 topics=[תלמוד בבלי, סדר זרעים]
available=[אבן העוזר על ברכות, בית מאיר על ברכות, בן יהוידע על ברכות, בני יששכר, בניהו על ברכות, גליון הש"ס על ברכות, דברי חמודות על ברכות, הגהות יעב"ץ על ברכות, הלכות קטנות לרי"ף (מנחות), המאור הקטן על ברכות, חברותא על ברכות, חידושי רבי עקיבא איגר על מסכת ברכות] active=[רש"י על ברכות, תוספות על ברכות]
book "ברכות" topics=תלמוד בבלי, סדר זרעים lines=2875 splitView=false pageShape=false active=[רש"י על ברכות, תוספות על ברכות]
visible lines: [39, 40, 41, 42, 43, 44, 45, 46, 47, 48]
candidates=[43@371, 44@413] withLinks=[43, 44] scrollables=5 viewTop=89
after/before tap: line 43 rect=L28 T371 R1177 B409 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
pre-shot start indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready start window=1280x800 dpr=1.0
after/opened: selected={43} line 43 rect=L28 T371 R1177 B409 (moved 0 px) card=L28 T411 R1177 B570 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
pre-shot opened indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready opened window=1280x800 dpr=1.0
finished
```
## watch.log — after
```
19:39:52 watching /tmp/shots_after
19:41:25 captured start wid=8388611 size=1280x800
19:41:33 captured opened wid=8388611 size=1280x800
19:41:34 finished
```

## [SHOTS] log — before_low
```
phase=before root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
books 8270; "ברכות" candidates=1 topics=[תלמוד בבלי, סדר זרעים]
available=[אבן העוזר על ברכות, בית מאיר על ברכות, בן יהוידע על ברכות, בני יששכר, בניהו על ברכות, גליון הש"ס על ברכות, דברי חמודות על ברכות, הגהות יעב"ץ על ברכות, הלכות קטנות לרי"ף (מנחות), המאור הקטן על ברכות, חברותא על ברכות, חידושי רבי עקיבא איגר על מסכת ברכות] active=[רש"י על ברכות, תוספות על ברכות]
book "ברכות" topics=תלמוד בבלי, סדר זרעים lines=2875 splitView=false pageShape=false active=[רש"י על ברכות, תוספות על ברכות]
visible lines: [39, 40, 41, 42, 43, 44, 45, 46, 47, 48]
candidates=[46@573, 47@653] withLinks=[46, 47] scrollables=5 viewTop=89
before/before tap: line 46 rect=L28 T573 R1177 B649 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
pre-shot start_low indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready start_low window=1280x800 dpr=1.0
before/opened: selected={46} line 46 rect=L28 T123 R1177 B199 (moved -450 px) card=L28 T201 R1177 B393 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
pre-shot opened_low indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready opened_low window=1280x800 dpr=1.0
finished
```
## watch.log — before_low
```
19:43:35 watching /tmp/shots_before_low
19:45:09 captured start_low wid=8388611 size=1280x800
19:45:18 captured opened_low wid=8388611 size=1280x800
19:45:19 finished
```

## [SHOTS] log — after_low
```
phase=after root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
books 8270; "ברכות" candidates=1 topics=[תלמוד בבלי, סדר זרעים]
available=[אבן העוזר על ברכות, בית מאיר על ברכות, בן יהוידע על ברכות, בני יששכר, בניהו על ברכות, גליון הש"ס על ברכות, דברי חמודות על ברכות, הגהות יעב"ץ על ברכות, הלכות קטנות לרי"ף (מנחות), המאור הקטן על ברכות, חברותא על ברכות, חידושי רבי עקיבא איגר על מסכת ברכות] active=[רש"י על ברכות, תוספות על ברכות]
book "ברכות" topics=תלמוד בבלי, סדר זרעים lines=2875 splitView=false pageShape=false active=[רש"י על ברכות, תוספות על ברכות]
visible lines: [39, 40, 41, 42, 43, 44, 45, 46, 47, 48]
candidates=[46@573, 47@653] withLinks=[46, 47] scrollables=5 viewTop=89
after/before tap: line 46 rect=L28 T573 R1177 B649 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
pre-shot start_low indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready start_low window=1280x800 dpr=1.0
after/opened: selected={46} line 46 rect=L28 T473 R1177 B549 (moved -100 px) card=L28 T551 R1177 B743 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
pre-shot opened_low indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready opened_low window=1280x800 dpr=1.0
finished
```
## watch.log — after_low
```
19:41:46 watching /tmp/shots_after_low
19:43:22 captured start_low wid=8388611 size=1280x800
19:43:30 captured opened_low wid=8388611 size=1280x800
19:43:31 finished
```

## Notes
- First BEFORE attempt passed commentators ['רש"י'] to the tab (no such commentator title): no card opened; rerun with the book's default commentators. Only the reruns are reported.

## Test file (local only, integration_test/shots_6989_test.dart)
```dart
// Local-only helper for the #6989 screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_6989_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/navigation/nav_rail_column.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _title = 'ברכות';
const _startLine = 40;
const _zone = String.fromEnvironment('ZONE', defaultValue: 'mid');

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

String _r(Rect r) =>
    'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}';

final _letters = RegExp(r'[֐-׿A-Za-z0-9]');

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

/// Hebrew labels of the navigation rail.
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

/// Texts that indicate indexing progress / toasts.
String _noise() {
  final idx = find.textContaining('אינדוקס').evaluate().length;
  final prog = find.byType(LinearProgressIndicator).evaluate().length +
      find.byType(CircularProgressIndicator).evaluate().length;
  final snacks = find.byType(SnackBar).evaluate().length;
  return 'indexingTexts=$idx progressIndicators=$prog snackbars=$snacks '
      'dialogs=${find.byType(Dialog).evaluate().length}';
}


Future<Rect?> _cardRect(String title) async {
  final f = find.byWidgetPredicate(
    (w) => w.key is ValueKey && '${(w.key as ValueKey).value}'.startsWith('commentary_card_'),
  );
  if (f.evaluate().isEmpty) return null;
  return _rectOf(f.evaluate().first);
}

Map<int, Rect> _lineRects(String title) {
  final out = <int, Rect>{};
  final prefix = 'html_${title}_';
  for (final e in find
      .byWidgetPredicate(
        (w) => w.key is ValueKey && '${(w.key as ValueKey).value}'.startsWith(prefix),
      )
      .evaluate()) {
    final r = _rectOf(e);
    if (r == null) continue;
    final k = '${(e.widget.key as ValueKey).value}'.substring(prefix.length);
    final i = int.tryParse(k);
    if (i != null) out[i] = r;
  }
  return out;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('commentators below keep paragraph (#6989) $_phase', timeout: Timeout.none, (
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
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase root=${await AppPaths.getDataRootPath()} lib=$libPath index=${await AppPaths.getIndexPath()}');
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

    final books = library.getAllBooks().whereType<TextBook>().where((b) => b.title == _title).toList();
    _note('books ${library.getAllBooks().length}; "$_title" candidates=${books.length} topics=${books.map((b) => b.topics).toList()}');
    final book = books.firstWhere((b) => b.topics.contains('בבלי'), orElse: () => books.first);
    final tab = TextBookTab(book: book, index: _startLine, splitedView: false);
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded, timeout: const Duration(minutes: 2));
    await _pumpFor(tester, const Duration(seconds: 4));
    var st = tab.bloc.state as TextBookLoaded;
    if (st.showSplitView) {
      tab.bloc.add(const ToggleSplitView(false));
      await _pumpFor(tester, const Duration(seconds: 3));
      st = tab.bloc.state as TextBookLoaded;
    }
    _note('available=${st.availableCommentators.take(12).toList()} active=${st.activeCommentators}');
    final rashi = st.availableCommentators.where((c) => c.startsWith('רש"י')).toList();
    if (rashi.isNotEmpty && !st.activeCommentators.contains(rashi.first)) {
      tab.bloc.add(UpdateCommentators([rashi.first]));
      await _pumpFor(tester, const Duration(seconds: 3));
      st = tab.bloc.state as TextBookLoaded;
    }
    _note('book "${book.title}" topics=${book.topics} lines=${st.content.length} splitView=${st.showSplitView} pageShape=${st.showPageShapeView} active=${st.activeCommentators}');
    await _pumpFor(tester, const Duration(seconds: 3));

    final scroll = find.byType(Scrollable);
    final rects = _lineRects(book.title);
    final viewTop = rects.values.map((r) => r.top).reduce((a, b) => a < b ? a : b);
    _note('visible lines: ${rects.keys.toList()..sort()}');
    // the first line whose top is in the middle third of the window, with Rashi links
    final candidates = rects.entries.where((e) => (_zone == 'low' ? e.value.top > 560 && e.value.top < 700 : e.value.top > 280 && e.value.top < 420) && e.value.height < 150).toList()
      ..sort((a, b) => a.value.top.compareTo(b.value.top));
    final withLinks = candidates.where((e) => (st.linksByLine[e.key] ?? const []).isNotEmpty).toList();
    _note('candidates=${candidates.map((e) => '${e.key}@${e.value.top.round()}').toList()} withLinks=${withLinks.map((e) => e.key).toList()} scrollables=${scroll.evaluate().length} viewTop=${viewTop.round()}');
    final target = (withLinks.isNotEmpty ? withLinks : candidates).first;
    _note('$_phase/before tap: line ${target.key} rect=${_r(target.value)} ${_noise()}');

    Future<void> shot(String name) async {
      await _pumpFor(tester, const Duration(seconds: 3));
      final size = await windowManager.getSize();
      _note('pre-shot $name ${_noise()} nav=${_navLabels()}');
      _note('ready $name window=${size.width.round()}x${size.height.round()} dpr=${tester.view.devicePixelRatio}');
      File('$_dir/ready_$name.txt').writeAsStringSync(name);
      await _waitUntil(tester, () => File('$_dir/done_$name.txt').existsSync(), timeout: const Duration(seconds: 90));
    }

    await shot(_zone == 'low' ? 'start_low' : 'start');
    await tester.tapAt(target.value.bottomCenter - const Offset(0, 8), kind: PointerDeviceKind.mouse);
    await _pumpFor(tester, const Duration(seconds: 5));
    st = tab.bloc.state as TextBookLoaded;
    final after = _lineRects(book.title)[target.key];
    final card = await _cardRect(book.title);
    _note('$_phase/opened: selected=${st.selectedIndices} line ${target.key} rect=${after == null ? '-' : _r(after)} '
        '(moved ${after == null ? '-' : (after.top - target.value.top).round()} px) card=${card == null ? '-' : _r(card)} ${_noise()}');
    await shot(_zone == 'low' ? 'opened_low' : 'opened');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
