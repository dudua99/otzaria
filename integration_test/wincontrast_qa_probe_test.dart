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

  testWidgets('wincontrast qa', timeout: Timeout.none, (tester) async {
    Directory(_out).createSync(recursive: true);
    _log('label=$_label sys(start)=${_sys()} flag=${_flag()}');
    _setHc(false, '');
    await _seed();

    final timings = <FrameTiming>[];
    binding.addTimingsCallback(timings.addAll);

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
    final nav = ctx.read<NavigationBloc>();
    final library = await DataRepository.instance.library;
    final books = library.getAllBooks().whereType<TextBook>().toList();
    _log('books=${books.length}');
    await _pumpFor(tester, const Duration(seconds: 8));

    // ספר עם מפרשים בתצוגה מפוצלת, וחיפוש בתוך הספר.
    final book = books.firstWhere((b) => b.title == 'בראשית');
    final tab = TextBookTab(
      book: book,
      index: 0,
      commentators: const [],
      splitedView: true,
      showPageShapeView: false,
    );
    tabsBloc.add(AddTab(tab));
    await _waitUntil(
      tester,
      () => tab.bloc.state is TextBookLoaded && tab.lines.isAttached,
      const Duration(seconds: 90),
    );
    TextBookLoaded loaded() => tab.bloc.state as TextBookLoaded;
    const wanted = ['רש"י על בראשית', 'רמב"ן על בראשית'];
    await _waitUntil(
      tester,
      () => wanted.every(loaded().availableCommentators.contains),
      const Duration(seconds: 30),
    );
    final active = [
      for (final t in wanted)
        if (loaded().availableCommentators.contains(t)) t,
    ];
    tab.bloc.add(UpdateCommentators(active));
    await _waitUntil(
      tester,
      () => listEquals(loaded().activeCommentators, active),
      const Duration(seconds: 30),
    );
    await _pumpFor(tester, const Duration(seconds: 6));

    ScrollPosition? pos() {
      final c = tab.lines.itemController.scrollController;
      return c != null && c.hasClients ? c.position : null;
    }

    pos()?.jumpTo(1800);
    await _pumpFor(tester, const Duration(seconds: 3));

    Element materialApp() => tester.element(find.byType(MaterialApp).first);

    ColorScheme cs() => Theme.of(
      tester.element(find.byType(Navigator).first),
    ).colorScheme;
    String hex(Color c) => c.toARGB32().toRadixString(16).padLeft(8, '0');
    String theme() {
      final s = cs();
      return 'surface=${hex(s.surface)} onSurface=${hex(s.onSurface)} '
          'primary=${hex(s.primary)} brightness=${s.brightness.name}';
    }

    // (5) עלות כשהאפשרות כבויה: האם MaterialApp נבנה מחדש בפעולות רגילות.
    var appWidget = materialApp().widget;
    var rebuilds = 0;
    Future<void> step(String what, FutureOr<void> Function() f) async {
      await f();
      await _pumpFor(tester, const Duration(seconds: 2));
      final w = materialApp().widget;
      final rebuilt = !identical(w, appWidget);
      if (rebuilt) rebuilds++;
      appWidget = w;
      _log('off-step $what materialAppRebuilt=$rebuilt');
    }

    await step('settings', () => nav.add(const NavigateToScreen(Screen.settings)));
    await step('reading', () => nav.add(const NavigateToScreen(Screen.reading)));
    await step('scroll', () => pos()?.jumpTo(pos()!.pixels + 400));
    await step('scroll-back', () => pos()?.jumpTo(1800));
    _log('off: MaterialApp rebuilds over 4 unrelated actions = $rebuilds');

    // (6) זמני פריים בגלילה.
    Future<void> scrollCost(String name) async {
      await _pumpFor(tester, const Duration(seconds: 1));
      timings.clear();
      for (var i = 0; i < 150; i++) {
        final ps = pos();
        if (ps == null) break;
        ps.jumpTo(ps.pixels + 25);
        await SchedulerBinding.instance.endOfFrame;
      }
      await _pumpFor(tester, const Duration(milliseconds: 600));
      final b = timings.map((t) => t.buildDuration.inMicroseconds).toList()
        ..sort();
      final r = timings.map((t) => t.rasterDuration.inMicroseconds).toList()
        ..sort();
      if (b.isEmpty) {
        _log('scroll-cost $name no frames');
      } else {
        int pct(List<int> l, double q) => l[((l.length - 1) * q).round()];
        _log(
          'scroll-cost $name frames=${b.length} build p50=${pct(b, .5)}us '
          'p90=${pct(b, .9)}us raster p50=${pct(r, .5)}us p90=${pct(r, .9)}us',
        );
      }
      pos()?.jumpTo(1800);
      await _pumpFor(tester, const Duration(seconds: 2));
    }

    await scrollCost('off');

    Future<void> captureSetInner(String state, {required bool full}) async {
      _log('state $state flag=${_flag()} sys=${_sys()} theme: ${theme()}');
      nav.add(const NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 2));
      await _shot(tester, '$state-reader');
      if (!full) return;
      nav.add(const NavigateToScreen(Screen.settings));
      await _pumpFor(tester, const Duration(seconds: 3));
      await _shot(tester, '$state-settings');
      nav.add(const NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 2));
      // דיאלוג עם פקדים מכל סוג (מושבת/פעיל).
      final navCtx = tester.element(find.byType(Navigator).first);
      unawaited(
        showDialog<void>(
          context: navCtx,
          builder: (c) => AlertDialog(
            title: const Text('בדיקת פקדים'),
            content: SizedBox(
              width: 420,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SwitchListTile(
                    value: true,
                    onChanged: (_) {},
                    title: const Text('מתג פעיל דלוק'),
                  ),
                  SwitchListTile(
                    value: false,
                    onChanged: (_) {},
                    title: const Text('מתג פעיל כבוי'),
                  ),
                  const SwitchListTile(
                    value: true,
                    onChanged: null,
                    title: Text('מתג מושבת'),
                  ),
                  Row(
                    children: [
                      Checkbox(value: true, onChanged: (_) {}),
                      Checkbox(value: false, onChanged: (_) {}),
                      const Checkbox(value: true, onChanged: null),
                      Radio<int>(value: 1, groupValue: 1, onChanged: (_) {}),
                      const Radio<int>(value: 1, groupValue: 2, onChanged: null),
                      const Chip(label: Text('שבב')),
                      FilterChip(
                        label: const Text('נבחר'),
                        selected: true,
                        onSelected: (_) {},
                      ),
                    ],
                  ),
                  Slider(value: 0.4, onChanged: (_) {}),
                  const Slider(value: 0.4, onChanged: null),
                  const LinearProgressIndicator(value: 0.6),
                  const SizedBox(height: 8),
                  const TextField(
                    decoration: InputDecoration(labelText: 'שדה טקסט'),
                  ),
                ],
              ),
            ),
            actions: [
              const TextButton(onPressed: null, child: Text('מושבת')),
              OutlinedButton(onPressed: () {}, child: const Text('ביטול')),
              FilledButton(onPressed: () {}, child: const Text('אישור')),
            ],
          ),
        ),
      );
      await _pumpFor(tester, const Duration(seconds: 2));
      // מיקוד מקלדת על הכפתור הראשון כדי לראות את טבעת המיקוד.
      FocusManager.instance.highlightStrategy =
          FocusHighlightStrategy.alwaysTraditional;
      FocusManager.instance.primaryFocus?.nextFocus();
      FocusManager.instance.primaryFocus?.nextFocus();
      await _pumpFor(tester, const Duration(seconds: 1));
      await _shot(tester, '$state-dialog');
      Navigator.of(navCtx).pop();
      await _pumpFor(tester, const Duration(seconds: 1));
      // תפריט.
      unawaited(
        showMenu<int>(
          context: navCtx,
          position: const RelativeRect.fromLTRB(400, 140, 400, 0),
          items: const [
            PopupMenuItem(value: 1, child: Text('העתק')),
            PopupMenuItem(value: 2, child: Text('הוסף הערה')),
            PopupMenuItem(value: 3, enabled: false, child: Text('מושבת')),
            PopupMenuDivider(),
            CheckedPopupMenuItem(value: 4, checked: true, child: Text('מסומן')),
          ],
        ),
      );
      await _pumpFor(tester, const Duration(seconds: 2));
      await _shot(tester, '$state-menu');
      Navigator.of(navCtx).pop();
      await _pumpFor(tester, const Duration(seconds: 1));
      // חיפוש.
      final search = SearchingTab('חיפוש', 'בראשית ברא');
      tabsBloc.add(AddTab(search));
      nav.add(const NavigateToScreen(Screen.search));
      await _pumpFor(tester, const Duration(seconds: 8));
      await _shot(tester, '$state-search');
      tabsBloc.add(RemoveTab(search));
      nav.add(const NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 2));
    }

    Future<void> captureSet(String state, {required bool full}) async {
      try {
        await captureSetInner(state, full: full);
      } catch (e, st) {
        _log('captureSet $state FAILED $e ${st.toString().split('\n').take(3).join(' | ')}');
      }
    }

    await captureSet('off', full: true);

    // (3) מעבר בזמן קריאה: מקום הקריאה ודיאלוג פתוח שורדים.
    final before = pos()?.pixels;
    final navCtx = tester.element(find.byType(Navigator).first);
    unawaited(
      showDialog<void>(
        context: navCtx,
        builder: (c) => const AlertDialog(
          key: ValueKey('winc-open-dialog'),
          content: Text('דיאלוג פתוח בזמן המעבר'),
        ),
      ),
    );
    await _pumpFor(tester, const Duration(seconds: 1));

    // ערכות Windows המובנות; Night sky = רקע 000000 וטקסט ffffff.
    String? nightSky;
    var first = true;
    for (final scheme in const [
      'High Contrast Black',
      'High Contrast White',
      'High Contrast #1',
      'High Contrast #2',
    ]) {
      final r = _setHc(true, scheme);
      final sw = Stopwatch()..start();
      await _waitUntil(tester, _flag, const Duration(seconds: 10));
      await _pumpFor(tester, const Duration(seconds: 2));
      final sys = _sys();
      _log(
        'set "$scheme" ret=$r flag=${_flag()} after ${sw.elapsedMilliseconds}ms sys=$sys theme: ${theme()}',
      );
      if (first) {
        first = false;
        _log(
          'toggle-survival: dialogStill=${find.byKey(const ValueKey('winc-open-dialog')).evaluate().isNotEmpty} '
          'scroll before=$before after=${pos()?.pixels}',
        );
        Navigator.of(navCtx).pop();
        await _pumpFor(tester, const Duration(seconds: 1));
      }
      if (sys.startsWith('000000/ffffff')) nightSky = scheme;
      await captureSet('hc-${scheme.replaceAll(RegExp(r'[^A-Za-z0-9]'), '')}', full: false);
    }

    if (nightSky != null) {
      _setHc(true, nightSky);
      await _pumpFor(tester, const Duration(seconds: 3));
      await captureSet('nightsky', full: true);
      await scrollCost('nightsky');
      final r = _setYellowOnBlack();
      await _pumpFor(tester, const Duration(seconds: 3));
      _log('yellow-on-black ret=$r');
      await captureSet('yellow', full: true);
    } else {
      _log('night sky not found');
    }

    // כיבוי: חוזרים לערכת האפליקציה ולמקום הקריאה.
    final beforeOff = pos()?.pixels;
    _setHc(false, '');
    await _waitUntil(tester, () => !_flag(), const Duration(seconds: 10));
    await _pumpFor(tester, const Duration(seconds: 3));
    _log('off again flag=${_flag()} theme: ${theme()} scroll ${beforeOff}->${pos()?.pixels}');
    await _shot(tester, 'offagain-reader');
    _log('done');
  });
}
