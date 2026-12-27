// LOCAL measurement probe for #7887 (never committed to an app PR branch).
// Emulates the Windows trackpad path: direct_manipulation is polled by a
// re-armed 14 ms timer on the UI thread; every poll delivers one
// PointerPanZoomUpdate with the movement since the previous poll. A busy UI
// thread delays the poll, so the user sees few updates with big jumps.
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/pdf_book/view/pdf_book_screen.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/core/startup_timeline.dart';
import 'package:otzaria/settings/services/per_book_settings_service.dart';
import 'package:pdfrx/pdfrx.dart';

import '../../integration_test/support/perf_fixture.dart';

const _poll = Duration(milliseconds: 14);

Future<void> _wait(bool Function() ready, String what,
    {Duration timeout = const Duration(seconds: 90)}) async {
  final clock = Stopwatch()..start();
  while (!ready()) {
    if (clock.elapsed > timeout) throw TimeoutException(what, timeout);
    await Future<void>.delayed(const Duration(milliseconds: 16));
  }
}

int _pointer = 900;
// Top-level event-loop tasks seen by zone hooks (timers, port messages,
// engine callbacks: frames, pointer packets, platform messages, decodes).
int _depth = 0;
int taskCount = 0;
final _taskKinds = <String, int>{};
bool _countKinds = false;
R _top<R>(String kind, R Function() f) {
  if (_depth == 0) {
    taskCount++;
    if (_countKinds) _taskKinds[kind] = (_taskKinds[kind] ?? 0) + 1;
  }
  _depth++;
  try {
    return f();
  } finally {
    _depth--;
  }
}
final zoneSpec = ZoneSpecification(
  run: <R>(self, parent, zone, f) => _top('run', () => parent.run(zone, f)),
  runUnary: <R, T>(self, parent, zone, f, T a) =>
      _top('unary', () => parent.runUnary(zone, f, a)),
  runBinary: <R, T1, T2>(self, parent, zone, f, T1 a, T2 b) =>
      _top('binary', () => parent.runBinary(zone, f, a, b)),
);
Object? _semantics;
int semUpdates = 0;
int semChanged = 0;
int semNodes = 0;
Map<int, int> _semPrev = {};
void _onSemantics() {
  final owner = RendererBinding.instance.rootPipelineOwner;
  SemanticsNode? root;
  void find(PipelineOwner o) {
    root ??= o.semanticsOwner?.rootSemanticsNode;
    o.visitChildren(find);
  }
  find(owner);
  if (root == null) return;
  semUpdates++;
  final now = <int, int>{};
  void walk(SemanticsNode n) {
    final d = n.getSemanticsData();
    now[n.id] = Object.hash(n.rect, n.transform, d.label, d.value, d.flagsCollection, d.actions, d.scrollPosition, n.childrenCount);
    n.visitChildren((c) {
      walk(c);
      return true;
    });
  }
  walk(root!);
  var changed = 0;
  now.forEach((id, h) {
    if (_semPrev[id] != h) changed++;
  });
  semChanged += changed;
  semNodes = now.length;
  _semPrev = now;
}
double Function()? scrollReader;
String Function()? stateReader;

