// The action probe: measures what one user action costs in the real app.
// A scenario file is a short list of [ProbeAction]s and a `main` that calls
// [runActionProbe]; tool/perf_probe/run_action_probe.sh builds it once in
// profile mode and launches it as many times as asked.
// See tool/perf_probe/ACTION_PROBE.md.

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart'
    show PointerDeviceKind, kSecondaryMouseButton;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:hive_ce/hive.dart';
import 'package:otzaria/data/data_providers/hive_data_provider.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tour/models/live_tip.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:path/path.dart' as p;

import 'perf_fixture.dart' show PerfFixture;

import 'perf_recorder.dart' show frameBuildEpochUs;

/// One measured user action.
///
/// [setup] and [reset] are not measured. [act] sends the event (tap, key,
/// text). [expect] finds the content the user waits for; the action is done
/// for "content" when it is on screen.
class ProbeAction {
  const ProbeAction(
    this.name, {
    required this.act,
    required this.expect,
    this.setup,
    this.reset,
  });

  final String name;
  final Future<void> Function(ProbeContext c)? setup;
  final Future<void> Function(ProbeContext c) act;
  final Finder Function(ProbeContext c) expect;
  final Future<void> Function(ProbeContext c)? reset;
}

/// What a scenario step can use.
class ProbeContext {
  ProbeContext(this.tester);

  /// A [LiveWidgetController] on the app's own binding: no test binding, no
  /// forced frames, no semantics tree unless the platform asks for it.
  final LiveWidgetController tester;

  BuildContext get appContext => tester.element(find.byType(App));
  TabsBloc get tabs => appContext.read<TabsBloc>();

  /// A mouse click (the app is a desktop app).
  Future<void> tap(Finder finder) => tester.tap(
    finder.first,
    kind: PointerDeviceKind.mouse,
    warnIfMissed: false,
  );

  Future<void> rightClick(Finder finder) => tester.tap(
    finder.first,
    buttons: kSecondaryMouseButton,
    kind: PointerDeviceKind.mouse,
    warnIfMissed: false,
  );

  /// Types [text] as the platform's text input would: focus the field, then
  /// one editing-value update (onChanged runs as for a real user).
  Future<void> enterText(Finder finder, String text) async {
    final field = find.descendant(
      of: finder.first,
      matching: find.byType(EditableText),
      matchRoot: true,
    );
    final state = tester.state<EditableTextState>(field.first);
    state.widget.focusNode.requestFocus();
    await Future<void>.delayed(const Duration(milliseconds: 50));
    state.updateEditingValue(
      TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      ),
    );
  }

  Future<void> key(
    LogicalKeyboardKey key, {
    bool control = false,
    bool shift = false,
  }) async {
    if (control) await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    if (shift) await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyEvent(key);
    if (shift) await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    if (control) await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
  }

  Future<TextBook> textBook(String title) async {
    final library = await DataRepository.instance.library;
    return library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == title,
    );
  }

  /// Opens [title] in a new tab through the tabs bloc (setup, not an action).
  Future<TextBookTab> openBook(String title) async {
    final tab = TextBookTab(
      book: await textBook(title),
      index: 0,
      commentators: const [],
    );
    tabs.add(AddTab(tab));
    // A tab loads when the reader shows it: go to the reader.
    final reading = find.descendant(
      of: find.ancestor(
        of: find.text('עיון'),
        matching: find.byType(NavRailItem),
      ),
      matching: find.byType(IconButton),
    );
    if (reading.evaluate().isNotEmpty) await tap(reading);
    await waitFor(
      () => tab.bloc.state is TextBookLoaded && tab.lines.isAttached,
      'book $title',
    );
    return tab;
  }

  Future<void> closeAllTabs() async {
    tabs.add(CloseAllTabs());
    await settle();
  }

  /// Waits without asking for frames (frames come from the app only).
  Future<void> waitFor(
    bool Function() ready,
    String what, {
    Duration timeout = const Duration(seconds: 60),
  }) async {
    final clock = Stopwatch()..start();
    while (!ready()) {
      if (clock.elapsed > timeout) {
        throw TimeoutException('waiting for $what', timeout);
      }
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
  }

  /// Waits until nothing was drawn for [quiet] (max [timeout]).
  Future<void> settle({
    Duration quiet = const Duration(milliseconds: 300),
    Duration timeout = const Duration(seconds: 5),
  }) => _Frames.instance.waitQuiet(quiet, timeout);
}

