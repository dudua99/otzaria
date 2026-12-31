// Builds the user index of the PDF-page corpus as the app writes it (UserDocuments.fromPdfPages,
// commits of FLUSH_MB, merge:false, threads 1), ROUNDS times (re-index: the same keys replaced),
// and after each round closes the user index and opens it again at once, as the app's startMerge
// does when the writer's merges may still run.
// a: corpus root native rounds [clean]
import 'dart:convert';
import 'dart:io';
import 'package:otzaria_search/otzaria_search.dart';
import 'package:otzaria_search/seforim_db.dart';
import 'common.dart';

Future<void> main(List<String> a) async {
  final corpus = a[0], root = a[1], native = a[2], rounds = int.parse(a[3]);
  final clean = a.length > 4 && a[4] == 'clean';
  SeforimNative.load(native);
  const opts = IndexOptions(positions: true, keepMarks: true, textParts: true);
  if (!Directory('$root/library').existsSync()) {
    final lib = SeforimIndex.create('$root/library', opts);
    final w = lib.openWriter(heapBytes: 30000000, threads: 1);
    w.add(const LineDocument(lineId: 5, position: 0, bookId: 1, text: 'alpha beta'));
    w.commit();
    w.close();
    lib.close();
  }
  final stampBase = int.tryParse(Platform.environment['STAMP'] ?? '') ?? 0;
  final worker = await SearchWorker.spawn('$root/library', nativePath: native);
  final dir = '$root/user';
  final flushMb = int.tryParse(Platform.environment['FLUSH_MB'] ?? '') ?? 4;
  final books = File(corpus).readAsLinesSync();
  Future<void> waitMerges() async {
    final ro = SeforimIndex.openReadOnly(dir);
    while (ro.backgroundMergeRunning) {
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    ro.closeAndWait();
  }
  for (var r = 1; r <= rounds; r++) {
    final sw = Stopwatch()..start();
    var (user, _) = await UserIndex.open(worker, dir, create: !Directory(dir).existsSync(), library: opts);
    var pending = <(String, String, List<UserDocumentLine>, bool)>[];
    var bytes = 0;
    Future<void> flush() async {
      if (pending.isEmpty) return;
      await user.update(put: pending, merge: false, threads: 1);
      pending = [];
      bytes = 0;
    }
    for (final line in books) {
      final v = jsonDecode(line) as Map;
      final title = v['title'] as String;
      final ps = (v['pages'] as List).cast<String>();
      final pages = [for (var i = 0; i < ps.length; i++) PdfPageText(i, ps[i], reference: '$title, עמוד ${i + 1}')];
      // a new stamp each round: the app replaces a changed file
      final doc = UserDocuments.fromPdfPages(v['path'] as String, 'otz1;m=${stampBase + r};s=2;t=3', pages);
      pending.add((doc.key, doc.stamp, doc.lines, true));
      bytes += ps.fold(0, (s, p) => s + utf8.encode(p).length);
      if (bytes >= flushMb << 20) await flush();
    }
    await flush();
    await user.close();
    if (clean) {
      // nothing reopened while merges may run: wait for the files to stop changing
      await Future<void>.delayed(const Duration(seconds: 30));
    }
    (user, _) = await UserIndex.open(worker, dir, library: opts);
    await Future<void>.delayed(const Duration(milliseconds: 300));
    await waitMerges();
    await user.close();
    stdout.writeln('ROUND $r ${sw.elapsed.inSeconds}s ${state(dir)}');
  }
  await worker.close();
  await Future<void>.delayed(Duration(seconds: int.tryParse(Platform.environment['FINAL_WAIT'] ?? '') ?? 30));
  stdout.writeln('FINAL ${state(dir)}');
}
