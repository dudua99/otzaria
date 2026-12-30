// hl8552 scout זמני (לא ל-PR): מטריצת הדגשה בחיפוש בתוך ספר, האפליקציה המלאה.
// QA זמני (wincontrast30, לא ל-PR): האפליקציה המלאה (main.dart + ספריית v44)
// ב-Windows אמיתי. מחליף ערכת ניגודיות בזמן ריצה ושומר צילומים של חלון
// האפליקציה (שכבת השורש של התצוגה). אותו קובץ רץ על dev ועל הענף: הוא לא
// מייבא את windows_contrast_theme.dart.
import 'dart:async';
import 'dart:ffi';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/startup_timeline.dart';
import 'package:otzaria/data/data_providers/hive_data_provider.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/text_book_search_screen.dart';
import 'package:otzaria/theme/app_surfaces.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/tour/models/live_tip.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:path/path.dart' as p;

const _out = String.fromEnvironment('WINC_OUT');
const _data = String.fromEnvironment('WINC_DATA');
const _lib = String.fromEnvironment('WINC_LIB');
const _label = String.fromEnvironment('WINC_LABEL', defaultValue: 'x');

final _logFile = File(p.join(_out, 'log-$_label.txt'));

void _log(String line) {
  // ignore: avoid_print
  print('WINC $line');
  _logFile.writeAsStringSync('$line\n', mode: FileMode.append);
}

final _user32 = DynamicLibrary.open('user32.dll');
final _spi = _user32
    .lookupFunction<
      Int32 Function(Uint32, Uint32, Pointer<Void>, Uint32),
      int Function(int, int, Pointer<Void>, int)
    >('SystemParametersInfoW');
final _getSysColor = _user32
    .lookupFunction<Uint32 Function(Int32), int Function(int)>('GetSysColor');
final _setSysColors = _user32
    .lookupFunction<
      Int32 Function(Int32, Pointer<Int32>, Pointer<Uint32>),
      int Function(int, Pointer<Int32>, Pointer<Uint32>)
    >('SetSysColors');

int _setHc(bool on, String scheme) => using((a) {
  final ptr = a<Uint8>(16);
  final s = scheme.toNativeUtf16(allocator: a);
  ptr.cast<Uint32>()[0] = 16;
  ptr.cast<Uint32>()[1] = on ? 1 : 0;
  ptr.cast<IntPtr>()[1] = s.address;
  return _spi(0x0043, 16, ptr.cast(), 3);
});

String _rgb(int bgr) =>
    '${(bgr & 0xFF).toRadixString(16).padLeft(2, '0')}'
    '${((bgr >> 8) & 0xFF).toRadixString(16).padLeft(2, '0')}'
    '${((bgr >> 16) & 0xFF).toRadixString(16).padLeft(2, '0')}';

/// COLOR_WINDOW, WINDOWTEXT, HOTLIGHT, GRAYTEXT, HIGHLIGHT, HIGHLIGHTTEXT,
/// 3DFACE, BTNTEXT.
const _idx = [5, 8, 26, 17, 13, 14, 15, 18];
String _sys() => _idx.map((i) => _rgb(_getSysColor(i))).join('/');

/// ערכה מותאמת: צהוב על שחור (כמו ערכת .theme מותאמת: אותם צבעי מערכת).
int _setYellowOnBlack() => using((a) {
  // COLORREF = 0x00BBGGRR
  const values = {
    5: 0x00000000, // window
    8: 0x0000FFFF, // text yellow
    26: 0x00FFFF00, // link cyan
    17: 0x0000C000, // disabled green
    13: 0x0000FFFF, // selection yellow
    14: 0x00000000, // selection text black
    15: 0x00000000, // button face
    18: 0x0000FFFF, // button text
  };
  final ids = a<Int32>(values.length);
  final cols = a<Uint32>(values.length);
  var i = 0;
  values.forEach((k, v) {
    ids[i] = k;
    cols[i] = v;
    i++;
  });
  return _setSysColors(values.length, ids, cols);
});