/// One two-finger gesture: [duration] long, [speed] px/ms, polled like
/// Windows. Returns stats of the poll intervals and the frames.
Future<Map<String, Object?>> pan(String label, Offset at,
    {Duration duration = const Duration(seconds: 3),
    double speed = 0.25,
    double sign = -1}) async {
  stdout.writeln('PANSTART $label');
  await Future<void>.delayed(const Duration(milliseconds: 250));
  final tasksBefore = taskCount;
  final semBefore = semUpdates;
  final semChangedBefore = semChanged;
  final frames = <FrameTiming>[];
  void onTimings(List<FrameTiming> t) => frames.addAll(t);
  SchedulerBinding.instance.addTimingsCallback(onTimings);
  final before = scrollReader?.call();
  final pointer = ++_pointer;
  final gestures = GestureBinding.instance;
  gestures.handlePointerEvent(PointerPanZoomStartEvent(
      pointer: pointer, position: at, timeStamp: Duration.zero));
  final intervals = <double>[];
  final trace = <String>[];
  final clock = Stopwatch()..start();
  var last = 0;
  var total = Offset.zero;
  final done = Completer<void>();
  void tick() {
    final now = clock.elapsedMicroseconds;
    final dtMs = (now - last) / 1000;
    last = now;
    intervals.add(dtMs);
    if (trace.length < 400) {
      trace.add('${(now / 1000).round()}:${scrollReader?.call().round()}');
    }
    final delta = Offset(0, sign * speed * dtMs);
    total += delta;
    gestures.handlePointerEvent(PointerPanZoomUpdateEvent(
      pointer: pointer,
      position: at,
      pan: total,
      panDelta: delta,
      timeStamp: Duration(microseconds: now),
    ));
    if (clock.elapsed >= duration) {
      done.complete();
    } else {
      Timer(_poll, tick);
    }
  }

  Timer(_poll, tick);
  await done.future;
  final tasks = taskCount - tasksBefore;
  gestures.handlePointerEvent(PointerPanZoomEndEvent(
      pointer: pointer,
      position: at,
      timeStamp: Duration(microseconds: clock.elapsedMicroseconds)));
  await Future<void>.delayed(const Duration(milliseconds: 300));
  SchedulerBinding.instance.removeTimingsCallback(onTimings);
  final sorted = [...intervals]..sort();
  double q(double f) => sorted[(f * (sorted.length - 1)).round()];
  final blocked = intervals.fold<double>(
      0, (s, d) => s + (d > 14 ? d - 14 : 0));
  final builds = frames.map((f) => f.buildDuration.inMicroseconds / 1000).toList()
    ..sort();
  final rasters =
      frames.map((f) => f.rasterDuration.inMicroseconds / 1000).toList()..sort();
  double fq(List<double> l, double f) =>
      l.isEmpty ? 0 : l[(f * (l.length - 1)).round()];
  final result = <String, Object?>{
    'label': label,
    'polls': intervals.length,
    'tasksPerSec': tasks / (duration.inMilliseconds / 1000),
    'semUpdates': semUpdates - semBefore,
    'semChangedNodes': semChanged - semChangedBefore,
    'semTreeNodes': semNodes,
    'expectedPolls': duration.inMilliseconds ~/ 14,
    'intervalP50': q(.5),
    'intervalP90': q(.9),
    'intervalMax': sorted.last,
    'gaps>50': intervals.where((d) => d > 50).length,
    'gaps>100': intervals.where((d) => d > 100).length,
    'blockedMsTotal': blocked,
    'blockedShare': blocked / duration.inMilliseconds,
    'frames': frames.length,
    'buildP50': fq(builds, .5),
    'buildP90': fq(builds, .9),
    'buildMax': fq(builds, 1),
    'rasterP50': fq(rasters, .5),
    'rasterMax': fq(rasters, 1),
    'movedPx': total.dy,
    'viewMoved': before == null ? null : scrollReader!() - before,
    'semantics': _semantics != null,
    'state': stateReader?.call(),
    'trace': trace.join(' '),
  };
  stdout.writeln('PANPROBE ${jsonEncode(result)}');
  return result;
}

Future<void> idle(String label) async {
  final before = taskCount;
  final frames = <FrameTiming>[];
  void onTimings(List<FrameTiming> t) => frames.addAll(t);
  SchedulerBinding.instance.addTimingsCallback(onTimings);
  await Future<void>.delayed(const Duration(seconds: 3));
  SchedulerBinding.instance.removeTimingsCallback(onTimings);
  stdout.writeln('PANIDLE ${jsonEncode({'label': label, 'tasksPerSec': (taskCount - before) / 3, 'frames': frames.length})}');
}

Offset _centerOf(Finder f, WidgetController t) => t.getCenter(f.first);

void main() {
  runZonedGuarded(() => runZoned(_main, zoneSpecification: zoneSpec), (e, s) {
    stderr.writeln('PANPROBE_ERROR $e\n$s');
    exit(1);
  });
}

