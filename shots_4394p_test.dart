// Local-only helper for the #4394 screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_4394p_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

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
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/book_common/utils/link_anchor_markers.dart';
import 'package:otzaria/book_common/utils/link_anchor_variants.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/widgets/smart_text/raised_markers.dart';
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

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס') ||
        (e.widget as RichText).text.toPlainText().toLowerCase().contains(
          'index',
        ))
      (e.widget as RichText).text.toPlainText().trim(),
];

int _progressCount() =>
    find.byType(CircularProgressIndicator).evaluate().length +
    find.byType(LinearProgressIndicator).evaluate().length;

bool _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final heOk = he.values.where((c) => c > 0).length >= 5;
  final enAny = en.values.any((c) => c > 0);
  final busy = _busyTexts();
  final prog = _progressCount();
  final snacks = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(Dialog).evaluate().length;
  _note(
    '$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
    'indexingTexts=$busy progressIndicators=$prog '
    'snackbars=$snacks dialogs=$dialogs',
  );
  // No search index on this machine: the indexing toast is accepted (SHOTS.md §2).
  return heOk && !enAny && snacks == 0 && dialogs <= 1;
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  // A "הידעת?" live tip appears after a few launches (launch counter) and
  // covers the page corner; dismiss it so it is not in the capture.
  final tipOff = find.text('אל תציג טיפים נוספים');
  if (tipOff.evaluate().isNotEmpty) {
    _note('pre-shot $name: live tip card visible -> dismissed');
    await tester.tap(tipOff.first);
    await _pumpFor(tester, const Duration(seconds: 2));
  }
  var ok = _uiCheck('pre-shot $name');
  final until = DateTime.now().add(const Duration(minutes: 3));
  while (!ok && DateTime.now().isBefore(until)) {
    await _pumpFor(tester, const Duration(seconds: 5));
    ok = _uiCheck('pre-shot $name (waiting)');
  }
  if (!ok) _abort('UI not clean before shot $name', 5);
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

String _r(Rect? r) => r == null
    ? '-'
    : !r.isFinite
    ? 'nonFinite'
    : 'L${r.left.toStringAsFixed(1)} T${r.top.toStringAsFixed(1)} R${r.right.toStringAsFixed(1)} B${r.bottom.toStringAsFixed(1)} (w${r.width.toStringAsFixed(1)})';

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

Rect? _firstRect(Finder f) {
  final els = f.evaluate().toList();
  return els.isEmpty ? null : _rectOf(els.first);
}

Future<void> _closeMenus(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(milliseconds: 400));
  }
}

