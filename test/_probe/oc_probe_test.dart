import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/data_providers/database_library_provider.dart';
import 'package:otzaria/data/data_providers/library_provider_manager.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/book_common/utils/link_anchor_markers.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import '../test_helpers/memory_cache_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('probe', () async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    final tmp = await Directory.systemTemp.createTemp('probe');
    AppPaths.debugOverrideDataRootPath(tmp.path);
    await Settings.setValue<String>(SettingsRepository.keyLibraryPath, '/tmp/lib44');
    await Settings.setValue<String>(SettingsRepository.keyLibraryFolderName, '');
    await Settings.setValue<String>(SettingsRepository.keyDbEffectivePath, '');
    LibraryProviderManager.instance.resetForTesting();
    final p = DatabaseLibraryProvider.instance;
    await p.initialize();
    for (final (title, cat, bid, from, coms) in [
      ('שולחן ערוך, אורח חיים', 61, 382, 836, ['מגן אברהם', 'טורי זהב על שולחן ערוך אורח חיים', 'באר הגולה על שולחן ערוך אורח חיים', 'ביאור הגר"א על שולחן ערוך אורח חיים']),
      ('שולחן ערוך, יורה דעה', 61, 383, 933, ['שפתי כהן על שולחן ערוך יורה דעה', 'טורי זהב על שולחן ערוך יורה דעה', 'באר הגולה על שולחן ערוך יורה דעה', 'ביאור הגר"א על שולחן ערוך יורה דעה']),
    ]) {
      final links = await p.getLinksForBookRange(title, cat, 'txt', exactBookId: bid, startLineIndex: from, endLineIndex: from + 10, targetBookTitles: coms);
      final shown = coms.toSet();
      for (var i = from; i <= from + 10; i++) {
        final atLine = links.where((l) => l.index1 == i + 1).toList();
        final body = atLine.where((l) => isBodyAnchorLink(l, shown)).toList();
        print('$title line $i links=${atLine.length} body=${body.length} ${body.map((l) => '${l.path2}:${l.anchorStart}:${l.anchorLabel}').join(' | ')}');
      }
    }
  });
}
