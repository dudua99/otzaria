// QA size-growth (99-U8): real files through the branch's writeCompactLibraryCopy and the pinned updater's PatchApplier.
// SG_DB = installed DB (fresh v42), SG_DIR = dir with patch-vA-vB.db + .db.zst.manifest.json
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/migration/database/database_compaction.dart';
import 'package:seforim_library_updater/seforim_library_updater.dart';

void main() {
  test('chain with compaction', () async {
    final db = Platform.environment['SG_DB']!;
    final dir = Platform.environment['SG_DIR']!;
    final log = File('$dir/chain.log');
    void say(String s) {
      log.writeAsStringSync('${DateTime.now().toUtc().toIso8601String()} $s\n', mode: FileMode.append);
    }
    Map<String, dynamic> man(String p) => jsonDecode(File('$dir/patch-v${p.replaceFirst('-', '-v')}.db.zst.manifest.json').readAsStringSync()) as Map<String, dynamic>;
    void apply(String p) {
      final m = DeltaManifest.fromJson(man(p));
      final sw = Stopwatch()..start();
      final r = const PatchApplier().apply(
        dbPath: db, patchPath: '$dir/patch-v${p.replaceFirst('-', '-v')}.db', manifest: m,
        verifyFromHash: true, checkForeignKeys: false, verifyToHash: true);
      say('apply $p ${sw.elapsedMilliseconds} ms resultHash ${r.resultHash} expected ${m.toContentHash} '
          '${r.resultHash == m.toContentHash ? "MATCH" : "MISMATCH"} size ${File(db).lengthSync()}');
    }
    final steps = (Platform.environment['SG_STEPS'] ?? '42-43,C,43-44').split(',');
    for (final s in steps) {
      if (s == 'C') {
        final sw = Stopwatch()..start();
        final before = File(db).lengthSync();
        await writeCompactLibraryCopy(db, '$db.new');
        File('$db.new').renameSync(db);
        say('compact (writeCompactLibraryCopy + rename) ${sw.elapsedMilliseconds} ms $before -> ${File(db).lengthSync()}');
      } else if (s.startsWith('COPY:')) {
        File(db).copySync(s.substring(5));
        say('copied to ${s.substring(5)}');
      } else {
        apply(s);
      }
    }
  }, timeout: const Timeout(Duration(hours: 2)));
}
