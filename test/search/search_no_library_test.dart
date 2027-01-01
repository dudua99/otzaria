import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/bloc/search_bloc.dart';
import 'package:otzaria/search/bloc/search_event.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/models/search_engine_types.dart';
import 'package:otzaria/search/search_repository.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';

import '../test_helpers/memory_cache_provider.dart';

/// החיפוש כפי שהוא נראה בהתקנה חדשה, לפני שיש ספרייה: המנוע זורק את מה
/// ש-SeforimBackend._openNow זורק כשאין seforim.db.
class _NoLibraryRepository extends SearchRepository {
  @override
  Stream<SearchStreamUpdate> searchTextsStreamWithCounts(
    SearchEngineRequest request, {
    int chunkSize = 50,
  }) => Stream.error(StateError('seforim.db not found'));

  @override
  Future<List<SearchResult>> searchTexts(SearchEngineRequest request) async =>
      throw StateError('seforim.db not found');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory library;

  setUp(() async {
    library = await Directory.systemTemp.createTemp('search_no_library_');
    await Settings.init(cacheProvider: MemoryCacheProvider());
    await Settings.setValue<String>(
      SettingsRepository.keyLibraryPath,
      library.path,
    );
  });

  tearDown(() => library.delete(recursive: true));

  Future<String?> failedSearchMessage() async {
    final bloc = SearchBloc(
      initialConfiguration: SearchConfiguration(
        currentFacets: const ['/'],
        searchScopeFacets: const ['/'],
      ),
      repository: _NoLibraryRepository(),
    );
    addTearDown(bloc.close);

    bloc.add(UpdateSearchQuery('ברכות'));
    await pumpEventQueue();
    await pumpEventQueue();
    return bloc.state.errorMessage;
  }

  test(
    'בלי ספרייה החיפוש אומר שאין ספרייה, ולא "אירעה שגיאה בעת החיפוש" (firstrun0101)',
    () async {
      final message = await failedSearchMessage();

      expect(message, isNotNull);
      expect(
        message,
        isNot('אירעה שגיאה בעת החיפוש'),
        reason: 'משתמש חדש בלי ספרייה מקבל שגיאה כללית שאינה אומרת לו מה לעשות',
      );
      expect(message, contains('ספרייה'));
    },
  );

  test('עם ספרייה, כשל של המנוע עדיין מוצג כשגיאה (nolib0101)', () async {
    await File('${library.path}/seforim.db').writeAsString('');

    expect(await failedSearchMessage(), 'אירעה שגיאה בעת החיפוש');
  });
}
