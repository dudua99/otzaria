import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/migration/database/sqlite3_utils.dart';
import 'package:otzaria/plugins/repository/plugin_correction_draft_repository.dart';
import 'package:otzaria/plugins/services/plugin_correction_session_service.dart';
import 'package:path/path.dart' as p;

int _env(String k, int d) => int.tryParse(Platform.environment[k] ?? '') ?? d;

void main() {
  final sessions = _env('SESSIONS', 32);
  final edits = _env('EDITS', 500);
  final len = _env('LEN', 2000);
  final purge = Platform.environment['MODE'] != 'remove';

  test('main-loop gap of purgeOwner/removeOwner (#8547) S=$sessions E=$edits L=$len', () async {
    final cg = Platform.environment['CGROUP'];
    if (cg != null) File('$cg/cgroup.procs').writeAsStringSync('$pid');
    final temp = await Directory.systemTemp.createTemp('purge8547-');
    final db = openWritableDatabase(p.join(temp.path, 'plugins_host.db'), 't');
    final service = PluginCorrectionSessionService()
      ..draftRepository = Platform.environment['BACKEND'] == 'isolate'
          ? PluginCorrectionDraftRepository.isolate(
              dbPath: () async => p.join(temp.path, 'plugins_iso.db'),
            )
          : PluginCorrectionDraftRepository.direct(db);
    final text = 'א' * len;
    for (var s = 0; s < sessions; s++) {
      await service.begin(
        owner: 'p',
        tabId: 'tab$s',
        bookId: 'ספר',
        bookUid: 'id:$s',
        libraryVersion: 'v1',
        loadSource: (i) async => 'מקור $i',
      );
      for (var e = 0; e < edits; e++) {
        try {
          service.editParagraph('tab$s', e, 'מקור $e', '$text$e');
        } catch (_) {
          break; // byte cap reached
        }
      }
    }
    await service.flushAll(timeout: const Duration(seconds: 30));
    // loop-gap probe
    var maxGap = 0;
    var last = DateTime.now().microsecondsSinceEpoch;
    final timer = Timer.periodic(const Duration(milliseconds: 1), (_) {
      final now = DateTime.now().microsecondsSinceEpoch;
      if (now - last > maxGap) maxGap = now - last;
      last = now;
    });
    await Future<void>.delayed(const Duration(milliseconds: 50));
    maxGap = 0;
    final sw = Stopwatch()..start();
    final f = purge ? service.purgeOwner('p') : Future<void>.sync(() => service.removeOwner('p'));
    final syncUs = sw.elapsedMicroseconds;
    await f;
    await Future<void>.delayed(const Duration(milliseconds: 500));
    await service.flushAll(timeout: const Duration(seconds: 30));
    final totalUs = sw.elapsedMicroseconds;
    timer.cancel();
    // ignore: avoid_print
    print('RESULT backend=${Platform.environment['BACKEND'] ?? 'direct'} mode=${purge ? 'purge' : 'remove'} S=$sessions E=$edits L=$len '
        'sync_prefix_ms=${(syncUs / 1000).toStringAsFixed(2)} '
        'max_loop_gap_ms=${(maxGap / 1000).toStringAsFixed(2)} '
        'total_ms=${(totalUs / 1000).toStringAsFixed(1)} rss_mb=${ProcessInfo.currentRss >> 20} cgroup=${Platform.environment['CGROUP'] ?? '-'}');
    db.close();
    await temp.delete(recursive: true);
  }, timeout: const Timeout(Duration(minutes: 10)));
}
