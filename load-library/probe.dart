import 'dart:io';
Future<void> main(List<String> a) async {
  final dir = a[0];
  final sw = Stopwatch();
  final times = <int>[];
  for (var i = 0; i < 200; i++) {
    sw..reset()..start();
    await Directory(dir).create(recursive: true);
    final f = File('$dir/.otzaria_write_probe');
    await f.writeAsString('', flush: true);
    await f.delete();
    await File('$dir/user_books.db').exists();
    times.add(sw.elapsedMicroseconds);
  }
  times.sort();
  print('probe+exists us: p50 ${times[100]} p90 ${times[180]} max ${times.last}');
  final t2 = <int>[];
  for (var i = 0; i < 200; i++) {
    sw..reset()..start();
    await File('$dir/user_books.db').exists();
    t2.add(sw.elapsedMicroseconds);
  }
  t2.sort();
  print('exists only us: p50 ${t2[100]} p90 ${t2[180]}');
}
