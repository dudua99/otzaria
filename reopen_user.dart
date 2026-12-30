import 'package:otzaria_search/otzaria_search.dart';
import 'package:otzaria_search/seforim_db.dart';
// a: <root with library/ and user/> <native>: the user index opened as the app opens it (worker, UserIndex.open), waited as _mergeEnded waits
Future<void> main(List<String> a) async {
  SeforimNative.load(a[1]);
  const opts = IndexOptions(positions: true, keepMarks: true, textParts: true);
  final worker = await SearchWorker.spawn('${a[0]}/library', nativePath: a[1]);
  final (user, _) = await UserIndex.open(worker, '${a[0]}/user', library: opts);
  await Future<void>.delayed(const Duration(milliseconds: 300));
  final ro = SeforimIndex.openReadOnly('${a[0]}/user');
  while (ro.backgroundMergeRunning) { await Future<void>.delayed(const Duration(milliseconds: 100)); }
  ro.closeAndWait();
  await user.close();
  await worker.close();
}
