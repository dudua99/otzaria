// size-growth driver: dart run tool/sg_apply.dart <db> <patch.db> <manifest.json> [verify]
import 'dart:convert';
import 'dart:io';
import 'package:seforim_library_updater/seforim_library_updater.dart';

void main(List<String> a) {
  final m = DeltaManifest.fromJson(jsonDecode(File(a[2]).readAsStringSync()));
  final verify = a.length > 3 && a[3] == 'verify';
  final sw = Stopwatch()..start();
  final r = const PatchApplier().apply(
    dbPath: a[0], patchPath: a[1], manifest: m,
    verifyFromHash: false, checkForeignKeys: false, verifyToHash: verify,
    onStage: (s) => stderr.writeln('${sw.elapsedMilliseconds} ms stage $s'),
  );
  print('applied in ${sw.elapsedMilliseconds} ms; upserts ${r.upserts}; deletes ${r.deletes}; hash ${r.resultHash}');
}