/// Collects every FrameTiming of the process.
class _Frames {
  _Frames._() {
    SchedulerBinding.instance.addTimingsCallback((frames) {
      all.addAll(frames);
      lastFrameUs = DateTime.now().microsecondsSinceEpoch;
      if (all.length > 50000) all.removeRange(0, 25000);
    });
  }

  static final instance = _Frames._();
  final all = <FrameTiming>[];
  int lastFrameUs = 0;

  Future<void> waitQuiet(Duration quiet, Duration timeout) async {
    final clock = Stopwatch()..start();
    final startFrames = all.length;
    try {
      await _waitQuiet(quiet, timeout, clock);
    } finally {
      if (clock.elapsed >= timeout) {
        probeLog(
          'settle timed out after ${timeout.inSeconds} s: '
          '${all.length - startFrames} frames, '
          'scheduled=${SchedulerBinding.instance.hasScheduledFrame}',
        );
      }
    }
  }

  Future<void> _waitQuiet(
    Duration quiet,
    Duration timeout,
    Stopwatch clock,
  ) async {
    while (clock.elapsed < timeout) {
      await Future<void>.delayed(const Duration(milliseconds: 50));
      final now = DateTime.now().microsecondsSinceEpoch;
      if (now - lastFrameUs >= quiet.inMicroseconds &&
          !SchedulerBinding.instance.hasScheduledFrame) {
        return;
      }
    }
  }
}

/// CPU, memory and I/O of the process and its children, from /proc.
class ProcSnapshot {
  ProcSnapshot._(
    this.cpuMs,
    this.rssKb,
    this.readBytes,
    this.writeBytes,
    this.syscr,
    this.syscw,
    this.ctxSwitches,
  );

  final double cpuMs;
  final int rssKb;
  final int readBytes, writeBytes, syscr, syscw, ctxSwitches;

  static final _ticks = _clockTicks();

  static int _clockTicks() {
    try {
      final r = Process.runSync('getconf', ['CLK_TCK']);
      return int.parse((r.stdout as String).trim());
    } catch (_) {
      return 100;
    }
  }

  static List<String>? _statFields(String pidDir) {
    try {
      final stat = File('$pidDir/stat').readAsStringSync();
      return stat.substring(stat.lastIndexOf(')') + 2).split(' ');
    } catch (_) {
      return null;
    }
  }

  /// This process and every descendant (WebKit helpers, workers).
  static List<int> tree() {
    // A process that exits during the listing fails the whole listSync.
    for (var attempt = 1; ; attempt++) {
      try {
        return _tree();
      } on FileSystemException {
        if (attempt == 5) rethrow;
      }
    }
  }

  static List<int> _tree() {
    final children = <int, List<int>>{};
    for (final entry in Directory('/proc').listSync(followLinks: false)) {
      final id = int.tryParse(p.basename(entry.path));
      if (id == null) continue;
      final fields = _statFields(entry.path);
      if (fields == null) continue;
      children.putIfAbsent(int.parse(fields[1]), () => []).add(id);
    }
    final out = <int>[pid];
    for (var i = 0; i < out.length; i++) {
      out.addAll(children[out[i]] ?? const []);
    }
    return out;
  }

