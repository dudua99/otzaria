import 'dart:io';
import 'package:otzaria_search/otzaria_search.dart';
Future<void> main(List<String> a) async {
  SeforimNative.load(a[1]);
  int segs() => Directory(a[0]).listSync().where((f) => f.path.endsWith('.idx')).length;
  print('before open: ${segs()}');
  final i = SeforimIndex.openShared(a[0]);
  print('running=${i.backgroundMergeRunning} pending=${i.backgroundMergePending}');
  for (var k = 0; k < 20 && i.backgroundMergeRunning; k++) { await Future<void>.delayed(const Duration(seconds: 1)); }
  print('after: ${segs()} running=${i.backgroundMergeRunning}');
  i.closeAndWait();
  print('closed: ${segs()}');
}
