import 'dart:io';
import 'package:otzaria_search/otzaria_search.dart';
// a: <dir> <native> <mode: hold|reopen>
Future<void> main(List<String> a) async {
  SeforimNative.load(a[1]);
  String state() {
    final fs = Directory(a[0]).listSync().whereType<File>().toList();
    final bytes = fs.fold<int>(0, (s, f) => s + f.lengthSync());
    return 'bytes=$bytes idx=${fs.where((f) => f.path.endsWith('.idx')).length} store=${fs.where((f) => f.path.endsWith('.store')).length} files=${fs.length}';
  }
  print('${a[2]} start ${state()}');
  final sw = Stopwatch()..start();
  final i = SeforimIndex.openShared(a[0]);
  if (a[2] == 'hold') { await Future<void>.delayed(const Duration(seconds: 60)); }
  while (i.backgroundMergeRunning) { await Future<void>.delayed(const Duration(milliseconds: 100)); }
  i.closeAndWait();
  print('${a[2]} end ${state()} ms=${sw.elapsedMilliseconds}');
}