  static ProcSnapshot take() {
    var ticks = 0, rss = 0, rb = 0, wb = 0, cr = 0, cw = 0, ctx = 0;
    for (final id in tree()) {
      final dir = '/proc/$id';
      final f = _statFields(dir);
      if (f == null) continue;
      ticks += int.parse(f[11]) + int.parse(f[12]);
      try {
        for (final line in File('$dir/status').readAsLinesSync()) {
          if (line.startsWith('VmRSS:')) rss += _kb(line);
          if (line.contains('ctxt_switches:')) ctx += _kb(line);
        }
        for (final line in File('$dir/io').readAsLinesSync()) {
          final v = int.parse(line.split(':').last.trim());
          if (line.startsWith('read_bytes')) rb += v;
          if (line.startsWith('write_bytes')) wb += v;
          if (line.startsWith('syscr')) cr += v;
          if (line.startsWith('syscw')) cw += v;
        }
      } catch (_) {}
    }
    return ProcSnapshot._(ticks * 1000 / _ticks, rss, rb, wb, cr, cw, ctx);
  }

  static int _kb(String line) =>
      int.parse(line.split(':').last.trim().split(' ').first);
}

/// A procfs/cgroup counter file kept open and re-read from offset 0.
class _CounterFile {
  _CounterFile(String path) {
    try {
      _file = File(path).openSync();
    } catch (_) {}
  }
  RandomAccessFile? _file;
  bool get ok => _file != null;

  String read() {
    final f = _file;
    if (f == null) return '';
    try {
      f.setPositionSync(0);
      return String.fromCharCodes(f.readSync(512));
    } catch (_) {
      return '';
    }
  }

  void close() {
    try {
      _file?.closeSync();
    } catch (_) {}
    _file = null;
  }
}

/// The cgroup v1 cpu controller directory of this process, or null.
String? _cpuCgroupDir() {
  try {
    for (final line in File('/proc/self/cgroup').readAsLinesSync()) {
      final parts = line.split(':');
      if (parts.length < 3) continue;
      if (parts[1].split(',').contains('cpu')) {
        return '/sys/fs/cgroup/cpu${parts[2] == '/' ? '' : parts[2]}';
      }
      if (parts[0] == '0' && parts[1].isEmpty) {
        final v2 = '/sys/fs/cgroup/unified${parts[2]}';
        if (File('$v2/cpu.stat').existsSync()) return v2;
      }
    }
  } catch (_) {}
  return null;
}

/// Longest stretch in which the UI isolate's event loop did not run, and
/// what the UI thread did meanwhile: ran (its own CPU), waited runnable for a
/// core (run-queue wait), or slept/blocked (the rest); plus how long the
/// process's cgroup was throttled by the CPU quota in that stretch.
class _LagSampler {
  Timer? _timer;
  final _clock = Stopwatch();
  int _last = 0;
  int maxGapUs = 0;
  int maxGapEndUs = 0;
  int gapRunUs = 0, gapWaitUs = 0, gapThrottledUs = 0;
  int uiCpuUs = 0;
  int stalls100 = 0;
  _CounterFile? _sched;
  _CounterFile? _cg;
  int _run0 = 0, _run = 0, _wait = 0, _thr = 0;

  static List<int> _schedstat(_CounterFile f) {
    final v = f.read().trim().split(' ');
    if (v.length < 2) return const [0, 0];
    return [int.tryParse(v[0]) ?? 0, int.tryParse(v[1]) ?? 0];
  }

  static int _throttledNs(_CounterFile? f) {
    if (f == null) return 0;
    for (final line in f.read().split('\n')) {
      if (line.startsWith('throttled_time ')) {
        return int.tryParse(line.substring(15).trim()) ?? 0;
      }
      if (line.startsWith('throttled_usec ')) {
        return (int.tryParse(line.substring(15).trim()) ?? 0) * 1000;
      }
    }
    return 0;
  }

