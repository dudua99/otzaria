DONE

# heads8496 (#8496) real-app shots
- env: Ubuntu 24.04.5 LTS native, x86_64, nproc 4; Flutter 3.50.1; WPE SDK 2.48.7 + lunar libs per SHOTS.md; Xvfb 1920x1080, openbox, LANG=he_IL.UTF-8
- library: SeforimLibrary v44-20261218123905 (part sha256 checked: 896855774120baf6…, dfbd9a0eb8bec6d4…)
- BEFORE: upstream/dev bcaafd11b. AFTER: bcaafd11b + 4d4612c55 + 127d622aa (same tree as fix/heading-under-section-heading-8496 @ 76c9fed72 except the place of the constructor parameter)
- window 1280x800, DPR 1, default font size 25
- PNGs: qa-shots/heads8496-real @ d54d664b0

## BEFORE log
```
lib=/root/.local/share/otzaria/books
regular loaded: split=true shape=false fontSize=25.0
rail [ספרייה=1, חיפוש=1, הגדרות=1] indexing=0
regular short paragraphs: {שמות, פרשת שמות, ראשון, פרק א}
regular rects:
  שמות: top=114.0 bottom=185.0 h=71.0 x=44..1161 font-box=113.8..185.0
  פרשת שמות: top=195.0 bottom=242.0 h=47.0 x=44..1161 font-box=195.1..242.0
  ראשון: top=242.0 bottom=273.0 h=31.0 x=44..1161 font-box=241.8..273.0
  פרק א: top=293.0 bottom=359.0 h=66.0 x=44..1161 font-box=293.4..359.0
  verse1: top=371.0 bottom=409.0 h=38.0 x=44..1161 font-box=371.5..409.0
  GAP regular שמות -> פרשת שמות: box 10.0 px, font-box 10.1 px
  GAP regular פרשת שמות -> ראשון: box 0.0 px, font-box -0.3 px
  GAP regular ראשון -> פרק א: box 20.0 px, font-box 20.4 px
  GAP regular פרק א -> verse1: box 12.0 px, font-box 12.5 px
ready regular window=1280x800
combined loaded: split=false shape=false fontSize=25.0
rail [ספרייה=1, חיפוש=1, הגדרות=1] indexing=0
combined short paragraphs: {שמות, פרשת שמות, ראשון, פרק א}
combined rects:
  שמות: top=114.0 bottom=185.0 h=71.0 x=44..1161 font-box=113.8..185.0
  פרשת שמות: top=195.0 bottom=242.0 h=47.0 x=44..1161 font-box=195.1..242.0
  ראשון: top=242.0 bottom=273.0 h=31.0 x=44..1161 font-box=241.8..273.0
  פרק א: top=293.0 bottom=359.0 h=66.0 x=44..1161 font-box=293.4..359.0
  verse1: top=371.0 bottom=409.0 h=38.0 x=44..1161 font-box=371.5..409.0
  GAP combined שמות -> פרשת שמות: box 10.0 px, font-box 10.1 px
  GAP combined פרשת שמות -> ראשון: box 0.0 px, font-box -0.3 px
  GAP combined ראשון -> פרק א: box 20.0 px, font-box 20.4 px
  GAP combined פרק א -> verse1: box 12.0 px, font-box 12.5 px
ready combined window=1280x800
pageshape loaded: split=null shape=true fontSize=25.0
rail [ספרייה=1, חיפוש=1, הגדרות=1] indexing=0
pageshape short paragraphs: {רש"י על שמות, רש״י, פרק א, פסוק א, פסוק ה, שמות, פרשת שמות, ראשון}
pageshape rects:
  שמות: top=118.0 bottom=189.0 h=71.0 x=242..951 font-box=117.8..189.0
  פרשת שמות: top=199.0 bottom=246.0 h=47.0 x=238..955 font-box=199.1..246.0
  ראשון: top=246.0 bottom=277.0 h=31.0 x=238..955 font-box=245.8..277.0
  פרק א: top=297.0 bottom=363.0 h=66.0 x=242..951 font-box=297.4..363.0
  verse1: top=375.0 bottom=413.0 h=38.0 x=242..951 font-box=375.5..413.0
  GAP pageshape שמות -> פרשת שמות: box 10.0 px, font-box 10.1 px
  GAP pageshape פרשת שמות -> ראשון: box 0.0 px, font-box -0.3 px
  GAP pageshape ראשון -> פרק א: box 20.0 px, font-box 20.4 px
  GAP pageshape פרק א -> verse1: box 12.0 px, font-box 12.5 px
ready pageshape window=1280x800
finished
```
## AFTER log
```
lib=/root/.local/share/otzaria/books
regular loaded: split=true shape=false fontSize=25.0
rail [ספרייה=1, חיפוש=1, הגדרות=1] indexing=0
regular short paragraphs: {שמות, פרשת שמות, ראשון, פרק א}
regular rects:
  שמות: top=114.0 bottom=185.0 h=71.0 x=44..1161 font-box=113.8..185.0
  פרשת שמות: top=195.0 bottom=242.0 h=47.0 x=44..1161 font-box=195.1..242.0
  ראשון: top=242.0 bottom=273.0 h=31.0 x=44..1161 font-box=241.8..273.0
  פרק א: top=283.0 bottom=349.0 h=66.0 x=44..1161 font-box=283.4..349.0
  verse1: top=361.0 bottom=399.0 h=38.0 x=44..1161 font-box=361.5..399.0
  GAP regular שמות -> פרשת שמות: box 10.0 px, font-box 10.1 px
  GAP regular פרשת שמות -> ראשון: box 0.0 px, font-box -0.3 px
  GAP regular ראשון -> פרק א: box 10.0 px, font-box 10.4 px
  GAP regular פרק א -> verse1: box 12.0 px, font-box 12.5 px
ready regular window=1280x800
combined loaded: split=false shape=false fontSize=25.0
rail [ספרייה=1, חיפוש=1, הגדרות=1] indexing=0
combined short paragraphs: {שמות, פרשת שמות, ראשון, פרק א}
combined rects:
  שמות: top=114.0 bottom=185.0 h=71.0 x=44..1161 font-box=113.8..185.0
  פרשת שמות: top=195.0 bottom=242.0 h=47.0 x=44..1161 font-box=195.1..242.0
  ראשון: top=242.0 bottom=273.0 h=31.0 x=44..1161 font-box=241.8..273.0
  פרק א: top=283.0 bottom=349.0 h=66.0 x=44..1161 font-box=283.4..349.0
  verse1: top=361.0 bottom=399.0 h=38.0 x=44..1161 font-box=361.5..399.0
  GAP combined שמות -> פרשת שמות: box 10.0 px, font-box 10.1 px
  GAP combined פרשת שמות -> ראשון: box 0.0 px, font-box -0.3 px
  GAP combined ראשון -> פרק א: box 10.0 px, font-box 10.4 px
  GAP combined פרק א -> verse1: box 12.0 px, font-box 12.5 px
ready combined window=1280x800
pageshape loaded: split=null shape=true fontSize=25.0
rail [ספרייה=1, חיפוש=1, הגדרות=1] indexing=0
pageshape short paragraphs: {רש"י על שמות, רש״י, פרק א, פסוק א, פסוק ה, שמות, פרשת שמות, ראשון}
pageshape rects:
  שמות: top=118.0 bottom=189.0 h=71.0 x=242..951 font-box=117.8..189.0
  פרשת שמות: top=199.0 bottom=246.0 h=47.0 x=238..955 font-box=199.1..246.0
  ראשון: top=246.0 bottom=277.0 h=31.0 x=238..955 font-box=245.8..277.0
  פרק א: top=287.0 bottom=353.0 h=66.0 x=242..951 font-box=287.4..353.0
  verse1: top=365.0 bottom=403.0 h=38.0 x=242..951 font-box=365.5..403.0
  GAP pageshape שמות -> פרשת שמות: box 10.0 px, font-box 10.1 px
  GAP pageshape פרשת שמות -> ראשון: box 0.0 px, font-box -0.3 px
  GAP pageshape ראשון -> פרק א: box 10.0 px, font-box 10.4 px
  GAP pageshape פרק א -> verse1: box 12.0 px, font-box 12.5 px
ready pageshape window=1280x800
finished
```
## watch.log (after)
```
22:26:53 watching /tmp/w/shots_after
22:28:43 captured regular wid=8388611 size=1280x800
22:28:55 captured combined wid=8388611 size=1280x800
22:29:07 captured pageshape wid=8388611 size=1280x800
22:29:08 finished
```
## harness: integration_test/shots_8496_test.dart (local only)
```dart
// Local-only helper for #8496 measurements/screenshots (never committed).
import 'dart:io';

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
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';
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

const _labels = ['שמות', 'פרשת שמות', 'ראשון', 'פרק א'];

/// Rect of the text LINE (paragraph box) of [label] inside a SmartTextWidget.
void _measure(WidgetTester tester, String phase) {
  final rows = <String, Rect>{};
  final seen = <String>{};
  final all = <String, List<(Rect, Rect?)>>{};
  final inks = <String, Rect>{};
  for (final e in find
      .descendant(
        of: find.byType(SmartTextWidget),
        matching: find.byWidgetPredicate((_) => true),
      )
      .evaluate()) {
    final ro = e.renderObject;
    if (ro is! RenderParagraph || !ro.attached) continue;
    final t = ro.text
        .toPlainText()
        .replaceAll(RegExp(r'[\s\u00a0\u200f\u200e]+'), ' ')
        .trim();
    if (t.length < 30) seen.add(t);
    String? key;
    if (_labels.contains(t)) key = t;
    if (t.startsWith('(א) וְאֵ')) key = 'verse1';
    if (key == null) continue;
    final tl = ro.localToGlobal(Offset.zero);
    final len = ro.text.toPlainText().length;
    final boxes = ro.getBoxesForSelection(
      TextSelection(baseOffset: 0, extentOffset: len),
    );
    Rect? ink;
    for (final b in boxes) {
      final r = b.toRect().shift(tl);
      ink = ink == null ? r : ink.expandToInclude(r);
    }
    all.putIfAbsent(key, () => []).add((tl & ro.size, ink));
  }
  // The main text column: each heading below the previous one (page shape
  // also shows the commentary column with its own "פרק א").
  double floor = -1e9;
  for (final k in [..._labels, 'verse1']) {
    final c = all[k];
    if (c == null) continue;
    c.sort((a, b) => a.$1.top.compareTo(b.$1.top));
    final pick = c.firstWhere((r) => r.$1.top >= floor, orElse: () => c.first);
    rows[k] = pick.$1;
    if (pick.$2 != null) inks[k] = pick.$2!;
    floor = pick.$1.bottom;
  }
  _note('$phase short paragraphs: $seen');
  _note('$phase rects:');
  for (final k in [..._labels, 'verse1']) {
    final r = rows[k];
    _note(
      '  $k: ${r == null ? 'MISSING' : 'top=${r.top.toStringAsFixed(1)} bottom=${r.bottom.toStringAsFixed(1)} h=${r.height.toStringAsFixed(1)} x=${r.left.toStringAsFixed(0)}..${r.right.toStringAsFixed(0)} font-box=${inks[k]?.top.toStringAsFixed(1)}..${inks[k]?.bottom.toStringAsFixed(1)}'}',
    );
  }
  final order = [..._labels, 'verse1'];
  for (var i = 0; i + 1 < order.length; i++) {
    final a = rows[order[i]], b = rows[order[i + 1]];
    if (a == null || b == null) continue;
    final ia = inks[order[i]], ib = inks[order[i + 1]];
    _note(
      '  GAP $phase ${order[i]} -> ${order[i + 1]}: box ${(b.top - a.bottom).toStringAsFixed(1)} px, font-box ${ia == null || ib == null ? '?' : (ib.top - ia.bottom).toStringAsFixed(1)} px',
    );
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('heading gaps at the start of שמות (#8496)', timeout: Timeout.none, (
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
    _note('lib=$libPath');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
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
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    final book = library
        .getAllBooks()
        .whereType<TextBook>()
        .firstWhere((b) => b.title == 'שמות');
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));

    Future<void> openView(String name, {bool? split, bool? shape}) async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      final tab = TextBookTab(
        book: book,
        index: 0,
        commentators: const [],
        splitedView: split,
        showPageShapeView: shape,
      );
      tabs.add(AddTab(tab));
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      for (var i = 0; i < 40; i++) {
        await _pumpFor(tester, const Duration(milliseconds: 500));
        if (tab.bloc.state is TextBookLoaded) break;
      }
      await _pumpFor(tester, const Duration(seconds: 6));
      final st = tab.bloc.state;
      if (st is TextBookLoaded) {
        _note(
          '$name loaded: split=$split shape=${st.showPageShapeView} fontSize=${st.fontSize}',
        );
      } else {
        _note('$name NOT loaded: ${st.runtimeType}');
      }
      final rail = [
        for (final l in ['ספרייה', 'חיפוש', 'הגדרות'])
          '$l=${find.text(l).evaluate().length}',
      ];
      _note('rail $rail indexing=${find.textContaining('אינדוקס').evaluate().length}');
      _measure(tester, name);
      await _shot(tester, name);
    }

    await openView('regular', split: true);
    await openView('combined', split: false);
    await openView('pageshape', shape: true);
    tabs.add(CloseAllTabs());
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
