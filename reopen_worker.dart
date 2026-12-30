import 'dart:io';
import 'package:otzaria_search/otzaria_search.dart';
import 'package:otzaria_search/seforim_db.dart';
// a: <root with library/ and user/> <native> <mode: direct|afterWrite>
Future<void> main(List<String> a) async {
  final root = a[0], native = a[1];
  SeforimNative.load(native);
  const opts = IndexOptions(positions: true, keepMarks: true, textParts: true);
  int segs() => Directory('$root/user').listSync().where((f) => f.path.endsWith('.idx')).length;
  final worker = await SearchWorker.spawn('$root/library', nativePath: native);
  print('before: ${segs()}');
  var (user, _) = await UserIndex.open(worker, '$root/user', library: opts);
  await Future<void>.delayed(const Duration(seconds: 15));
  print('after plain open in worker: ${segs()}');
  if (a.length > 2) {
    for (var k = 0; k < 4; k++) {
      await user.update(put: [('c:/x/d$k.pdf', 's', [UserDocumentLine('alpha beta $k')], true)], merge: false, threads: 1);
    }
    print('after 4 writes: ${segs()}');
    await user.close();
    (user, _) = await UserIndex.open(worker, '$root/user', library: opts);
    if (a.length > 3) {
      final ro = SeforimIndex.openReadOnly('$root/user');
      print('read-only sees running=${ro.backgroundMergeRunning} pending=${ro.backgroundMergePending}');
      ro.closeAndWait();
    }
    await Future<void>.delayed(const Duration(seconds: 15));
    print('after write+reopen: ${segs()}');
  }
  await user.close();
  await worker.close();
}