  void start() {
    maxGapUs = 0;
    maxGapEndUs = 0;
    gapRunUs = gapWaitUs = gapThrottledUs = 0;
    stalls100 = 0;
    uiCpuUs = 0;
    _sched = _CounterFile('/proc/thread-self/schedstat');
    final dir = _cpuCgroupDir();
    _cg = dir == null ? null : _CounterFile('$dir/cpu.stat');
    if (_cg != null && !_cg!.ok) _cg = null;
    var s = _schedstat(_sched!);
    _run0 = _run = s[0];
    _wait = s[1];
    _thr = _throttledNs(_cg);
    _clock
      ..reset()
      ..start();
    _last = 0;
    _timer = Timer.periodic(const Duration(milliseconds: 2), (_) {
      final now = _clock.elapsedMicroseconds;
      final gap = now - _last - 2000;
      s = _schedstat(_sched!);
      final thr = _throttledNs(_cg);
      if (gap > 100000) stalls100++;
      if (gap > maxGapUs) {
        maxGapUs = gap;
        maxGapEndUs = now;
        gapRunUs = (s[0] - _run) ~/ 1000;
        gapWaitUs = (s[1] - _wait) ~/ 1000;
        gapThrottledUs = (thr - _thr) ~/ 1000;
      }
      _run = s[0];
      _wait = s[1];
      _thr = thr;
      _last = now;
    });
  }

  void stop() {
    if (_timer == null) return;
    _timer?.cancel();
    _timer = null;
    final s = _sched == null ? const [0, 0] : _schedstat(_sched!);
    uiCpuUs = (s[0] - _run0) ~/ 1000;
    _sched?.close();
    _cg?.close();
  }
}

/// One measured sample of an action.
class ProbeSample {
  ProbeSample(this.action, this.phase, this.repetition);
  final String action;
  final String phase;
  final int repetition;
  double? reactionMs, contentMs, quietMs;
  double uiBlockMs = 0;
  double? lagMs, lagAtMs, lagRunMs, lagWaitMs, lagThrottledMs, uiCpuMs;
  double? maxBuildMs, maxRasterMs;
  int? stalls100;
  int frames = 0, over16 = 0, over50 = 0;
  int? rebuilds;
  double cpuMs = 0;
  int rssKb = 0, readKb = 0, writeKb = 0, syscr = 0, syscw = 0;
  String? error;

  static const columns = [
    'action',
    'phase',
    'rep',
    'reaction_ms',
    'content_ms',
    'quiet_ms',
    'ui_block_ms',
    'frames',
    'frames_over16',
    'frames_over50',
    'rebuilds',
    'cpu_ms',
    'rss_mb',
    'read_kb',
    'write_kb',
    'syscr',
    'syscw',
    'error',
    'lag_ms',
    'lag_at_ms',
    'lag_run_ms',
    'lag_wait_ms',
    'lag_throttled_ms',
    'ui_cpu_ms',
    'max_build_ms',
    'max_raster_ms',
    'stalls_over100',
  ];

  List<Object?> get row => [
    action,
    phase,
    repetition,
    _f(reactionMs),
    _f(contentMs),
    _f(quietMs),
    _f(uiBlockMs),
    frames,
    over16,
    over50,
    rebuilds ?? '',
    _f(cpuMs),
    (rssKb / 1024).toStringAsFixed(1),
    readKb,
    writeKb,
    syscr,
    syscw,
    error ?? '',
    _f(lagMs),
    _f(lagAtMs),
    _f(lagRunMs),
    _f(lagWaitMs),
    _f(lagThrottledMs),
    _f(uiCpuMs),
    _f(maxBuildMs),
    _f(maxRasterMs),
    stalls100 ?? '',
  ];

  static String _f(double? v) => v == null ? '' : v.toStringAsFixed(1);
}

void probeLog(String line) {
  // ignore: avoid_print
  print(
    '[action-probe] ${DateTime.now().toIso8601String().substring(11, 23)} $line',
  );
}

String _env(String name, String fallback) =>
    Platform.environment[name] ?? fallback;

