import 'dart:io';
void main() {
  final pidDirs = <String>[];
  int take() {
    var n = 0;
    final children = <int, List<int>>{};
    for (final e in Directory('/proc').listSync()) {
      final id = int.tryParse(e.path.split('/').last);
      if (id == null) continue;
      try {
        final st = File('${e.path}/stat').readAsStringSync();
        final f = st.substring(st.lastIndexOf(')') + 2).split(' ');
        children.putIfAbsent(int.parse(f[1]), () => []).add(id);
      } catch (_) {}
    }
    final out = <int>[pid];
    for (var i = 0; i < out.length; i++) out.addAll(children[out[i]] ?? const []);
    for (final id in out) {
      final d = '/proc/$id';
      n += File('$d/stat').readAsStringSync().length;
      n += File('$d/status').readAsLinesSync().length;
      n += File('$d/io').readAsLinesSync().length;
    }
    return n;
  }
  for (var i = 0; i < 20; i++) take();
  final times = <int>[];
  for (var i = 0; i < 200; i++) {
    final sw = Stopwatch()..start();
    take();
    times.add(sw.elapsedMicroseconds);
  }
  times.sort();
  print('procs ${Directory('/proc').listSync().where((e) => int.tryParse(e.path.split('/').last) != null).length} '
      'take(): median ${times[100]} us, p90 ${times[180]} us, max ${times.last} us');
}
