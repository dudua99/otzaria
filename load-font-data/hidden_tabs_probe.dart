// LOCAL measurement probe for load-hidden (never committed to an app PR).
// Real library; 15 text tabs + 2 PDF + a search tab; then, with one text tab
// active, what the hidden tabs still do: rebuilds, timers, UI tasks, frames.
// Heap per tab is read by the host script through the VM service at HTMARK.
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/data_providers/hive_data_provider.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/services/per_book_settings_service.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/text_book_screen.dart';
import 'package:otzaria/tour/models/live_tip.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:path/path.dart' as p;

// ---- counters through the zone (timers by creator, top-level tasks) ----
int _depth = 0;
int tasks = 0;
final timersCreated = <String, int>{};
final timersFired = <String, int>{};
bool _trace = false;

String _creator() {
  final lines = StackTrace.current.toString().split('\n');
  for (final l in lines) {
    if (l.contains('package:otzaria/') ||
        (l.contains('package:') &&
            !l.contains('package:flutter/') &&
            !l.contains('hidden_tabs_probe') &&
            !l.contains('dart:'))) {
      final m = RegExp(r'#\d+\s+(.*)').firstMatch(l);
      return (m?.group(1) ?? l).replaceAll(RegExp(r'\s+'), ' ');
    }
  }
  return lines.length > 3 ? lines[3].trim() : '?';
}

R _top<R>(R Function() f) {
  if (_depth == 0) tasks++;
  _depth++;
  try {
    return f();
  } finally {
    _depth--;
  }
}

final spec = ZoneSpecification(
  run: <R>(self, parent, zone, f) => _top(() => parent.run(zone, f)),
  runUnary: <R, T>(self, parent, zone, f, T a) =>
      _top(() => parent.runUnary(zone, f, a)),
  runBinary: <R, T1, T2>(self, parent, zone, f, T1 a, T2 b) =>
      _top(() => parent.runBinary(zone, f, a, b)),
  createTimer: (self, parent, zone, d, f) {
    if (!_trace) return parent.createTimer(zone, d, f);
    final who = _creator();
    timersCreated[who] = (timersCreated[who] ?? 0) + 1;
    return parent.createTimer(zone, d, () {
      timersFired[who] = (timersFired[who] ?? 0) + 1;
      f();
    });
  },
  createPeriodicTimer: (self, parent, zone, d, f) {
    if (!_trace) return parent.createPeriodicTimer(zone, d, f);
    final who = 'periodic ${d.inMilliseconds}ms ${_creator()}';
    timersCreated[who] = (timersCreated[who] ?? 0) + 1;
    return parent.createPeriodicTimer(zone, d, (t) {
      timersFired[who] = (timersFired[who] ?? 0) + 1;
      f(t);
    });
  },
);

int frames = 0;
final frameBuilds = <double>[];

void out(String tag, Object data) => stdout.writeln('$tag ${jsonEncode(data)}');

Future<void> mark(String name) async {
  if (Platform.environment['HT_NOMARK'] == '1') return;
  stdout.writeln('HTMARK $name');
  // The host takes a heap snapshot (gc) and RSS; wait for its ack file.
  final ack = File('${Platform.environment['HT_OUT']}.ack');
  final clock = Stopwatch()..start();
  while (clock.elapsed < const Duration(seconds: 30)) {
    if (ack.existsSync() && ack.readAsStringSync().trim() == name) return;
    await Future<void>.delayed(const Duration(milliseconds: 50));
  }
}

