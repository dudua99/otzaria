// Local-only probe for #7323 (never committed).
import 'dart:io';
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
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';
import 'package:otzaria/text_book/view/page_shape/utils/page_shape_settings_manager.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _reps = int.fromEnvironment('REPS', defaultValue: 10);

void _note(String s) {
  // ignore: avoid_print
  print('[PROBE] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<void> _waitUntil(WidgetTester tester, bool Function() ok,
    {Duration timeout = const Duration(minutes: 3)}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 100));
  }
}

var _cmdNo = 0;
/// Asks the external xdotool driver to run [cmd] (real X11 input) and waits.
Future<void> _x(WidgetTester tester, String cmd) async {
  final n = ++_cmdNo;
  File('$_dir/cmd_$n.tmp').writeAsStringSync(cmd);
  File('$_dir/cmd_$n.tmp').renameSync('$_dir/cmd_$n.txt');
  await _waitUntil(tester, () => File('$_dir/ack_$n.txt').existsSync(),
      timeout: const Duration(seconds: 30));
}

final _events = <String>[];

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('probe 7323', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    final libPath = await AppPaths.getLibraryPath();
    _note('lib=$libPath');
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final library = await DataRepository.instance.library;
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));

    HardwareKeyboard.instance.addHandler((e) {
      if (e.logicalKey == LogicalKeyboardKey.tab) {
        _events.add('hw:${e.runtimeType}:c${HardwareKeyboard.instance.isControlPressed ? 1 : 0}s${HardwareKeyboard.instance.isShiftPressed ? 1 : 0}');
      }
      return false;
    });
    FocusManager.instance.addLateKeyEventHandler((e) {
      if (e.logicalKey == LogicalKeyboardKey.tab && e is KeyDownEvent) {
        _events.add('late:c${HardwareKeyboard.instance.isControlPressed ? 1 : 0}s${HardwareKeyboard.instance.isShiftPressed ? 1 : 0}');
      }
      return KeyEventResult.ignored;
    });

    final books = library.getAllBooks().whereType<TextBook>().toList();
    TextBook text(String t) => books.firstWhere((b) => b.title == t);
    const sa = 'שולחן ערוך, אורח חיים';
    await PageShapeSettingsManager.saveConfiguration(sa, {
      'left': 'משנה ברורה',
      'right': 'ביאור הלכה',
      'bottom': 'שער הציון',
      'bottomRight': null,
    });
    for (final s in ['left', 'right', 'bottom']) {
      await Settings.setValue<bool>('page_shape_global_visibility_$s', true);
    }
    _note('config ${PageShapeSettingsManager.loadConfiguration(sa)}');
    await windowManager.setSize(const Size(1600, 1000));
    await windowManager.setPosition(Offset.zero);
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    final t0 = TextBookTab(book: text('תהילים'), index: 0);
    final t1 = TextBookTab(
        book: text(sa), index: 2000, splitedView: false, showPageShapeView: true);
    tabs.add(AddTab(t0));
    await _pumpFor(tester, const Duration(seconds: 3));
    tabs.add(AddTab(t1));
    await _pumpFor(tester, const Duration(seconds: 3));
    tabs.add(SetCurrentTab(0));
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('tabs=${tabs.state.tabs.length} current=${tabs.state.currentTabIndex}');
    // hand the X focus to our window
    await _x(tester, 'activate');

    final results = <String, List<int>>{};
    Future<void> round(String variant, int rep) async {
      tabs.add(SetCurrentTab(0));
      await _pumpFor(tester, const Duration(milliseconds: 800));
      _events.clear();
      if (variant != 'hold') await _x(tester, 'key ctrl+Tab');
      await _pumpFor(tester, const Duration(milliseconds: 1500));
      final after1 = variant == 'hold' ? 1 : tabs.state.currentTabIndex;
      if (rep == 0 && variant == 'none') {
        // wait for the page shape + commentators to load (first visit)
        for (var i = 0; i < 40; i++) {
          final st = t1.bloc.state;
          if (st is TextBookLoaded &&
              find.byWidgetPredicate((w) => w is SimpleTextViewer && !w.isMainText).evaluate().length >= 3) {
            break;
          }
          await _pumpFor(tester, const Duration(seconds: 1));
        }
      }
      final viewers = find.byWidgetPredicate((w) => w is SimpleTextViewer && !w.isMainText).evaluate().toList();
      final main = find.byWidgetPredicate((w) => w is SimpleTextViewer && w.isMainText).evaluate().toList();
      Future<void> clickIn(Element? e, {bool drag = false}) async {
        if (e == null) { _note('  missing target'); return; }
        final box = e.renderObject! as RenderBox;
        final r = box.localToGlobal(Offset.zero) & box.size;
        final p = Offset(r.center.dx, r.center.dy);
        _note('  target ${(e.widget as SimpleTextViewer).bookTitle ?? 'main'} rect=$r');
        if (drag) {
          await _x(tester, 'drag ${p.dx.round()} ${p.dy.round()} ${(p.dx - 80).round()} ${p.dy.round()}');
        } else {
          await _x(tester, 'click ${p.dx.round()} ${p.dy.round()}');
        }
        await _pumpFor(tester, const Duration(milliseconds: 600));
      }
      switch (variant) {
        case 'main': await clickIn(main.firstOrNull);
        case 'dragmain': await clickIn(main.firstOrNull, drag: true);
        case 'c0': await clickIn(viewers.elementAtOrNull(0));
        case 'c1': await clickIn(viewers.elementAtOrNull(1));
        case 'c2': await clickIn(viewers.elementAtOrNull(2));
        case 'dragc0': await clickIn(viewers.elementAtOrNull(0), drag: true);
        case 'dragc1': await clickIn(viewers.elementAtOrNull(1), drag: true);
        case 'dragc2': await clickIn(viewers.elementAtOrNull(2), drag: true);
      }
      final pf = FocusManager.instance.primaryFocus;
      _events.add('|');
      await _x(tester, variant == 'hold' ? 'holdkey' : 'key ctrl+shift+Tab');
      await _pumpFor(tester, const Duration(milliseconds: 1200));
      final after2 = tabs.state.currentTabIndex;
      final ok = after1 == 1 && after2 == 0;
      (results[variant] ??= []).add(ok ? 1 : 0);
      _note('$variant#$rep viewers=${viewers.length} afterCtrlTab=$after1 afterCtrlShiftTab=$after2 ${ok ? 'OK' : 'FAIL'} pf=${pf?.debugLabel ?? pf} ev=${_events.join(' ')}');
    }

    for (final v in const String.fromEnvironment('VARS', defaultValue: 'hold,c0,c1,c2,dragc0,dragc1,dragc2').split(',')) {
      for (var i = 0; i < _reps; i++) {
        await round(v, i);
      }
    }
    _note('MATRIX ${results.map((k, v) => MapEntry(k, '${v.where((x) => x == 1).length}/${v.length}'))}');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
