import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/migration/database/daos/database.dart';
import 'package:otzaria/migration/database/query_loader.dart';
import 'package:otzaria/migration/database/repository/seforim_repository.dart';
import 'package:otzaria/services/commentary_service.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';

import '../helpers/memory_settings_cache.dart';

const _mz = 'פרי מגדים משבצות זהב על אורח חיים';
const _aa = 'פרי מגדים אשל אברהם על אורח חיים';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('real siblings on every SA line', () async {
    await Settings.init(cacheProvider: MemorySettingsCache());
    await QueryLoader.initialize();
    final real = MyDatabase.withPath(
      Platform.environment['OTZARIA_TEST_DB']!,
      readOnly: true,
      official: true,
    );
    final seforim = SeforimRepository(real);
    CommentaryService.seedEraCache({_mz: CommentaryEra.other, _aa: CommentaryEra.other});
    final repository = TextBookRepository(
      fileSystem: FileSystemData.instance,
      sqliteProvider: SqliteDataProvider.withRepository(seforim),
    );
    final rows = File(Platform.environment['TRUTH']!).readAsLinesSync();
    var ok = 0, bad = 0, none = 0;
    final out = StringBuffer();
    for (final row in rows) {
      final [s, mz, aa] = row.split('\t').map(int.parse).toList();
      for (final (from, to, want) in [(_mz, _aa, aa), (_aa, _mz, mz)]) {
        final mine = from == _mz ? mz : aa;
        if (mine < 0) continue; // the leading book has no comment here
        final siblings = await repository.getSiblingCommentaries(
          sourceBookTitle: 'שולחן ערוך, אורח חיים',
          sourceCategoryId: 61,
          sourceLineIndex: s,
          currentBookTitle: from,
          currentCategoryId: 685,
          requireExactLine: true,
        );
        final got = siblings.where((l) => l.path2 == to).map((l) => l.index2 - 1).firstOrNull;
        if (want < 0 && got == null) {
          none++;
        } else if (got == want) {
          ok++;
        } else {
          bad++;
          out.writeln('$s $from want=$want got=$got');
        }
      }
    }
    // ignore: avoid_print
    print('RESULT ok=$ok bad=$bad none=$none\n$out');
    real.close();
  }, timeout: const Timeout(Duration(minutes: 20)));
}
