import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/l10n/settings_l10n_exports.dart';
import 'package:otzaria/settings/shortcuts/shortcut_list_model.dart';
import 'package:otzaria/settings/shortcuts/shortcut_query.dart';
import 'package:otzaria/shortcuts/shortcut_table.dart';

import '../helpers/memory_settings_cache.dart';

void main() {
  test('timing', () async {
    await Settings.init(cacheProvider: MemorySettingsCache());
    for (var round = 0; round < 3; round++) {
      final sw = Stopwatch()..start();
      for (var i = 0; i < 100; i++) {
        ShortcutTable.read();
      }
      final t = sw.elapsedMicroseconds / 100;
      sw.reset();
      late ShortcutListModel m;
      for (var i = 0; i < 100; i++) {
        m = ShortcutListModel.read(
          language: SettingsLanguage.hebrew,
          plugins: const [],
        );
      }
      final r = sw.elapsedMicroseconds / 100;
      sw.reset();
      for (var i = 0; i < 100; i++) {
        m = ShortcutListModel.read(
          language: SettingsLanguage.hebrew,
          plugins: const [],
        );
        m.search(ShortcutQuery('הדפס'));
      }
      final s = sw.elapsedMicroseconds / 100;
      sw.reset();
      for (var i = 0; i < 100; i++) {
        m.search(ShortcutQuery('הדפס'));
      }
      final s2 = sw.elapsedMicroseconds / 100;
      debugPrint('TIMING table=${t}us model=${r}us model+search(fresh)=${s}us search(warm)=${s2}us rows=${m.rowById.length}');
    }
  });
}
