// Measurement for Otzaria #8533: the PDF-page corpus into the user index, as the app's
// SeforimIndexWriteEngine writes it (UserDocuments.fromPdfPages, commits of 64 MB, merge:false,
// threads 1), then the merge (reopen, and update(merge: true)).
import 'dart:convert';
import 'dart:io';
import 'package:otzaria_search/otzaria_search.dart';
import 'package:otzaria_search/seforim_db.dart';

String du(String dir) => (Process.runSync('du', ['-sb', dir]).stdout as String).split('\t').first;
void stage(String name, String dir) {
  final files = Directory(dir).listSync().whereType<File>().toList();
  final segs = files.where((f) => f.path.endsWith('.idx')).length;
  stdout.writeln('STAGE $name bytes=${du(dir)} segments=$segs files=${files.length}');
}

Future<void> main(List<String> a) async {
  final corpus = a[0], root = a[1], native = a[2];
  SeforimNative.load(native);
  const opts = IndexOptions(positions: true, keepMarks: true, textParts: true);
  final lib = SeforimIndex.create('$root/library', opts);
  final w = lib.openWriter(heapBytes: 30000000, threads: 1);
  w.add(const LineDocument(lineId: 5, position: 0, bookId: 1, text: 'alpha beta'));
  w.commit();
  w.close();
  lib.close();
  final worker = await SearchWorker.spawn('$root/library', nativePath: native);
  final dir = '$root/user';
  var (user, _) = await UserIndex.open(worker, dir, create: true, library: opts);
  var pending = <(String, String, List<UserDocumentLine>, bool)>[];
  var bytes = 0;
  Future<void> flush() async {
    if (pending.isEmpty) return;
    await user.update(put: pending, merge: false, threads: 1);
    pending = [];
    bytes = 0;
  }
  for (final line in File(corpus).readAsLinesSync()) {
    final v = jsonDecode(line) as Map;
    final title = v['title'] as String;
    final ps = (v['pages'] as List).cast<String>();
    final pages = [for (var i = 0; i < ps.length; i++) PdfPageText(i, ps[i], reference: '$title, עמוד ${i + 1}')];
    final doc = UserDocuments.fromPdfPages(v['path'] as String, 'otz1;m=1;s=2;t=3', pages);
    pending.add((doc.key, doc.stamp, doc.lines, true));
    bytes += ps.fold(0, (s, p) => s + utf8.encode(p).length);
    if (bytes >= (int.tryParse(Platform.environment["FLUSH_MB"] ?? "") ?? 64) << 20) await flush();
  }
  await flush();
  stage('committed', dir);
  if (Platform.environment['STOP_AFTER_COMMIT'] != null) { await user.close(); await worker.close(); return; }
  // as the app's startMerge: _filesSettled, updateUserDocuments(merge: false), _filesSettled, reopen
  Future<void> settled() async {
    Map<String, int> sizes() => {for (final f in Directory(dir).listSync()) f.path: f.statSync().size};
    var before = <String, int>{}, now = sizes();
    final sw = Stopwatch()..start();
    bool same(Map<String, int> x, Map<String, int> y) => x.length == y.length && x.entries.every((e) => y[e.key] == e.value);
    while (!same(before, now) && sw.elapsed < const Duration(minutes: 1)) {
      before = now;
      await Future<void>.delayed(const Duration(seconds: 2));
      now = sizes();
    }
  }
  if (Platform.environment['APP_FLOW'] != null) {
    await settled();
    await user.update(merge: false, threads: 1);
    await settled();
    stage('settled', dir);
  }
  await user.close();
  (user, _) = await UserIndex.open(worker, dir, library: opts);
  final ro = SeforimIndex.openReadOnly(dir);
  while (ro.backgroundMergeRunning) {
    await Future<void>.delayed(const Duration(milliseconds: 100));
  }
  ro.closeAndWait();
  stage('reopened', dir);
  await user.update(merge: true, threads: 1);
  stage('merged', dir);
  await user.close();
  await worker.close();
}