String _variantDesc(int? i) {
  if (i == null || i < 0 || i >= kLinkAnchorVariants.length) return 'variant=?';
  final v = kLinkAnchorVariants[i];
  return 'tier=${v.tier.name} scale=${v.tier.scale} raised=${v.tier.raised} '
      'delimiter=${v.delimiter.open}x${v.delimiter.close} bold=${v.bold} '
      'font=${v.square ? 'square' : 'mekorot'}';
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('OC Beer Heitev / Shaarei Teshuva pair (#4394p) $_phase', timeout: Timeout.none, (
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
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase lib=$libPath');
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    for (var i = 0; i < 10; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    await _closeMenus(tester);
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${settings.state.settingsLanguageCode} dark=${settings.state.isDarkMode} '
      'autoIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)}',
    );
    _uiCheck('$_phase/startup');
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    final library = await DataRepository.instance.library;
    final texts = library.getAllBooks().whereType<TextBook>().toList();
    TextBook pick(String title, int id) {
      final m = texts.where((b) => b.title == title).toList();
      _note('book "$title": matches=${m.length} ids=${m.map((b) => b.id).toList()}');
      final byId = m.where((b) => b.id == id).toList();
      if (byId.isEmpty) _abort('book $title id $id not found', 4);
      return byId.first;
    }

    void logMarkers(String name, TextBookTab tab) {
      final st = tab.bloc.state as TextBookLoaded;
      final top = tab.index;
      _note('$name: book="${st.book.title}" top line index=${tab.index} anchor=${tab.lines.captureAnchor()} '
          'showPageShapeView=${st.showPageShapeView} showFixedPageView=${st.showFixedPageView} '
          'showSplitView=${st.showSplitView} showLeftPane=${st.showLeftPane} '
          'showAnchorMarkers=${st.bodyDisplayProfile.showAnchorMarkers} fontSize=${st.fontSize} '
          'links loaded=${st.links.length}');
      final styles = anchorStyleIndexByCommentator(st.links);
      for (var li = top; li < top + 8 && li < st.content.length; li++) {
        final anchors = (st.linksByLine[li + 1] ?? const <Link>[])
            .where((l) => l.anchorStart != null)
            .toList()
          ..sort((a, b) => a.anchorStart!.compareTo(b.anchorStart!));
        final items = [
          for (final l in anchors)
            if (anchorMarkerText(l) != null)
              '${l.path2} => class=link-anchor-${styles[l.path2]} text="${anchorMarkerText(l)}" (${_variantDesc(styles[l.path2])}) @${l.anchorStart}',
        ];
        _note('$name:   line ${li} anchors=${items.length}');
        for (final i in items) {
          _note('$name:     $i');
        }
      }
      var shown = 0;
      for (final e in find.byType(RaisedMarkerOverlay).evaluate()) {
        final r = _rectOf(e);
        if (r == null || r.bottom < 90 || r.top > 800) continue;
        final w = e.widget as RaisedMarkerOverlay;
        final ms = [
          for (final m in w.markers)
            if (m.useLinkColor)
              '"${m.text}" class=link-anchor-${m.variantIndex} scale=${m.scale} '
                  'raised=${_variantDesc(m.variantIndex).contains('raised=true') ? 'yes' : 'no(baseline)'}',
        ];
        if (ms.isEmpty) continue;
        shown++;
        _note('$name:   overlay paragraph rect=${_r(r)} link-anchor markers(${ms.length}): $ms');
      }
      _note('$name: on-screen paragraphs with link-anchor overlay markers=$shown');
    }

    Future<TextBookTab> open(TextBook book, int index) async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      final tab = TextBookTab(book: book, index: index);
      tabs.add(AddTab(tab));
      await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded,
          timeout: const Duration(minutes: 2));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 3));
      final st = tab.bloc.state as TextBookLoaded;
      if (st.showPageShapeView) {
        tab.bloc.add(const TogglePageShapeView(false));
        _note('page-shape view was on (saved preference) -> turned off');
      }
      if (st.showLeftPane) tab.bloc.add(const ToggleLeftPane(false));
      await _pumpFor(tester, const Duration(seconds: 6));
      return tab;
    }

    Future<void> ensureCommentators(String name, TextBookTab tab, List<String> prefixes) async {
      final st = tab.bloc.state as TextBookLoaded;
      _note('$name: activeCommentators(before)=${st.activeCommentators}');
      _note('$name: availableCommentators=${st.availableCommentators.length} '
          'matching=${st.availableCommentators.where((t) => prefixes.any((p) => t == p || t.startsWith('$p ') || t.startsWith('$p,'))).toList()}');
      final want = <String>[...st.activeCommentators];
      for (final t in st.availableCommentators) {
        if (prefixes.any((p) => t == p || t.startsWith('$p ') || t.startsWith('$p,')) && !want.contains(t)) want.add(t);
      }
      if (want.length != st.activeCommentators.length) {
        tab.bloc.add(UpdateCommentators(want, isUserAction: true));
        await _pumpFor(tester, const Duration(seconds: 8));
      }
      final st2 = tab.bloc.state as TextBookLoaded;
      _note('$name: activeCommentators(now)=${st2.activeCommentators} links loaded=${st2.links.length}');
    }

    Future<void> capture(String name, TextBook book, int index, [List<String> prefixes = const []]) async {
      final tab = await open(book, index);
      if (prefixes.isNotEmpty) await ensureCommentators(name, tab, prefixes);
      logMarkers(name, tab);
      _uiCheck('$_phase/$name');
      await _shot(tester, name);
    }

    final sa = pick('שולחן ערוך, אורח חיים', 382);
    const all = ['מגן אברהם', 'טורי זהב', 'באר היטב', 'שערי תשובה', 'באר הגולה', 'משנה ברורה', 'חק יעקב', 'עטרת זקנים', 'אשל אברהם', 'ביאור הלכה'];
    // a. או"ח א, א
    await capture('oc_1', sa, 3, all);
    // b. או"ח תנז, א — כל עשרת המפרשים, כולל חק יעקב וביאור הלכה
    await capture('oc_457', sa, 3852, all);
    File('$_dir/finished.txt').writeAsStringSync('ok');
    _note('finished');
  });
}