/// Measures [action] once.
Future<ProbeSample> measureAction(
  ProbeContext c,
  ProbeAction action, {
  required String phase,
  required int repetition,
  bool countBuilds = false,
  Duration contentTimeout = const Duration(seconds: 30),
}) async {
  final sample = ProbeSample(action.name, phase, repetition);
  try {
    probeLog('${action.name}: setup');
    await action.setup?.call(c);
    await c.settle(timeout: const Duration(seconds: 8));
  } catch (e) {
    sample.error = 'setup: ${'$e'.split('\n').first}';
    probeLog('${action.name}: ${sample.error}');
    dumpScreen();
    return sample;
  }
  probeLog('${action.name}: act');

  final frames = _Frames.instance;
  final lag = _LagSampler();
  if (countBuilds) {
    debugProfileBuildsEnabled = true;
    FlutterTimeline.debugCollectionEnabled = true;
    FlutterTimeline.debugReset();
  }
  final before = ProcSnapshot.take();
  final firstFrame = frames.all.length;
  int? foundUs;
  var watching = true;
  void watch(Duration _) {
    if (!watching) return;
    if (foundUs == null && action.expect(c).evaluate().isNotEmpty) {
      foundUs = DateTime.now().microsecondsSinceEpoch;
    }
    SchedulerBinding.instance.addPostFrameCallback(watch);
  }

  lag.start();
  final t0 = DateTime.now().microsecondsSinceEpoch;
  SchedulerBinding.instance.addPostFrameCallback(watch);
  try {
    await action.act(c);
    final clock = Stopwatch()..start();
    while (foundUs == null && clock.elapsed < contentTimeout) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    if (foundUs == null) sample.error = 'content not found';
    // Quiet: 300 ms with no frame and CPU under 5%.
    if (_env('ACTION_PROBE_QUIET_NO_LAG', '0') == '1') lag.stop();
    var quietAt = 0;
    var cpuMark = ProcSnapshot.take().cpuMs;
    final quietClock = Stopwatch()..start();
    while (quietClock.elapsed < const Duration(seconds: 15)) {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      final now = DateTime.now().microsecondsSinceEpoch;
      final cpu = ProcSnapshot.take().cpuMs;
      final noFrames =
          now - frames.lastFrameUs >= 300000 || frames.lastFrameUs < t0;
      if (noFrames &&
          !SchedulerBinding.instance.hasScheduledFrame &&
          cpu - cpuMark < 15) {
        quietAt = now - 300000;
        break;
      }
      cpuMark = cpu;
    }
    if (quietAt > 0) sample.quietMs = (quietAt - t0) / 1000;
  } catch (e) {
    sample.error = '$e'.split('\n').first;
    dumpScreen();
  } finally {
    watching = false;
    lag.stop();
  }
  final after = ProcSnapshot.take();
  if (countBuilds) {
    final timings = FlutterTimeline.debugCollect();
    // Widget builds are named by their type; framework phases are in capitals.
    final phaseName = RegExp(r'^[A-Z _]+$');
    sample.rebuilds = timings.timedBlocks
        .where((b) => !phaseName.hasMatch(b.name) && b.name != 'Animate')
        .length;
    FlutterTimeline.debugCollectionEnabled = false;
    debugProfileBuildsEnabled = false;
    // Which widget types were built (all, by count): tells what an action rebuilt.
    final counts = <String, int>{};
    for (final b in timings.timedBlocks) {
      if (phaseName.hasMatch(b.name) || b.name == 'Animate') continue;
      counts[b.name] = (counts[b.name] ?? 0) + 1;
    }
    final top = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    probeLog(
      '${action.name}: built ${sample.rebuilds}: '
      '${top.map((e) => '${e.key}=${e.value}').join(', ')}',
    );
  }

  final window = frames.all.sublist(firstFrame);
  int endOf(FrameTiming f) =>
      f.timestampInMicroseconds(FramePhase.rasterFinishWallTime);
  final after0 = window.where((f) => frameBuildEpochUs(f) >= t0).toList();
  if (after0.isNotEmpty) {
    sample.reactionMs = (endOf(after0.first) - t0) / 1000;
  }
  if (foundUs != null) {
    final drawn = window.where((f) => frameBuildEpochUs(f) <= foundUs!);
    sample.contentMs = drawn.isEmpty
        ? (foundUs! - t0) / 1000
        : (endOf(drawn.last) - t0) / 1000;
  }
  sample.frames = after0.length;
  sample.over16 = after0.where((f) => f.totalSpan.inMilliseconds > 16).length;
  sample.over50 = after0.where((f) => f.totalSpan.inMilliseconds > 50).length;
  final maxBuild = after0.fold<int>(
    0,
    (m, f) =>
        f.buildDuration.inMicroseconds > m ? f.buildDuration.inMicroseconds : m,
  );
  sample.uiBlockMs = (lag.maxGapUs > maxBuild ? lag.maxGapUs : maxBuild) / 1000;
  final maxRaster = after0.fold<int>(
    0,
    (m, f) => f.rasterDuration.inMicroseconds > m
        ? f.rasterDuration.inMicroseconds
        : m,
  );
  sample.lagMs = lag.maxGapUs / 1000;
  sample.lagAtMs = lag.maxGapEndUs / 1000;
  sample.lagRunMs = lag.gapRunUs / 1000;
  sample.lagWaitMs = lag.gapWaitUs / 1000;
  sample.lagThrottledMs = lag.gapThrottledUs / 1000;
  sample.uiCpuMs = lag.uiCpuUs / 1000;
  sample.maxBuildMs = maxBuild / 1000;
  sample.maxRasterMs = maxRaster / 1000;
  sample.stalls100 = lag.stalls100;
  sample.cpuMs = after.cpuMs - before.cpuMs;
  sample.rssKb = after.rssKb;
  sample.readKb = (after.readBytes - before.readBytes) ~/ 1024;
  sample.writeKb = (after.writeBytes - before.writeBytes) ~/ 1024;
  sample.syscr = after.syscr - before.syscr;
  sample.syscw = after.syscw - before.syscw;
  try {
    await action.reset?.call(c);
  } catch (e) {
    probeLog('${action.name}: reset failed: $e');
  }
  return sample;
}

