// בדיקה זמנית (re8564, לא ל-PR): האפליקציה המלאה (main.dart + ספריית v44)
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
import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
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
import 'package:otzaria/navigation/side_panels/side_panels_controller.dart';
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
import 'package:otzaria/widgets/navigation/nav_side_panel.dart';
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
    SettingsRepository.keyDefaultSidebarOpen: true,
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


/// אותו מדד כמו test/support/contrast_audit.dart, על כל החלון: הרקע נקרא
/// מהפיקסלים של ציור בלי טקסט.
Future<void> _audit(WidgetTester tester, String name) async {
  try {
    final view = tester.binding.renderViews.first;
    final dpr = view.flutterView.devicePixelRatio;
    final items = <(RenderBox, Rect, List<(String, Color, bool)>, InlineSpan)>[];
    void visit(RenderObject node) {
      if (node is RenderParagraph && node.hasSize && !node.size.isEmpty) {
        var hidden = false;
        var opacity = 1.0;
        RenderObject? a = node.parent;
        while (a != null) {
          if (a is RenderOffstage && a.offstage) hidden = true;
          if (a is RenderOpacity) opacity *= a.opacity;
          if (a is RenderAnimatedOpacity) opacity *= a.opacity.value;
          a = a.parent;
        }
        if (!hidden && opacity > 0.5) {
          final o = node.localToGlobal(Offset.zero);
          final spans = <(String, Color, bool)>[];
          void walk(InlineSpan s, TextStyle? inh) {
            final st = inh?.merge(s.style) ?? s.style;
            if (s is TextSpan) {
              final t = s.text ?? '';
              if (t.trim().isNotEmpty) {
                final r = t.runes.first;
                spans.add((
                  t,
                  st?.color ?? st?.foreground?.color ?? const Color(0xFF000000),
                  t.runes.length == 1 && ((r >= 0xE000 && r <= 0xF8FF) || r >= 0xF0000),
                ));
              }
              for (final c in s.children ?? const <InlineSpan>[]) {
                walk(c, st);
              }
            }
          }
          walk(node.text, null);
          if (spans.isNotEmpty) items.add((node, o & node.size, spans, node.text));
        }
      }
      node.visitChildren(visit);
    }
    view.visitChildren(visit);
    InlineSpan clear(InlineSpan s) => s is! TextSpan
        ? s
        : TextSpan(
            text: s.text,
            style: (s.style ?? const TextStyle()).copyWith(
              color: s.style?.foreground == null ? const Color(0x00000000) : null,
              foreground: s.style?.foreground == null ? null : (Paint()..color = const Color(0x00000000)),
              decorationColor: const Color(0x00000000),
              shadows: const [],
            ),
            children: s.children?.map(clear).toList(),
          );
    // ציור עם הטקסט: טקסט שמוסתר מתחת לחלונית אחרת לא משנה אף פיקסל
    // כשמוחקים אותו, ולכן אינו נספר.
    // ignore: invalid_use_of_protected_member
    final withText = await (view.layer! as OffsetLayer).toImage(
      Offset.zero & view.size,
      pixelRatio: 1,
    );
    final rawText = (await withText.toByteData(
      format: ui.ImageByteFormat.rawRgba,
    ))!;
    for (final it in items) {
      (it.$1 as RenderParagraph).text = clear(it.$4);
    }
    await tester.pump();
    // ignore: invalid_use_of_protected_member
    final layer = view.layer! as OffsetLayer;
    final image = await layer.toImage(Offset.zero & view.size, pixelRatio: 1);
    final raw = (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;
    for (final it in items) {
      if (it.$1.attached) (it.$1 as RenderParagraph).text = it.$4;
    }
    await tester.pump();
    double lum(Color c) => c.computeLuminance();
    double ratio(Color a, Color b) {
      final la = lum(a), lb = lum(b);
      return ((la > lb ? la : lb) + 0.05) / ((la > lb ? lb : la) + 0.05);
    }
    String hx(Color c) => c.toARGB32().toRadixString(16).padLeft(8, '0').substring(2);
    var total = 0, bad = 0, hidden = 0;
    final worst = <(double, String)>[];
    for (final it in items) {
      final r = it.$2.intersect(Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()));
      if (r.isEmpty || r.width < 1 || r.height < 1) continue;
      final counts = <int, int>{};
      for (var y = r.top.floor(); y < r.bottom.ceil() && y < image.height; y++) {
        for (var x = r.left.floor(); x < r.right.ceil() && x < image.width; x++) {
          final v = raw.getUint32((y * image.width + x) * 4);
          counts[v] = (counts[v] ?? 0) + 1;
        }
      }
      var changed = 0;
      for (var y = r.top.floor(); y < r.bottom.ceil() && y < image.height; y++) {
        for (var x = r.left.floor(); x < r.right.ceil() && x < image.width; x++) {
          final o = (y * image.width + x) * 4;
          if (raw.getUint32(o) != rawText.getUint32(o)) changed++;
        }
      }
      if (changed == 0) {
        hidden += it.$3.length;
        continue;
      }
      final top = counts.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
      final bg = Color.fromARGB(0xFF, (top >> 24) & 0xFF, (top >> 16) & 0xFF, (top >> 8) & 0xFF);
      for (final (t, c, icon) in it.$3) {
        final fg = Color.alphaBlend(c, bg);
        final q = ratio(fg, bg);
        total++;
        if (q < (icon ? 3.0 : 4.5)) {
          bad++;
          final label = icon ? 'icon' : (t.length > 20 ? t.substring(0, 20) : t);
          worst.add((q, '"$label" ${hx(fg)}/${hx(bg)}=${q.toStringAsFixed(2)} @${it.$2.left.round()},${it.$2.top.round()} [${_chain(it.$1)}]'));
        }
      }
    }
    worst.sort((a, b) => a.$1.compareTo(b.$1));
    withText.dispose();
    _log('audit $name texts=$total hidden=$hidden below=$bad worst: ${worst.take(12).map((e) => e.$2).join(' | ')}');
    image.dispose();
  } catch (e, st) {
    _log('audit $name FAILED $e ${st.toString().split('\n').take(3).join(' ')}');
  }
}

