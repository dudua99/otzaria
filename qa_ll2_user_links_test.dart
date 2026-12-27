import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/constants/database_constants.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/data/data_providers/user_books_database_holder.dart';
import 'package:otzaria/migration/database/daos/database.dart';
import 'package:otzaria/migration/database/repository/seforim_repository.dart';
import 'package:otzaria/migration/models/book.dart' as migration_models;
import 'package:otzaria/migration/models/category.dart' as migration_models;
import 'package:otzaria/models/book_source.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/link_types.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/text_book/utils/he_categories_enricher.dart';
import 'package:otzaria/user_content_import/models/user_import_models.dart';
import 'package:otzaria/user_content_import/repository/user_content_repository.dart';
import 'package:otzaria/user_content_import/services/user_links_loader.dart';
import 'package:path/path.dart' as path;

import 'test_helpers/memory_cache_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('QA: user link to an official book after a fresh start', () async {
    final tempDir = await Directory.systemTemp.createTemp('qa-ll2-');
    final libraryPath = path.join(tempDir.path, 'library');
    await Directory(libraryPath).create(recursive: true);
    await Settings.init(cacheProvider: MemoryCacheProvider());
    AppPaths.debugOverrideDataRootPath(path.join(tempDir.path, 'data_root'));
    await UserBooksDatabaseHolder.instance.close();
    await Settings.setValue<String>(SettingsRepository.keyLibraryPath, libraryPath);
    await Settings.setValue<String>(SettingsRepository.keyLibraryFolderName, '');
    await Settings.setValue<String>(SettingsRepository.keyDbEffectivePath, '');
    final seforimDb = MyDatabase.withPath(
      path.join(libraryPath, DatabaseConstants.databaseFileName),
    );
    final seforimRepo = SeforimRepository(seforimDb);
    await seforimRepo.ensureInitialized();
    await seforimRepo.insertBook(
      migration_models.Book(
        categoryId: await seforimRepo.insertCategory(
          const migration_models.Category(title: 'תורה'),
        ),
        sourceId: await seforimRepo.insertSource('test', -1),
        title: 'בראשית',
        fileType: 'txt',
      ),
    );
    await SqliteDataProvider.instance.dispose();
    await SqliteDataProvider.instance.initialize();
    addTearDown(() async {
      await SqliteDataProvider.instance.dispose();
      await UserBooksDatabaseHolder.instance.close();
      seforimDb.close();
    });

    // Earlier session: the user imported a commentary with a link to בראשית.
    final userDb = (await UserBooksDatabaseHolder.instance.repository).database;
    final raw = await userDb.database;
    raw.execute('PRAGMA foreign_keys = OFF');
    raw.execute(
      "INSERT INTO book (categoryId, sourceId, title) VALUES (1, 1, 'הערות שלי')",
    );
    await UserContentRepository(userDb).replaceUserLinks(const [
      UserLinkRecord(
        sourceTitle: 'הערות שלי',
        sourceIsUserBook: true,
        sourceLineIndex: 1,
        targetTitle: 'בראשית',
        targetIsUserBook: false,
        targetLineIndex: 2,
        connectionType: LinkTypes.commentary,
      ),
    ]);
    // New start: user_books.db exists but nothing opened it yet.
    await UserBooksDatabaseHolder.instance.close();

    // Open the official book (TOC + category enrichment), then its links.
    await SqliteDataProvider.instance.getBookTocFromDb('בראשית');
    await enrichHeCategories(TextBook(title: 'בראשית'));

    final links = await loadUserLinksForBook(
      bookTitle: 'בראשית',
      bookCategoryId: null,
      source: BookSource.official,
      startLineIndex: 0,
      endLineIndex: 4,
    );
    final commentators = await loadUserCommentatorDetails(
      bookTitle: 'בראשית',
      bookCategoryId: null,
      source: BookSource.official,
    );
    // ignore: avoid_print
    print('QA openDbPath=${UserBooksDatabaseHolder.instance.openDbPath} '
        'links=${links.length} commentators=${commentators.keys.toList()}');
    expect(links, hasLength(1));
  });
}