/// Per-thread CPU of this process: name → ms.
Map<String, double> _threadCpu() {
  final out = <String, double>{};
  for (final t in Directory('/proc/self/task').listSync()) {
    try {
      final name = File('${t.path}/comm').readAsStringSync().trim();
      final stat = File('${t.path}/stat').readAsStringSync();
      final f = stat.substring(stat.lastIndexOf(')') + 2).split(' ');
      final ms =
          (int.parse(f[11]) + int.parse(f[12])) * 1000 / ProcSnapshot._ticks;
      out[name] = (out[name] ?? 0) + ms;
    } catch (_) {}
  }
  return out;
}

/// The app open on a book, nothing pressed, for [seconds].
Future<Map<String, Object?>> measureIdle(ProbeContext c, int seconds) async {
  await c.settle(timeout: const Duration(seconds: 8));
  final frames = _Frames.instance;
  final first = frames.all.length;
  final before = ProcSnapshot.take();
  final threadsBefore = _threadCpu();
  await Future<void>.delayed(Duration(seconds: seconds));
  final after = ProcSnapshot.take();
  final threadsAfter = _threadCpu();
  final perThread = <String, double>{
    for (final e in threadsAfter.entries)
      if (e.value - (threadsBefore[e.key] ?? 0) > 0)
        e.key: e.value - (threadsBefore[e.key] ?? 0),
  };
  return {
    'seconds': seconds,
    'cpu_ms': after.cpuMs - before.cpuMs,
    'wakeups': after.ctxSwitches - before.ctxSwitches,
    'frames': frames.all.length - first,
    'read_kb': (after.readBytes - before.readBytes) ~/ 1024,
    'write_kb': (after.writeBytes - before.writeBytes) ~/ 1024,
    'rss_mb': after.rssKb / 1024,
    'threads_cpu_ms': perThread,
  };
}