Future<void> _main() async {
  {
    final binding = WidgetsFlutterBinding.ensureInitialized();
    if (Platform.environment['PAN_SEMANTICS'] == '1') {
      // Windows: MSCTF turns semantics on for every user (notes/win-hidden.md).
      _semantics = binding.ensureSemantics();
      binding.addSemanticsEnabledListener(() {});
      SchedulerBinding.instance.addPersistentFrameCallback((_) {
        SchedulerBinding.instance.addPostFrameCallback((_) => _onSemantics());
      });
    }
    final tester = LiveWidgetController(binding);
    final env = Platform.environment;
    final root = Directory(env['PERF_DATA_DIR']!);
    final fixture = PerfFixture(root);
    if (!File('${root.path}/.otzaria-perf-fixture').existsSync()) {
      await fixture.prepare(preparationOnly: true);
    }
    await fixture.prepare(preparationOnly: false);
    app.main(const []);
    await _wait(
        () =>
            binding.rootElement != null &&
            find.byType(App).evaluate().isNotEmpty &&
            StartupTimeline.instance.toJson()['revealMs'] != null,
        'app');
    await Future<void>.delayed(const Duration(seconds: 3));
    final context = tester.element(find.byType(App));
    final tabs = context.read<TabsBloc>();
    final library = await DataRepository.instance.library;
    final rounds = int.parse(env['PAN_ROUNDS'] ?? '3');
    final which = (env['PAN_WHICH'] ?? 'text,pdf').split(',');

    if (which.contains('text')) {
      final book = library
          .getAllBooks()
          .whereType<TextBook>()
          .singleWhere((b) => b.title == perfBooks.keys.last);
      final tab = TextBookTab(
          book: book,
          index: 1,
          commentators: const [],
          splitedView: false,
          showPageShapeView: false);
      context.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      tabs.add(AddTab(tab));
      await _wait(
          () =>
              tab.bloc.state is TextBookLoaded &&
              tab.lines.isAttached &&
              !tab.lines.isNavigating,
          'text');
      await Future<void>.delayed(const Duration(seconds: 3));
      scrollReader = () => tab.lines.position.value?.visibleLines.first.toDouble() ?? -1;
      final at = Offset(binding.renderViews.first.size.width / 2,
          binding.renderViews.first.size.height / 2);
      await idle('text.idle');
      for (var i = 0; i < rounds; i++) {
        await pan('text.steady', at);
        await Future<void>.delayed(const Duration(seconds: 1));
      }
      tabs.add(CloseAllTabs());
      await _wait(() => tabs.state.tabs.isEmpty, 'closed');
      await Future<void>.delayed(const Duration(seconds: 2));
    }

    if (which.contains('pdf')) {
      final path = env['PAN_PDF'] ?? fixture.pdfPath;
      final tab = PdfBookTab(
          book: PdfBook(title: 'מדידה', path: path),
          pageNumber: int.parse(env['PAN_PAGE'] ?? '1'))
        ..savedLayoutMode = PdfLayoutMode.regularView;
      context.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      tabs.add(AddTab(tab));
      await _wait(
          () =>
              find.byType(PdfBookScreen).evaluate().isNotEmpty &&
              tab.pdfViewerController.isReady,
          'pdf ready');
      final at = _centerOf(find.byType(PdfViewer), tester);
      scrollReader = () => tab.pdfViewerController.visibleRect.top;
      stateReader = () =>
          '${tab.pdfViewerController.pageNumber} ${tab.pdfViewerController.visibleRenderState.value.name} '
          'overlay=${find.byType(RawGestureDetector).evaluate().length}';
      // Right after open (the report: short gestures lost).
      await pan('pdf.justOpened', at, duration: const Duration(seconds: 2));
      await Future<void>.delayed(const Duration(seconds: 4));
      await idle('pdf.idle');
      for (var i = 0; i < rounds; i++) {
        await pan('pdf.steady', at);
        await Future<void>.delayed(const Duration(seconds: 1));
      }
      // Faster gesture: more pages enter per second.
      for (var i = 0; i < rounds; i++) {
        await pan('pdf.fast', at, speed: 1.5, sign: i.isEven ? 1 : -1);
        await Future<void>.delayed(const Duration(seconds: 1));
      }
    }
    stdout.writeln('PANPROBE_DONE');
    exit(0);
  }
}
