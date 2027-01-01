import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tools/tikkun_korim/bloc/tikkun_korim_bloc.dart';
import 'package:otzaria/tools/tikkun_korim/repository/tikkun_korim_repository.dart';

import '../../../test_helpers/memory_cache_provider.dart';
import '../support/tikkun_fakes.dart';

/// התיקון כפי שהוא נפתח בהתקנה חדשה, לפני שיש ספרייה: LibraryTikkunTextLoader
/// מגיע ל-FileSystemData, שזורק Exception('Book not found: <שם>').
class _NoLibraryTextLoader implements TikkunTextLoader {
  @override
  Future<String> loadRawText(String hebrewBookName) async =>
      throw Exception('Book not found: $hebrewBookName');
}

void main() {
  late Directory emptyLibrary;

  setUp(() async {
    emptyLibrary = await Directory.systemTemp.createTemp('tikkun_no_library_');
    await Settings.init(cacheProvider: MemoryCacheProvider());
    await Settings.setValue<String>(
      SettingsRepository.keyLibraryPath,
      emptyLibrary.path,
    );
  });

  tearDown(() => emptyLibrary.delete(recursive: true));

  Future<String> loadError() async {
    final data = FakeTikkunDataSource();
    final bloc = TikkunKorimBloc(
      repository: TikkunKorimRepository(
        engine: FakeTikkunEngine(),
        data: data,
        textLoader: _NoLibraryTextLoader(),
        computeRunner: syncComputeRunner,
      ),
      data: data,
      settingsStore: FakeTikkunSettingsStore(),
      upcomingParasha: (_, {required inIsrael}) => 'בראשית',
      widthModelOf: (_) => fakeWidths,
      measureRoofs: (_) async {},
    );
    addTearDown(bloc.close);

    bloc.add(const TikkunStarted());
    await bloc.stream.firstWhere((s) => !s.isLoading && s.error != null);
    return bloc.state.error!;
  }

  test(
    'בלי ספרייה התיקון אומר שצריך ספרייה, בלי "Exception: Book not found" (firstrun0101)',
    () async {
      final error = await loadError();
      expect(error, isNot(contains('Exception')), reason: error);
      expect(error, isNot(contains('Book not found')), reason: error);
      expect(error, contains('ספרייה'), reason: error);
    },
  );

  test('עם ספרייה, כשל טעינה עדיין מוצג כשגיאה (nolib0101)', () async {
    await File('${emptyLibrary.path}/seforim.db').writeAsString('');

    expect(await loadError(), startsWith('שגיאה בטעינת התיקון'));
  });
}
