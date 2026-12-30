import 'dart:io';
import 'package:otzaria_search/otzaria_search.dart';
// a: <dir> <native> <close|closeAndWait|none>: a writable handle merges on open; a read-only handle of the same folder is closed meanwhile.
Future<void> main(List<String> a) async {
  SeforimNative.load(a[1]);
  String state() {
    final fs = Directory(a[0]).listSync().whereType<File>().toList();
    return 'bytes=${fs.fold<int>(0, (s, f) => s + f.lengthSync())} idx=${fs.where((f) => f.path.endsWith('.idx')).length} store=${fs.where((f) => f.path.endsWith('.store')).length}';
  }
  final w = SeforimIndex.openShared(a[0]);
  await Future<void>.delayed(const Duration(milliseconds: 200));
  final ro = SeforimIndex.openReadOnly(a[0]);
  print('ro sees running=${ro.backgroundMergeRunning}');
  if (a[2] == 'close') ro.close();
  if (a[2] == 'closeAndWait') ro.closeAndWait();
  print('after ro ${a[2]}: writer running=${w.backgroundMergeRunning}');
  while (w.backgroundMergeRunning) { await Future<void>.delayed(const Duration(milliseconds: 100)); }
  print('writer merge done ${state()}');
  w.closeAndWait();
  final again = SeforimIndex.openShared(a[0]);
  while (again.backgroundMergeRunning) { await Future<void>.delayed(const Duration(milliseconds: 100)); }
  again.closeAndWait();
  print('reopened ${state()}');
}
