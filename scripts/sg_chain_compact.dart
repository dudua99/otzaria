// size-growth: dart run tool/sg_chain_compact.dart <db> <dir with pXX-YY.db + manifests> 40-41 41-42 ...
import 'dart:convert';
import 'dart:io';
import 'package:seforim_library_updater/seforim_library_updater.dart';

void main(List<String> a) {
  final db = a[0], dir = a[1];
  for (final p in a.skip(2)) {
    final m = DeltaManifest.fromJson(jsonDecode(File('$dir/p$p.db.zst.manifest.json').readAsStringSync()));
    final sw = Stopwatch()..start();
    final r = const PatchApplier().apply(dbPath: db, patchPath: '$dir/p$p.db', manifest: m,
        verifyFromHash: false, checkForeignKeys: false, verifyToHash: true);
    final applyMs = sw.elapsedMilliseconds;
    sw..reset()..start();
    final c = const LibraryDbCompactor().compactIfNeeded(db);
    print('$p apply ${applyMs} ms hash ${r.resultHash == m.toContentHash ? "OK" : "MISMATCH"}; compact ${sw.elapsedMilliseconds} ms $c');
  }
}
