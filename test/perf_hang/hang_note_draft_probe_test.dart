import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/data_providers/hive_data_provider.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/services/personal_note_draft_service.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';

/// מדידה ל-#5131: כמה עולה שמירת טיוטה של הערה גדולה על ה-isolate של הממשק.
/// החלק הסינכרוני (עד ה-await הראשון) חוסם את הממשק; הכתיבה לקובץ אסינכרונית.
void main() {
  late Directory root;
  setUp(() async {
    root = await Directory.systemTemp.createTemp('hang-note-');
    AppPaths.debugOverrideDataRootPath(root.path);
    AppPaths.debugOverrideDocumentsRootPath(root.path);
    Hive.init(root.path);
    await Settings.init(cacheProvider: HiveCache());
  });
  tearDown(() async {
    await Hive.close();
    AppPaths.debugOverrideDataRootPath(null);
    AppPaths.debugOverrideDocumentsRootPath(null);
    await root.delete(recursive: true);
  });

  String text(int chars) {
    const word = 'והיה כי תבואו אל הארץ ';
    final b = StringBuffer();
    while (b.length < chars) {
      b.write(word);
    }
    return b.toString().substring(0, chars);
  }

  for (final size in [10000, 50000, 100000, 1000000]) {
    test('draft $size chars', () async {
      final plain = text(size);
      final draft = PersonalNoteDraft(
        content: jsonEncode([
          {'insert': '$plain\n'},
        ]),
        contentPlain: plain,
        contentFormat: PersonalNoteContentFormat.values.last,
        updatedAt: DateTime(2026, 12, 29),
        lineNumber: 5,
      );
      final service = PersonalNoteDraftService();
      // חימום JIT.
      await service.saveDraft(bookId: 'warm', lineNumber: 1, draft: draft);

      final enc = Stopwatch()..start();
      final encoded = jsonEncode(draft.toJson());
      enc.stop();

      final runs = <(int, int)>[];
      for (var i = 0; i < 5; i++) {
        final sync = Stopwatch()..start();
        final total = Stopwatch()..start();
        final future = service.saveDraft(
          bookId: 'book',
          lineNumber: 5,
          draft: draft,
        );
        sync.stop();
        await future;
        total.stop();
        runs.add((sync.elapsedMicroseconds, total.elapsedMicroseconds));
      }
      runs.sort((a, b) => a.$1.compareTo(b.$1));
      final median = runs[runs.length ~/ 2];

      // עלייה: קריאת הקופסה כולה (CRC לכל frame) אחרי שהטיוטה נשמרה.
      await Hive.close();
      final open = Stopwatch()..start();
      await Settings.init(cacheProvider: HiveCache());
      open.stop();
      final restored = await PersonalNoteDraftService().loadDraft(
        bookId: 'book',
        lineNumber: 5,
      );
      final file = root
          .listSync(recursive: true)
          .whereType<File>()
          .where((f) => f.path.endsWith('.hive'))
          .fold<int>(0, (s, f) => s + f.lengthSync());
      // ignore: avoid_print
      print(
        'HN\tchars=$size\tjson_bytes=${encoded.length}\t'
        'jsonEncode_us=${enc.elapsedMicroseconds}\t'
        'saveDraft_sync_us=${median.$1}\tsaveDraft_total_us=${median.$2}\t'
        'reopen_us=${open.elapsedMicroseconds}\thive_bytes=$file\t'
        'restored=${restored != null}',
      );
    });
  }

  test('200 saves of a 50K draft: settings box size and reopen', () async {
    final plain = text(50000);
    final service = PersonalNoteDraftService();
    var worstSync = 0;
    for (var i = 0; i < 200; i++) {
      final draft = PersonalNoteDraft(
        content: plain,
        contentPlain: plain,
        contentFormat: PersonalNoteContentFormat.values.first,
        updatedAt: DateTime(2026, 12, 29, 0, 0, i),
        lineNumber: 5,
      );
      final sync = Stopwatch()..start();
      final f = service.saveDraft(bookId: 'book', lineNumber: 5, draft: draft);
      sync.stop();
      if (i > 0 && sync.elapsedMicroseconds > worstSync) {
        worstSync = sync.elapsedMicroseconds;
      }
      await f;
    }
    int hiveBytes() => root
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.hive'))
        .fold<int>(0, (s, f) => s + f.lengthSync());
    final before = hiveBytes();
    await Hive.close();
    final after = hiveBytes();
    final open = Stopwatch()..start();
    await Settings.init(cacheProvider: HiveCache());
    open.stop();
    // ignore: avoid_print
    print(
      'HN\t200x50K\tworst_sync_us=$worstSync\thive_bytes_open=$before\t'
      'hive_bytes_after_close=$after\treopen_us=${open.elapsedMicroseconds}',
    );
  });
}
