// LOCAL PROBE for load-startup2 - never committed to an app branch.
// Sums the synchronous time that each named load spends on the isolate that
// starts it (every callback of its zone: the first call, await continuations,
// then-callbacks, microtasks, port handlers), plus wall start/end.
import 'dart:async';
import 'dart:convert';
import 'dart:io';

final String? _out = Platform.environment['PROBE_OUT'];
bool get probeOn => _out != null;
final Set<String> probeSkip =
    (Platform.environment['PROBE_SKIP'] ?? '').split(',').toSet();

final Stopwatch _clock = Stopwatch()..start();
final Map<String, Map<String, num>> _rows = {};
int _depth = 0;
Timer? _flush;

Map<String, num> _row(String name) => _rows.putIfAbsent(
  name,
  () => {'sync_us': 0, 'callbacks': 0, 'max_us': 0},
);

void probeMark(String name) {
  if (!probeOn) return;
  _row(name)['at_ms'] = _clock.elapsedMilliseconds;
  _row(name)['epoch_ms'] = DateTime.now().millisecondsSinceEpoch;
  _schedule();
}

void _add(String name, int us) {
  final r = _row(name);
  r['sync_us'] = r['sync_us']! + us;
  r['callbacks'] = r['callbacks']! + 1;
  if (us > r['max_us']!) r['max_us'] = us;
  _schedule();
}

void _schedule() {
  _flush ??= Timer(const Duration(seconds: 1), () {
    _flush = null;
    try {
      File(_out!).writeAsStringSync(
        const JsonEncoder.withIndent(' ').convert(_rows),
      );
    } catch (_) {}
  });
}

R _timed<R>(String name, R Function() f) {
  if (_depth > 0) return f();
  _depth++;
  final sw = Stopwatch()..start();
  try {
    return f();
  } finally {
    _depth--;
    _add(name, sw.elapsedMicroseconds);
  }
}

/// Runs [body] in a zone that times every callback of [name] on this isolate.
Future<T> probeLoad<T>(String name, Future<T> Function() body) {
  if (!probeOn) return body();
  final r = _row(name);
  r['start_ms'] = _clock.elapsedMilliseconds;
  r['start_epoch_ms'] = DateTime.now().millisecondsSinceEpoch;
  final spec = ZoneSpecification(
    run: <R>(self, parent, zone, f) => _timed(name, () => parent.run(zone, f)),
    runUnary: <R, A>(self, parent, zone, f, a) =>
        _timed(name, () => parent.runUnary(zone, f, a)),
    runBinary: <R, A, B>(self, parent, zone, f, a, b) =>
        _timed(name, () => parent.runBinary(zone, f, a, b)),
  );
  final future = runZoned(() => _timed(name, body), zoneSpecification: spec);
  return future.whenComplete(() {
    _row(name)['end_ms'] = _clock.elapsedMilliseconds;
    _row(name)['end_epoch_ms'] = DateTime.now().millisecondsSinceEpoch;
    _schedule();
  });
}

/// Times a fully synchronous call.
T probeSync<T>(String name, T Function() body) {
  if (!probeOn) return body();
  _row(name)['start_ms'] = _clock.elapsedMilliseconds;
  final v = _timed(name, body);
  _row(name)['end_ms'] = _clock.elapsedMilliseconds;
  return v;
}

/// Writes [json] once to PROBE_OUT + '.timeline.json'.
void probeTimeline(Map<String, Object?> json) {
  if (!probeOn) return;
  json['probeClockMs'] = _clock.elapsedMilliseconds;
  json['epochMs'] = DateTime.now().millisecondsSinceEpoch;
  try {
    File('${_out!}.timeline.json').writeAsStringSync(jsonEncode(json));
  } catch (_) {}
}

final List<List<Object>> _events = [];

/// Records one finished request [name] with wall start/end (epoch ms).
void probeEvent(String name, int startEpochMs, [String caller = '']) {
  if (!probeOn) return;
  _events.add([name, startEpochMs, DateTime.now().millisecondsSinceEpoch, caller]);
  _row('_events')['n'] = _events.length;
  _scheduleEvents();
}

Timer? _eventsFlush;
void _scheduleEvents() {
  _eventsFlush ??= Timer(const Duration(seconds: 1), () {
    _eventsFlush = null;
    try {
      File('${_out!}.events.json').writeAsStringSync(jsonEncode(_events));
    } catch (_) {}
  });
}

String probeDescribe(String method, Map<String, Object?> args) {
  if (method == 'batch') {
    final items = (args['items'] as List?) ?? const [];
    return '[' + items.map((i) => (i as Map)['method']).join(',') + ']';
  }
  if (method == 'linksRange') {
    return '{${args['title']} ${args['startLineIndex']}-${args['endLineIndex']} incoming=${args['incoming'] ?? false} anchor=${args['anchorLinesOnly'] ?? false} targets=${(args['targetBookTitles'] as List?)?.length}}';
  }
  return '';
}

String probeCaller() {
  if (!probeOn) return '';
  final lines = StackTrace.current.toString().split('\n');
  return lines
      .where((l) => l.contains('package:otzaria/') && !l.contains('startup_probe') && !l.contains('db_read_worker.dart'))
      .take(6)
      .map((l) => l.replaceAll(RegExp(r'^#\d+\s+'), '').trim())
      .join(' <- ');
}