/// Measures [action] (or [seconds] of idle) with rebuild counts by widget.
Future<void> phase(String name, Future<void> Function() action) async {
  timersCreated.clear();
  timersFired.clear();
  final t0 = tasks;
  final f0 = frames;
  frameBuilds.clear();
  debugProfileBuildsEnabled = true;
  FlutterTimeline.debugCollectionEnabled = true;
  FlutterTimeline.debugReset();
  _trace = true;
  final dirty = <String, int>{};
  if (Platform.environment['HT_DIRTY'] == '1') {
    debugOnRebuildDirtyWidget = (element, builtOnce) {
      if (!element.dirty) return;
      final chain = element.debugGetCreatorChain(14);
      final key = '${element.widget.runtimeType} <= $chain';
      dirty[key] = (dirty[key] ?? 0) + 1;
    };
  }
  final clock = Stopwatch()..start();
  await action();
  // Let the consequences arrive (debounces, async reads).
  await Future<void>.delayed(const Duration(seconds: 2));
  final ms = clock.elapsedMilliseconds;
  _trace = false;
  debugOnRebuildDirtyWidget = null;
  if (dirty.isNotEmpty) {
    final d = dirty.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    out('HTDIRTY', {'phase': name, 'total': dirty.values.fold<int>(0, (a, b) => a + b), 'top': {for (final e in d.take(60)) e.key: e.value}});
  }
  final timings = FlutterTimeline.debugCollect();
  FlutterTimeline.debugCollectionEnabled = false;
  debugProfileBuildsEnabled = false;
  final counts = <String, int>{};
  for (final b in timings.timedBlocks) {
    counts[b.name] = (counts[b.name] ?? 0) + 1;
  }
  final top = counts.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
  // Roots of the rebuild cascades: the outermost block inside each BUILD.
  final blocks = [...timings.timedBlocks]
    ..sort((a, b) => a.start != b.start ? a.start.compareTo(b.start) : b.end.compareTo(a.end));
  final roots = <String, int>{};
  final rootSize = <String, int>{};
  final stack = <TimedBlock>[];
  String? currentRoot;
  for (final b in blocks) {
    while (stack.isNotEmpty && stack.last.end <= b.start) {
      stack.removeLast();
    }
    if (b.name == 'BUILD') {
      stack
        ..clear()
        ..add(b);
      currentRoot = null;
      continue;
    }
    if (stack.length == 1 && stack.first.name == 'BUILD') {
      roots[b.name] = (roots[b.name] ?? 0) + 1;
      currentRoot = b.name;
    }
    if (currentRoot != null) rootSize[currentRoot] = (rootSize[currentRoot] ?? 0) + 1;
    stack.add(b);
  }
  final rootList = rootSize.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
  List<MapEntry<String, int>> sorted(Map<String, int> m) =>
      (m.entries.toList()..sort((a, b) => b.value.compareTo(a.value)));
  out('HTPHASE', {
    'phase': name,
    'ms': ms,
    'frames': frames - f0,
    'buildMsMax': frameBuilds.isEmpty ? 0 : frameBuilds.reduce((a, b) => a > b ? a : b),
    'buildMsSum': frameBuilds.fold<double>(0, (a, b) => a + b),
    'tasks': tasks - t0,
    'builds': counts.values.fold<int>(0, (a, b) => a + b),
    'topBuilds': {for (final e in top.take(40)) e.key: e.value},
    'roots': {for (final e in rootList.take(30)) e.key: '${roots[e.key]}x/${e.value}'},
    'timersCreated': {for (final e in sorted(timersCreated).take(25)) e.key: e.value},
    'timersFired': {for (final e in sorted(timersFired).take(25)) e.key: e.value},
  });
}