/// Fixed CPU loop, to compare numbers from different machines.
String _readOr(String path) {
  try {
    return File(path).readAsStringSync().trim();
  } catch (_) {
    return '?';
  }
}

double calibrationMs() {
  final clock = Stopwatch()..start();
  var x = 0;
  for (var i = 0; i < 20000000; i++) {
    x = (x * 31 + i) & 0xffffff;
  }
  if (x == -1) debugPrint('');
  return clock.elapsedMicroseconds / 1000;
}

/// Entry point of a scenario file.
///
/// Environment (set by run_action_probe.sh): ACTION_PROBE_OUT (output file,
/// TSV), ACTION_PROBE_WARM (warm repetitions after the cold one, default 3),
/// ACTION_PROBE_IDLE (seconds of the idle measure, 0 = none),
/// ACTION_PROBE_IDLE_BOOK, ACTION_PROBE_COUNT_BUILDS (1 = one extra
/// repetition per action with rebuild counting), ACTION_PROBE_ONLY (comma
/// separated action names).
void runActionProbe(List<ProbeAction> actions) {
  unawaited(
    runZonedGuarded<Future<void>>(
      () async {
        final binding = WidgetsFlutterBinding.ensureInitialized();
        try {
          await _run(actions, LiveWidgetController(binding));
        } catch (error, stack) {
          probeLog('FAILED: $error\n$stack');
          exit(1);
        }
      },
      (error, stack) => probeLog('uncaught: ${'$error'.split('\n').first}'),
    ),
  );
}

Future<void> _run(
  List<ProbeAction> actions,
  LiveWidgetController tester,
) async {
  {
    final out = File(_env('ACTION_PROBE_OUT', '/tmp/action_probe.tsv'));
    final warm = int.parse(_env('ACTION_PROBE_WARM', '3'));
    final idle = int.parse(_env('ACTION_PROBE_IDLE', '0'));
    final countBuilds = _env('ACTION_PROBE_COUNT_BUILDS', '0') == '1';
    final only = _env(
      'ACTION_PROBE_ONLY',
      '',
    ).split(',').where((s) => s.isNotEmpty).toSet();
    final calibration = calibrationMs();
    final sink = out.openWrite(mode: FileMode.append);
    void log(String line) => probeLog(line);

    await _prepareData();
    final launchClock = Stopwatch()..start();
    app.main(const <String>[]);
    final c = ProbeContext(tester);
    _Frames.instance;
    await c.waitFor(
      () =>
          WidgetsBinding.instance.rootElement != null &&
          find.byType(App).evaluate().isNotEmpty,
      'App',
      timeout: const Duration(minutes: 3),
    );
    await DataRepository.instance.library;
    log(
      'app up in ${launchClock.elapsedMilliseconds} ms, '
      'ui thread ${_readOr('/proc/thread-self/comm')} cgroup ${_cpuCgroupDir()}; '
      'calibration ${calibration.toStringAsFixed(1)} ms, '
      'library ${await AppPaths.getLibraryPath()}',
    );
    // Deferred warm-ups of the launch must not fall into the first action.
    await Future<void>.delayed(const Duration(seconds: 10));
    await c.settle(timeout: const Duration(seconds: 8));

    await _logIdleRebuilds();
    if (await out.length() == 0) {
      sink.writeln(
        ['cpu', 'run', 'calibration_ms', ...ProbeSample.columns].join('\t'),
      );
    }
    for (final action in actions) {
      if (only.isNotEmpty && !only.contains(action.name)) continue;
      for (var rep = 0; rep <= warm + (countBuilds ? 1 : 0); rep++) {
        final counting = countBuilds && rep == warm + 1;
        final sample = await measureAction(
          c,
          action,
          phase: counting ? 'builds' : (rep == 0 ? 'cold' : 'warm'),
          repetition: rep,
          countBuilds: counting,
        );
        sink.writeln(
          [
            _env('ACTION_PROBE_CPU', 'normal'),
            _env('ACTION_PROBE_RUN', '1'),
            calibration.toStringAsFixed(1),
            ...sample.row,
          ].join('\t'),
        );
        log(
          '${action.name} ${sample.phase}#$rep '
          'reaction=${sample.reactionMs} content=${sample.contentMs} '
          'quiet=${sample.quietMs} block=${sample.uiBlockMs} '
          'cpu=${sample.cpuMs} lag=${sample.lagMs}@${sample.lagAtMs} '
          'run=${sample.lagRunMs} wait=${sample.lagWaitMs} '
          'throttled=${sample.lagThrottledMs} ui_cpu=${sample.uiCpuMs} '
          'build=${sample.maxBuildMs} raster=${sample.maxRasterMs} '
          '${sample.error ?? ''}',
        );
        await sink.flush();
      }
    }
    if (idle > 0) {
      await c.closeAllTabs();
      await c.openBook(_env('ACTION_PROBE_IDLE_BOOK', 'בראשית'));
      final result = await measureIdle(c, idle);
      File('${out.path}.idle.json').writeAsStringSync(
        const JsonEncoder.withIndent('  ').convert(result),
      );
      log('idle ${jsonEncode(result)}');
    }
    await sink.close();
    log('done');
    exit(0);
  }
}