bool _flag() =>
    WidgetsBinding.instance.platformDispatcher.accessibilityFeatures.highContrast;

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
    await Future<void>.delayed(const Duration(milliseconds: 50));
  }
}

Future<bool> _waitUntil(
  WidgetTester tester,
  bool Function() c,
  Duration timeout,
) async {
  final end = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(end)) {
    if (c()) return true;
    await tester.pump(const Duration(milliseconds: 100));
    await Future<void>.delayed(const Duration(milliseconds: 100));
  }
  return c();
}

Future<void> _shot(WidgetTester tester, String name) async {
  try {
    await tester.pump(const Duration(milliseconds: 300));
    final view = tester.binding.renderViews.first;
    // ignore: invalid_use_of_protected_member
    final layer = view.layer! as OffsetLayer;
    final dpr = view.flutterView.devicePixelRatio;
    final image = await layer.toImage(
      Offset.zero & view.size,
      pixelRatio: dpr,
    );
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File(p.join(_out, '$_label-$name.png'));
    await file.writeAsBytes(bytes!.buffer.asUint8List(), flush: true);
    // היסטוגרמה גסה: הצבע השולט.
    final raw = (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!
        .buffer
        .asUint8List();
    final counts = <int, int>{};
    for (var i = 0; i + 3 < raw.length; i += 16) {
      final k = (raw[i] << 16) | (raw[i + 1] << 8) | raw[i + 2];
      counts[k] = (counts[k] ?? 0) + 1;
    }
    final total = raw.length ~/ 16;
    final top = counts.entries.toList()..sort((a, b) => b.value - a.value);
    _log(
      'shot $name ${image.width}x${image.height} top: '
      '${top.take(3).map((e) => '#${e.key.toRadixString(16).padLeft(6, '0')}:${(100 * e.value / total).toStringAsFixed(0)}%').join(' ')}',
    );
  } catch (e) {
    _log('shot $name FAILED $e');
  }
}

Future<void> _seed() async {
  final appData = p.join(_data, 'app-data');
  await Directory(appData).create(recursive: true);
  final box = await Hive.openBox<dynamic>(HiveCache.keyName, path: appData);
  await box.putAll({
    'settings_initialized': true,
    SettingsRepository.keyLibraryPath: _lib,
    SettingsRepository.keyLibraryFolderName: '',
    SettingsRepository.keyIndexPath: p.join(_data, 'index'),
    SettingsRepository.keyDatabasesPath: p.join(_data, 'databases'),
    SettingsRepository.keyBackupPath: p.join(_data, 'backups'),
    SettingsRepository.keyOfflineMode: true,
    SettingsRepository.keyAutoUpdateIndex: false,
    SettingsRepository.keyIndexUpdateMode: 'off',
    SettingsRepository.keySoftwareAndBookUpdatesEnabled: false,
    SettingsRepository.keyAutoSync: false,
    SettingsRepository.keyIsFullscreen: false,
    SettingsRepository.keyAppCrashReportMode: 'never',
    SettingsRepository.keyShowExternalBooks: false,
    SettingsRepository.keyShowLocalHebrewBooks: false,
    SettingsRepository.keyDefaultSidebarOpen: false,
    SettingsRepository.keyDefaultCommentaryOpen: false,
    SettingsRepository.keyFollowSystemTheme: false,
    SettingsRepository.keyDarkMode: false,
    SettingsRepository.keySettingsLanguage: 'he',
    'key-auto-backup-frequency': 'none',
    TourSteps.statusKey: TourSteps.completed,
    'ad_popup_dont_show_again': true,
    LiveTipStorage.resolvedTipsKey: LiveTipStorage.encode(
      LiveTipId.values.toSet(),
    ),
    'window_bounds_left': 0.0,
    'window_bounds_top': 0.0,
    'window_bounds_width': 1280.0,
    'window_bounds_height': 760.0,
    'window_is_maximized': false,
  });
  await box.close();
  await File(p.join(appData, 'library_loaded.marker')).create();
  AppPaths.configureDataRootPathForProcess(appData);
  AppPaths.debugOverrideDocumentsRootPath(p.join(_data, 'documents'));
}


void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('hl8552 matrix', timeout: Timeout.none, (tester) async {
    Directory(_out).createSync(recursive: true);
    _setHc(false, '');
    await _seed();
    app.main(const []);
    final up = await _waitUntil(
      tester,
      () =>
          binding.rootElement != null &&
          find.byType(App).evaluate().isNotEmpty &&
          StartupTimeline.instance.toJson()['revealMs'] != null,
      const Duration(minutes: 4),
    );
    _log('app up=$up');
    if (!up) return;
    final ctx = tester.element(find.byType(App).first);
    final tabsBloc = ctx.read<TabsBloc>();
    final library = await DataRepository.instance.library;
    final books = library.getAllBooks().whereType<TextBook>().toList();
    final yd = books.firstWhere((b) => b.title == 'שולחן ערוך, יורה דעה');
    final other = books.firstWhere((b) => b.title == 'בראשית');
    await _pumpFor(tester, const Duration(seconds: 8));

    TextBookSearchViewState? pane() {
      final f = find.byType(TextBookSearchView);
      if (f.evaluate().isEmpty) return null;
      return tester.state<TextBookSearchViewState>(f.first);
    }

    ColorScheme cs() =>
        Theme.of(tester.element(find.byType(Navigator).first)).colorScheme;

    // הדגשות בטקסט הספר (לא ברשימת התוצאות): span בצבע searchHit או על רקע
    // התוצאה הנוכחית.
    var paneHits = 0;
    ({int hits, int current, int paragraphs}) readerHits() {
      final hit = AppSurfaces.searchHit(cs());
      final curBg = AppSurfaces.searchHitCurrentBackground(cs());
      var hits = 0, current = 0, paragraphs = 0;
      paneHits = 0;
      for (final e in find
          .byWidgetPredicate((w) => w is RichText, skipOffstage: true)
          .evaluate()) {
        final inPane =
            e.findAncestorWidgetOfExactType<TextBookSearchView>() != null;
        if (inPane) {
          final ro = e.renderObject;
          if (ro is RenderParagraph) {
            ro.text.visitChildren((span) {
              final c = span.style?.color;
              if (c != null && c.toARGB32() == hit.toARGB32()) paneHits++;
              return true;
            });
          }
          continue;
        }
        final ro = e.renderObject;
        if (ro is! RenderParagraph || !ro.attached) continue;
        paragraphs++;
        ro.text.visitChildren((span) {
          final st = span.style;
          if (st != null) {
            if (st.backgroundColor != null &&
                st.backgroundColor!.toARGB32() == curBg.toARGB32()) {
              current++;
            } else if (st.color != null &&
                st.color!.toARGB32() == hit.toARGB32()) {
              hits++;
            }
          }
          return true;
        });
      }
      return (hits: hits, current: current, paragraphs: paragraphs);
    }

    Future<void> measure(String name, TextBookTab tab) async {
      final p = pane();
      final st = tab.bloc.state;
      final h = readerHits();
      final loaded = st is TextBookLoaded ? st : null;
      _log(
        'CASE $name | paneOpen=${p != null} results=${p?.searchResults.length} '
        'blocSearch="${loaded?.searchText}" selected=${loaded?.selectedIndex} '
        '| reader hits=${h.hits} current=${h.current} paragraphs=${h.paragraphs} | paneHits=$paneHits',
      );
    }

    Future<TextBookTab> openYd({
      String search = 'בשר',
      Map<String, Map<String, bool>> options = const {},
      SearchMode mode = SearchMode.exact,
      bool split = true,
    }) async {
      tabsBloc.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      final tab = TextBookTab(
        book: yd,
        index: 0,
        searchText: search,
        searchOptions: options,
        searchMode: mode,
        openLeftPane: true,
        commentators: const [],
        splitedView: split,
        showPageShapeView: false,
      );
      tabsBloc.add(AddTab(tab));
      await _waitUntil(
        tester,
        () => tab.bloc.state is TextBookLoaded && tab.lines.isAttached,
        const Duration(seconds: 90),
      );
      if (tab.bloc.state is TextBookLoaded && split) {
        await _waitUntil(
          tester,
          () =>
              (tab.bloc.state as TextBookLoaded)
                  .availableCommentators
                  .length >=
              4,
          const Duration(seconds: 30),
        );
        final four = (tab.bloc.state as TextBookLoaded).availableCommentators
            .take(4)
            .toList();
        tab.bloc.add(UpdateCommentators(four));
        _log('commentators $four');
      }
      await _waitUntil(
        tester,
        () => (pane()?.searchResults.length ?? 0) > 0,
        const Duration(seconds: 40),
      );
      await _pumpFor(tester, const Duration(seconds: 4));
      return tab;
    }

    Future<void> next(String name, TextBookTab tab, int n) async {
      for (var i = 0; i < n; i++) {
        pane()?.moveBetweenResults(1);
        await _pumpFor(tester, const Duration(milliseconds: 600));
      }
      await _pumpFor(tester, const Duration(seconds: 3));
      await measure(name, tab);
    }

    Future<void> guard(String name, Future<void> Function() f) async {
      try {
        await f();
      } catch (e, st) {
        _log(
          'CASE $name FAILED $e ${st.toString().split('\n').take(4).join(' | ')}',
        );
      }
    }

    TextBookTab? main;
    await guard('plain', () async {
      final tab = main = await openYd();
      await measure('plain-open', tab);
      await next('plain-next1', tab, 1);
      await next('plain-next5', tab, 4);
      await _shot(tester, 'plain-next5');
    });
    await guard('typed-second-search', () async {
      final tab = main!;
      final field = find.descendant(
        of: find.byType(TextBookSearchView),
        matching: find.byType(TextField),
      );
      _log('pane text fields=${field.evaluate().length}');
      pane()!.searchTextController.text = 'יין';
      tester.widget<TextField>(field.first).onChanged?.call('יין');
      await _waitUntil(
        tester,
        () =>
            (pane()?.searchResults.length ?? 0) > 0 &&
            (tab.bloc.state as TextBookLoaded).searchText == 'יין',
        const Duration(seconds: 40),
      );
      await _pumpFor(tester, const Duration(seconds: 3));
      await measure('typed-open', tab);
      await next('typed-next1', tab, 1);
      await next('typed-next3', tab, 2);
      await _shot(tester, 'typed-next3');
    });
    await guard('switch-tabs', () async {
      final tab = main!;
      tabsBloc.add(AddTab(TextBookTab(book: other, index: 0)));
      await _pumpFor(tester, const Duration(seconds: 5));
      tabsBloc.add(const SetCurrentTab(0));
      await _pumpFor(tester, const Duration(seconds: 5));
      await measure('after-switch-back', tab);
      await next('after-switch-next1', tab, 1);
    });
    for (final c in [
      ('קידומות דקדוקיות', SearchMode.exact),
      ('סיומות דקדוקיות', SearchMode.exact),
      ('כתיב מלא/חסר', SearchMode.exact),
      ('חלק ממילה', SearchMode.exact),
      ('קידומות', SearchMode.advanced),
      ('סיומות', SearchMode.advanced),
      ('שגיאות כתיב', SearchMode.advanced),
    ]) {
      await guard('opt ${c.$1}', () async {
        final tab = await openYd(
          options: {
            'בשר_0': {c.$1: true},
          },
          mode: c.$2,
        );
        await measure('opt ${c.$1} open', tab);
        await next('opt ${c.$1} next2', tab, 2);
      });
    }
    await guard('two-words', () async {
      final tab = await openYd(search: 'בשר בחלב');
      await measure('two-words open', tab);
      await next('two-words next2', tab, 2);
    });
    await guard('advanced-plain', () async {
      final tab = await openYd(mode: SearchMode.advanced);
      await measure('advanced open', tab);
      await next('advanced next2', tab, 2);
    });
    await guard('combined-view', () async {
      final tab = await openYd(split: false);
      await measure('combined open', tab);
      await next('combined next2', tab, 2);
      await _shot(tester, 'combined-next2');
    });
    _log('done');
  });
}