Future<void> waitFor(bool Function() ok, String what,
    {Duration timeout = const Duration(seconds: 90)}) async {
  final c = Stopwatch()..start();
  while (!ok()) {
    if (c.elapsed > timeout) throw TimeoutException(what, timeout);
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

Future<void> prepareData(String root) async {
  final settings = await Hive.openBox<dynamic>(HiveCache.keyName, path: root);
  try {
    await settings.putAll({
      'settings_initialized': true,
      SettingsRepository.keyLibraryPath: p.join(root, 'books'),
      SettingsRepository.keyLibraryFolderName: '',
      SettingsRepository.keyIndexPath: p.join(root, 'index'),
      SettingsRepository.keySettingsLanguage: 'he',
      SettingsRepository.keyOfflineMode: true,
      SettingsRepository.keyAutoUpdateIndex: false,
      SettingsRepository.keyIndexUpdateMode: 'off',
      SettingsRepository.keySoftwareAndBookUpdatesEnabled: false,
      SettingsRepository.keyAutoSync: false,
      SettingsRepository.keyIsFullscreen: false,
      SettingsRepository.keyAppCrashReportMode: 'never',
      SettingsRepository.keyFollowSystemTheme: false,
      SettingsRepository.keyDarkMode: false,
      'key-auto-backup-frequency': 'none',
      TourSteps.statusKey: TourSteps.completed,
      'ad_popup_dont_show_again': true,
      LiveTipStorage.resolvedTipsKey:
          LiveTipStorage.encode(LiveTipId.values.toSet()),
      'window_bounds_left': 0.0,
      'window_bounds_top': 0.0,
      'window_bounds_width': 1280.0,
      'window_bounds_height': 800.0,
      'window_is_maximized': false,
    });
  } finally {
    await settings.close();
  }
  AppPaths.configureDataRootPathForProcess(root);
}

const titles = [
  'בראשית', 'שמות', 'ויקרא', 'במדבר', 'דברים', 'תהילים', 'משלי',
  'ברכות', 'שבת', 'עירובין', 'פסחים', 'יומא', 'משנה ברורה',
  'שולחן ערוך אורח חיים', 'מסילת ישרים',
];

// QA (00-C): what each frame after a tab switch shows for [tab]: is it on
// stage (TickerMode), the bloc font size, and the font sizes of the long
// RichTexts painted inside its viewer. Detects an old-font frame.
void watchFrames(String label, TextBookTab tab, int count) {
  var n = 0;
  void cb(Duration _) {
    n++;
    final viewers = find
        .byWidgetPredicate((w) => w is TextBookViewerBloc && identical(w.tab, tab),
            skipOffstage: false)
        .evaluate()
        .toList();
    bool? on;
    final sizes = <double>{};
    if (viewers.isNotEmpty) {
      on = TickerMode.valuesOf(viewers.first).enabled;
      void visit(Element e) {
        final ro = e.renderObject;
        if (e.widget is RichText && ro is RenderParagraph) {
          final t = ro.text.toPlainText();
          if (t.length > 30) {
            double? fs = ro.text.style?.fontSize;
            if (fs == null && ro.text is TextSpan) {
              (ro.text as TextSpan).visitChildren((c) {
                fs ??= c.style?.fontSize;
                return fs == null;
              });
            }
            if (fs != null) sizes.add(fs! * ro.textScaler.scale(1));
          }
        }
        e.visitChildren(visit);
      }
      visit(viewers.first);
    }
    final st = tab.bloc.state;
    out('HTFRAME', {
      'label': label,
      'n': n,
      'viewers': viewers.length,
      'onstage': on,
      'blocFont': st is TextBookLoaded ? st.fontSize : null,
      'paintedFonts': (sizes.toList()..sort()),
    });
    if (n < count) SchedulerBinding.instance.addPostFrameCallback(cb);
  }
  SchedulerBinding.instance.addPostFrameCallback(cb);
  SchedulerBinding.instance.scheduleFrame();
}

void main() {
  runZonedGuarded(() => runZoned(_main, zoneSpecification: spec), (e, s) {
    stderr.writeln('HTERROR $e\n$s');
    exit(1);
  });
}

Future<void> _main() async {
  final env = Platform.environment;
  final binding = WidgetsFlutterBinding.ensureInitialized();
  final tester = LiveWidgetController(binding);
  await prepareData(env['HT_ROOT']!);
  SchedulerBinding.instance.addTimingsCallback((t) {
    frames += t.length;
    frameBuilds.addAll(t.map((f) => f.buildDuration.inMicroseconds / 1000));
  });
  stdout.writeln('HTPID $pid');
  app.main(const []);
  await waitFor(
      () =>
          binding.rootElement != null && find.byType(App).evaluate().isNotEmpty,
      'app',
      timeout: const Duration(minutes: 3));
  final library = await DataRepository.instance.library;
  final context = tester.element(find.byType(App));
  final tabsBloc = context.read<TabsBloc>();
  final settings = context.read<SettingsBloc>();
  await Future<void>.delayed(const Duration(seconds: 10));
  await mark('M0-no-tabs');
  context.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
  final all = library.getAllBooks().whereType<TextBook>().toList();
  final opened = <TextBookTab>[];
  final maxTexts = int.parse(env['HT_TEXTS'] ?? '99');
  for (final title in titles.take(maxTexts)) {
    final book = all.where((b) => b.title == title).firstOrNull;
    if (book == null) {
      stdout.writeln('HTMISSING $title');
      continue;
    }
    final tab = TextBookTab(book: book, index: 0, commentators: const []);
    tabsBloc.add(AddTab(tab));
    await waitFor(
        () => tab.bloc.state is TextBookLoaded && tab.lines.isAttached,
        'book $title');
    await Future<void>.delayed(const Duration(seconds: 2));
    opened.add(tab);
    await mark('M-text-${opened.length}');
  }
  for (final (i, path) in (env['HT_PDFS'] ?? '').split(',').where((s) => s.isNotEmpty).indexed) {
    final tab = PdfBookTab(book: PdfBook(title: 'pdf$i', path: path), pageNumber: 3)
      ..savedLayoutMode = PdfLayoutMode.regularView;
    tabsBloc.add(AddTab(tab));
    await waitFor(() => tab.pdfViewerController.isReady, 'pdf $i');
    await Future<void>.delayed(const Duration(seconds: 3));
    await mark('M-pdf-${i + 1}');
  }
  if (env['HT_SEARCH'] != '0') {
    final search = SearchingTab('חיפוש', 'בראשית ברא');
    tabsBloc.add(AddTab(search));
    await Future<void>.delayed(const Duration(seconds: 4));
    await mark('M-search');
  }

  // Activate the first text tab; everything else is hidden.
  final first = opened.first;
  tabsBloc.add(SetCurrentTab(tabsBloc.state.tabs.indexOf(first)));
  await Future<void>.delayed(const Duration(seconds: 4));
  await mark('M-back-to-first');

  await phase('idle-5s', () => Future<void>.delayed(const Duration(seconds: 5)));
  await phase('scroll-active-30', () async {
    final pos = first.lines.offsetController;
    for (var i = 0; i < 30; i++) {
      await pos.animateScroll(offset: 40, duration: const Duration(milliseconds: 16));
    }
  });
  final size = settings.state.fontSize;
  await phase('font-size-up', () async {
    watchFrames('visible-font-up', first, 6);
    settings.add(UpdateFontSize(size + 2));
  });
  await phase('font-size-back', () async {
    settings.add(UpdateFontSize(size));
  });
  await phase('dark-on', () async => settings.add(const UpdateDarkMode(true)));
  await phase('dark-off', () async => settings.add(const UpdateDarkMode(false)));
  await phase('switch-to-hidden-text', () async {
    tabsBloc.add(SetCurrentTab(tabsBloc.state.tabs.indexOf(opened[opened.length > 7 ? 7 : opened.length - 1])));
  });
  await phase('switch-back', () async {
    tabsBloc.add(SetCurrentTab(tabsBloc.state.tabs.indexOf(first)));
  });
  // The deferred apply: a font change, then the user opens a hidden tab.
  await phase('font-size-up-2', () async {
    settings.add(UpdateFontSize(size + 4));
  });
  await phase('switch-to-hidden-after-font', () async {
    final target = opened[opened.length > 9 ? 9 : opened.length - 1];
    out('HTEXPECT', {'globalFont': settings.state.fontSize});
    watchFrames('after-font', target, 8);
    tabsBloc.add(SetCurrentTab(tabsBloc.state.tabs.indexOf(target)));
  });
  // QA (00-C): the per-tab-zoom / drag-and-back case: global 20->+2->20
  // while a tab is hidden; then show it.
  await phase('drag-and-back-hidden', () async {
    final target = opened[opened.length > 4 ? 4 : opened.length - 1];
    settings.add(UpdateFontSize(size + 6));
    await Future<void>.delayed(const Duration(milliseconds: 300));
    settings.add(UpdateFontSize(size + 4));
    await Future<void>.delayed(const Duration(milliseconds: 300));
    out('HTEXPECT', {'globalFont': settings.state.fontSize});
    watchFrames('drag-back', target, 8);
    tabsBloc.add(SetCurrentTab(tabsBloc.state.tabs.indexOf(target)));
  });
  await phase('font-size-back-2', () async {
    settings.add(UpdateFontSize(size));
  });
  stdout.writeln('HTMINIMIZE');
  await Future<void>.delayed(const Duration(seconds: 2));
  await phase('minimized-idle-5s',
      () => Future<void>.delayed(const Duration(seconds: 5)));
  await mark('M-end');
  stdout.writeln('HTDONE');
  exit(0);
}
