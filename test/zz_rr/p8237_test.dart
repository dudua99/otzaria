import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:otzaria/data/data_providers/user_books_database_holder.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/find_ref/repository/attached_find_ref_worker.dart';
import 'package:otzaria/find_ref/repository/db_reference_result.dart';
import 'package:otzaria/find_ref/repository/find_ref_db_isolate.dart';
import 'package:otzaria/find_ref/repository/find_ref_ranking.dart';
import 'package:otzaria/find_ref/repository/find_ref_repository.dart';
import 'package:otzaria/find_ref/repository/reference_books_cache.dart';
import 'package:otzaria/migration/database/daos/database.dart';
import 'package:otzaria/migration/database/query_loader.dart';
import 'package:otzaria/migration/database/repository/seforim_repository.dart';
import 'package:otzaria/models/book_source.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;

import '../helpers/seforim_fixture_db.dart';

class MockDataRepository extends Mock implements DataRepository {}

typedef _Book = ({
  int id,
  String title,
  String? filePath,
  String fileType,
  double orderIndex,
  List<String> folderTitles,
});

_Book _book(int id, String title, {List<String> folders = const []}) => (
  id: id,
  title: title,
  filePath: null,
  fileType: 'txt',
  orderIndex: id.toDouble(),
  folderTitles: folders,
);

FindRefRepository _repo({
  required List<_Book> books,
  Future<List<Map<String, dynamic>>> Function(
    int bookId,
    String bookTitle, {
    List<String>? queryTokens,
  })?
  userToc,
  Future<SeforimRepository> Function()? openUserBooksRepository,
}) => FindRefRepository(
  dataRepository: MockDataRepository(),
  isReferenceBooksCacheLoaded: () => true,
  warmUpReferenceBooksCache: () async {},
  searchReferenceBooks: (_, {limit = 50}) => const [],
  getTocEntriesForReference: (_, _, {queryTokens}) async => const [],
  getAllUserBooks: openUserBooksRepository == null ? () async => books : null,
  getUserBookTocEntries: userToc,
  openUserBooksRepository: openUserBooksRepository,
);
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tempDir;
  late String dbPath;
  late MyDatabase userDb;
  const bookId = 77;

  setUp(() async {
    await QueryLoader.initialize();
    tempDir = await Directory.systemTemp.createTemp('rr8237');
    dbPath = SeforimFixtureDb.create(tempDir, SeforimFixtureVariant.full);
    final db = sqlite3.sqlite3.open(dbPath);
    db.execute(
      'INSERT INTO book (id, categoryId, sourceId, title, orderIndex) '
      "VALUES ($bookId, 2, 1, 'משנה ברורה', 77)",
    );
    var line = 700;
    var id = 960;
    int add(String text, int level, int? parent) {
      line++;
      id++;
      db.execute('INSERT INTO line (id, bookId, lineIndex, content) '
          "VALUES ($line, $bookId, ${line - 700}, 'x')");
      db.execute('INSERT INTO tocText (id, text) VALUES (?, ?)', [id, text]);
      db.execute(
        'INSERT INTO tocEntry (id, bookId, parentId, textId, level, lineId) '
        'VALUES (?, ?, ?, ?, ?, ?)',
        [id, bookId, parent, id, level, line],
      );
      return id;
    }
    final part = add('חלק א', 1, null);
    add('סימן קכ"ח', 2, part);
    add("סימן רנ''ט - הלכות ציצית", 2, part);
    add('סי\' שא', 2, part);
    add('סימן קמג', 2, part);
    add('ןמיס גי', 2, part); // visual-order (reversed) bookmark text
    db.close();
    userDb = MyDatabase.withPath(dbPath);
  });

  tearDown(() async {
    AttachedFindRefWorker.instance.reset();
    userDb.close();
    try {
      await tempDir.delete(recursive: true);
    } catch (_) {}
  });

  for (final q in [
    'משנה ברורה סימן קכח',
    'משנה ברורה סימן רנט',
    'משנה ברורה סימן שא',
    'משנה ברורה סימן קמג',
    'משנה ברורה סימן יג',
    'משנה ברורה קכח',
    "משנה ברורה סי' שא",
    'משנה ברורה שא',
    'משנה ברורה סי שא',
  ]) {
    test(q, () async {
      final repo = _repo(
        books: const [],
        openUserBooksRepository: () async => SeforimRepository(userDb),
      );
      final refs = [
        for (final r in await repo.findRefs(q, includePersonalBooks: true))
          if (r.source == BookSource.user) '${r.reference}@${r.segment}',
      ];
      print('RR8237 "$q" -> $refs');
    });
  }
}