const _skipChain = {
  'RichText', 'Text', 'Icon', 'RtlIcon', 'Semantics', 'Padding', 'Align',
  'Center', 'SizedBox', 'ConstrainedBox', 'DefaultTextStyle', 'IconTheme',
  'Builder', 'MouseRegion', 'Listener', 'RepaintBoundary', 'KeyedSubtree',
  'Expanded', 'Flexible', 'Row', 'Column', 'Flex', 'Stack', 'Positioned',
  'AnimatedDefaultTextStyle', 'FadeTransition', 'ScaleTransition',
  'AnimatedSwitcher', 'MergeSemantics', 'ExcludeSemantics', 'Container',
  'DecoratedBox', 'ColoredBox', 'ClipRRect', 'ClipPath', 'Material',
  'InkWell', 'InkResponse', 'GestureDetector', 'RawGestureDetector',
  'Focus', 'Actions', 'Shortcuts', 'FocusScope', 'Tooltip', 'Opacity',
  'Transform', 'AnimatedContainer', 'AnimatedScale',
  'IconButtonTheme', 'Theme', 'AnimatedTheme', 'ListenableBuilder',
  'AnimatedBuilder', 'ValueListenableBuilder', 'LayoutBuilder',
  'IntrinsicHeight', 'IntrinsicWidth', 'LimitedBox', 'Offstage',
  'TickerMode', 'Visibility', 'FittedBox', 'UnconstrainedBox',
  'ContainedTooltip', 'ButtonStyleButton', 'IconButton', 'TextButton',
  'ListTileTheme', 'BlockSemantics', 'IgnorePointer', 'AbsorbPointer',
  'Directionality', 'MediaQuery', 'CustomPaint', 'PhysicalModel',
  'PhysicalShape', 'AnimatedPhysicalModel', 'AnimatedOpacity', 'Ink',
};

