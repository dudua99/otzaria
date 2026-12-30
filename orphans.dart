import 'dart:io';
import 'package:otzaria_search/otzaria_search.dart';
// a: <user index dir with several segments> <native>
// 1) open (the open starts the background merge), 2) close at once (closeAndWait cancels it), 3) open again and let it finish.
Future<void> main(List<String> a) async {
  SeforimNative.load(a[1]);
  String state() {
    final fs = Directory(a[0]).listSync().whereType<File>().toList();
    final bytes = fs.fold<int>(0, (s, f) => s + f.lengthSync());
    final segs = fs.where((f) => f.path.endsWith('.idx')).length;
    final stores = fs.where((f) => f.path.endsWith('.store')).length;
    return 'bytes=$bytes idx=$segs store=$stores files=${fs.length}';
  }
  print('start      ${state()}');
  var i = SeforimIndex.openShared(a[0]);
  await Future<void>.delayed(Duration(milliseconds: int.parse(a[2])));
  print('merging=${i.backgroundMergeRunning}');
  i.closeAndWait();
  print('cancelled  ${state()}');
  for (var round = 1; round <= 2; round++) {
    i = SeforimIndex.openShared(a[0]);
    while (i.backgroundMergeRunning) { await Future<void>.delayed(const Duration(milliseconds: 100)); }
    i.closeAndWait();
    print('reopen $round   ${state()}');
  }
}