/// Points the app at its data: the real library prepared by the runner
/// (settings seeded here), or the synthetic library of [PerfFixture].
Future<void> _prepareData() async {
  final root = _env('ACTION_PROBE_DATA_ROOT', '');
  if (root.isEmpty) return;
  if (_env('ACTION_PROBE_DATA', 'real') == 'synthetic') {
    final home = Platform.environment['HOME']!;
    await PerfFixture(
      Directory(p.join(home, 'synthetic')),
    ).prepare(preparationOnly: true);
    return;
  }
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
      LiveTipStorage.resolvedTipsKey: LiveTipStorage.encode(
        LiveTipId.values.toSet(),
      ),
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

/// Which widgets rebuild while nothing is pressed (2 s), top 12 by count.
Future<void> _logIdleRebuilds() async {
  debugProfileBuildsEnabled = true;
  debugProfileLayoutsEnabled = true;
  debugProfilePaintsEnabled = true;
  FlutterTimeline.debugCollectionEnabled = true;
  FlutterTimeline.debugReset();
  final frames = _Frames.instance.all.length;
  await Future<void>.delayed(const Duration(seconds: 2));
  final timings = FlutterTimeline.debugCollect();
  FlutterTimeline.debugCollectionEnabled = false;
  debugProfileBuildsEnabled = false;
  debugProfileLayoutsEnabled = false;
  debugProfilePaintsEnabled = false;
  probeLog(
    'semantics enabled: ${SemanticsBinding.instance.semanticsEnabled}',
  );
  final counts = <String, int>{};
  for (final block in timings.timedBlocks) {
    counts[block.name] = (counts[block.name] ?? 0) + 1;
  }
  final top = counts.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));
  probeLog(
    'idle 2 s: ${_Frames.instance.all.length - frames} frames; builds: '
    '${top.take(30).map((e) => '${e.key}=${e.value}').join(', ')}',
  );
}

/// Logs what is on screen (texts and tooltips that can be hit), so that a
/// failing finder can be fixed from the log.
void dumpScreen() {
  String join(Iterable<String> items) =>
      items.where((t) => t.trim().isNotEmpty).toSet().take(60).join(' | ');
  final texts = find
      .byType(Text)
      .hitTestable()
      .evaluate()
      .map((e) => (e.widget as Text).data ?? '');
  final tips = find
      .byType(Tooltip)
      .evaluate()
      .map((e) => (e.widget as Tooltip).message ?? '');
  probeLog('screen texts: ${join(texts)}');
  probeLog('screen tooltips: ${join(tips)}');
}