/// סוגי הווידג'טים מעל טקסט (מה שאינו מבני), כדי לדעת מה צויר.
String _chain(RenderObject r) {
  final c = r.debugCreator;
  if (c is! DebugCreator) return '?';
  final names = <String>[];
  c.element.visitAncestorElements((e) {
    final n = e.widget.runtimeType.toString().split('<').first;
    if (!n.startsWith('_') && !_skipChain.contains(n) &&
        (names.isEmpty || names.last != n)) {
      names.add(n);
    }
    return names.length < 7;
  });
  return names.join('<');
}

int _count(bool Function(Widget) p) => find.byWidgetPredicate(p).evaluate().length;


void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('re8564 selected rows', timeout: Timeout.none, (tester) async {
    Directory(_out).createSync(recursive: true);
    _log('label=$_label sys(start)=${_sys()} flag=${_flag()}');
    _setHc(false, '');
    await _seed();
    app.main(const []);
    final up = await _waitUntil(
      tester,
      () =>
          binding.rootElement != null &&
          find.byType(App).evaluate().isNotEmpty &&
          StartupTimeline.instance.toJson()['revealMs'] != null,
      const Duration(minutes: 5),
    );
    _log('app up=$up');
    if (!up) return;
    final ctx = tester.element(find.byType(App).first);
    final tabsBloc = ctx.read<TabsBloc>();
    final library = await DataRepository.instance.library;
    final books = library.getAllBooks().whereType<TextBook>().toList();
    _log('books=${books.length}');
    await _pumpFor(tester, const Duration(seconds: 8));

    final book = books.firstWhere((b) => b.title == 'בראשית');
    final tab = TextBookTab(book: book, index: 40, commentators: const []);
    tabsBloc.add(AddTab(tab));
    await _waitUntil(
      tester,
      () => tab.bloc.state is TextBookLoaded && tab.lines.isAttached,
      const Duration(seconds: 120),
    );
    await _pumpFor(tester, const Duration(seconds: 6));

    SidePanelsController panels() =>
        SidePanelsController.of(tester.element(find.byType(Navigator).first));

    Future<void> typeInFocused(String text) async {
      final focused = find.byWidgetPredicate(
        (w) => w is EditableText && w.focusNode.hasFocus,
      );
      if (focused.evaluate().isEmpty) {
        _log('no focused field');
        return;
      }
      await tester.enterText(focused.first, text);
      await _pumpFor(tester, const Duration(seconds: 4));
    }

    Future<void> arrows(int n) async {
      for (var i = 0; i < n; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await _pumpFor(tester, const Duration(milliseconds: 400));
      }
    }

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: const Offset(5, 700));

    Future<void> hover(Finder f) async {
      await mouse.moveTo(tester.getCenter(f));
      await _pumpFor(tester, const Duration(milliseconds: 700));
    }

    Future<void> openToc() async {
      tab.bloc.add(const ToggleLeftPane(true));
      await _pumpFor(tester, const Duration(seconds: 2));
      final navTab = find.descendant(
        of: find.byType(NavPanelTabHeader),
        matching: find.text('ניווט'),
      );
      _log('toc tab labels=${navTab.evaluate().length}');
      if (navTab.evaluate().isNotEmpty) {
        await tester.tap(navTab.first, warnIfMissed: false);
        await _pumpFor(tester, const Duration(seconds: 3));
      }
    }

    Future<void> captureSet(String state) async {
      _log('state $state flag=${_flag()} sys=${_sys()}');
      // תוכן העניינים: הכותרת הנוכחית מסומנת.
      panels().close();
      await _pumpFor(tester, const Duration(seconds: 2));
      await openToc();
      final tiles = find.byWidgetPredicate(
        (w) => w.runtimeType.toString() == 'NavTreeTile',
      );
      final selectedTiles = find.byWidgetPredicate(
        (w) =>
            w.runtimeType.toString() == 'NavTreeTile' &&
            (w as dynamic).isSelected == true,
      );
      _log('toc tiles=${tiles.evaluate().length} '
          'selected tiles=${selectedTiles.evaluate().length}');
      await _shot(tester, '$state-toc');
      await _audit(tester, '$state-toc');
      // ריחוף מעל הכותרת הנבחרת ומעל כותרת אחרת.
      if (selectedTiles.evaluate().isNotEmpty) {
        await hover(selectedTiles.first);
        await _audit(tester, '$state-toc-hover-selected');
        await _shot(tester, '$state-toc-hover-selected');
      }
      final others = find.byWidgetPredicate(
        (w) =>
            w.runtimeType.toString() == 'NavTreeTile' &&
            (w as dynamic).isSelected == false,
      );
      if (others.evaluate().isNotEmpty) {
        await hover(others.first);
        await _audit(tester, '$state-toc-hover-other');
      }
      // פוקוס מקלדת על הכותרת הנבחרת (Tab בתוך העץ).
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await _pumpFor(tester, const Duration(milliseconds: 600));
      await _audit(tester, '$state-toc-tabkey');
      await mouse.moveTo(const Offset(5, 700));
      await _pumpFor(tester, const Duration(milliseconds: 400));
      // הפריט הנבחר בסרגל הניווט, בריחוף.
      final rail = find.byWidgetPredicate(
        (w) =>
            w.runtimeType.toString() == 'NavRailItem' &&
            (w as dynamic).isSelected == true,
      );
      _log('rail selected=${rail.evaluate().length}');
      if (rail.evaluate().isNotEmpty) {
        await hover(rail.first);
        await _audit(tester, '$state-rail-hover');
        await mouse.moveTo(const Offset(5, 700));
        await _pumpFor(tester, const Duration(milliseconds: 400));
      }
      // ספרייה: חיפוש ומעבר בחיצים.
      panels().open(SidePanel.library);
      await _pumpFor(tester, const Duration(seconds: 4));
      await typeInFocused('בראשית');
      await arrows(2);
      await _shot(tester, '$state-library');
      await _audit(tester, '$state-library');
      // איתור מקור.
      panels().open(SidePanel.findRef);
      await _pumpFor(tester, const Duration(seconds: 4));
      await typeInFocused('בראשית א ב');
      await _pumpFor(tester, const Duration(seconds: 4));
      await arrows(1);
      await _shot(tester, '$state-findref');
      await _audit(tester, '$state-findref');
      // לוח הכלים.
      panels().open(SidePanel.tools);
      await _pumpFor(tester, const Duration(seconds: 4));
      await arrows(1);
      await _shot(tester, '$state-tools');
      await _audit(tester, '$state-tools');
      // תוספים.
      panels().open(SidePanel.extensions);
      await _pumpFor(tester, const Duration(seconds: 4));
      await arrows(1);
      await _shot(tester, '$state-plugins');
      await _audit(tester, '$state-plugins');
      panels().close();
      await _pumpFor(tester, const Duration(seconds: 2));
    }

    await captureSet('off');
    String? nightSky;
    for (final scheme in const ['High Contrast #2', 'High Contrast Black', 'High Contrast White', 'High Contrast #1']) {
      _setHc(true, scheme);
      await _waitUntil(tester, _flag, const Duration(seconds: 10));
      await _pumpFor(tester, const Duration(seconds: 3));
      final sys = _sys();
      _log('set "$scheme" flag=${_flag()} sys=$sys');
      if (sys.startsWith('000000/ffffff')) {
        nightSky = scheme;
        break;
      }
    }
    if (nightSky == null) {
      _log('night sky not found');
    } else {
      await captureSet('nightsky');
      final r = _setYellowOnBlack();
      await _pumpFor(tester, const Duration(seconds: 3));
      _log('yellow-on-black ret=$r');
      await captureSet('yellow');
    }
    _setHc(false, '');
    await _waitUntil(tester, () => !_flag(), const Duration(seconds: 10));
    await _pumpFor(tester, const Duration(seconds: 2));
    await _shot(tester, 'offagain-toc');
    _log('done');
  });
}
