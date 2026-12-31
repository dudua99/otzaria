import 'dart:convert';
import 'dart:io';
import 'package:otzaria_search/otzaria_search.dart';
import 'package:otzaria_search/seforim_db.dart';
import 'common.dart';
Future<void> main(List<String> a) async {
  final root = a[0], native = a[1], corpus = a[2];
  SeforimNative.load(native);
  const opts = IndexOptions(positions: true, keepMarks: true, textParts: true);
  final dir = '$root/user';
  stdout.writeln('start      ${state(dir)}');
  final worker = await SearchWorker.spawn('$root/library', nativePath: native);
  stdout.writeln('worker     ${state(dir)}');
  final (user, _) = await UserIndex.open(worker, dir, library: opts);
  stdout.writeln('opened     ${state(dir)}');
  await Future<void>.delayed(const Duration(seconds: 3));
  stdout.writeln('opened+3s  ${state(dir)}');
  final v = jsonDecode(File(corpus).readAsLinesSync().first) as Map;
  final ps = (v['pages'] as List).cast<String>();
  final doc = UserDocuments.fromPdfPages(v['path'] as String, 'otz1;m=99999;s=2;t=3', [for (var i = 0; i < ps.length; i++) PdfPageText(i, ps[i])]);
  await user.update(put: [(doc.key, doc.stamp, doc.lines, true)], merge: false, threads: 1);
  stdout.writeln('put1       ${state(dir)}');
  await user.close();
  stdout.writeln('closed     ${state(dir)}');
  await worker.close();
}
