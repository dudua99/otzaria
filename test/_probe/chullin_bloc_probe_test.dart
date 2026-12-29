import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/data_providers/database_library_provider.dart';
import 'package:otzaria/data/data_providers/library_provider_manager.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import '../test_helpers/memory_cache_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('bloc probe', timeout: const Timeout(Duration(minutes: 5)), () async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    final tmp = await Directory.systemTemp.createTemp('probe');
    AppPaths.debugOverrideDataRootPath(tmp.path);
    await Settings.setValue<String>(SettingsRepository.keyLibraryPath, '/tmp/lib44');
    await Settings.setValue<String>(SettingsRepository.keyLibraryFolderName, '');
    await Settings.setValue<String>(SettingsRepository.keyDbEffectivePath, '');
    LibraryProviderManager.instance.resetForTesting();
    await DatabaseLibraryProvider.instance.initialize();
    final start = int.parse(Platform.environment['START'] ?? '3433');
    final bloc = TextBookBloc(
      repository: TextBookRepository(fileSystem: FileSystemData.instance),
      initialState: TextBookInitial.named(TextBook(title: 'חולין'), start, false, const []),
    );
    bloc.add(LoadContent(fontSize: 20, showSplitView: false, removeNikud: false));
    TextBookLoaded? s;
    for (var i = 0; i < 300; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 100));
      final st = bloc.state;
      if (st is TextBookLoaded && st.commentatorsLoaded && !st.linksLoading) { s = st; break; }
    }
    print('loaded=${s != null} content=${s?.content.length} avail tosafot=${s?.availableCommentators.where((t) => t.contains('תוספות')).toList()}');
    print('active=${s?.activeCommentators}');
    bloc.add(LoadAllLinksForIndices(List.generate(11, (j) => 3431 + j)));
    for (var i = 0; i < 100; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 100));
      final st = bloc.state as TextBookLoaded;
      if (!st.linksLoading && i > 5) { s = st; break; }
    }
    for (var idx = 3431; idx <= 3441; idx++) {
      final l = s!.linksByLine[idx + 1] ?? const [];
      print('$idx: ${l.where((k) => k.path2.contains('תוספות')).map((k) => '${k.path2}/${k.connectionType}').toList()}');
    }
    await bloc.close();
  });
}
