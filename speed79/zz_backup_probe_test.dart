import 'package:otzaria/plugins/services/plugin_user_folder_grants.dart';
import 'package:otzaria/library/hidden/hidden_library_selection.dart';
import 'package:otzaria/library/hidden/hidden_library_store.dart';

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:logging/logging.dart';
import 'package:otzaria/attached_libraries/models/attached_library.dart';
import 'package:otzaria/attached_libraries/repository/attached_libraries_repository.dart';
import 'package:otzaria/attached_libraries/repository/attached_library_portability.dart';
import 'package:otzaria/attached_libraries/repository/attached_library_probe.dart';
import 'package:otzaria/attached_libraries/repository/attached_library_registry.dart';
import 'package:otzaria/book_common/text_anchor/paragraph_evidence.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/user_state/pending_report_store.dart';
import 'package:otzaria/core/user_state/user_state_database.dart';
import 'package:otzaria/core/user_state/user_state_slot.dart';
import 'package:otzaria/core/user_state/window_session_store.dart';
import 'package:otzaria/core/windowing/runner_window_channel.dart';
import 'package:otzaria/data/data_providers/hive_data_provider.dart';
import 'package:otzaria/data/data_providers/user_books_database_holder.dart';
import 'package:otzaria/migration/database/daos/database.dart';
import 'package:otzaria/plugins/models/installed_plugin.dart';
import 'package:otzaria/plugins/models/plugin_group.dart';
import 'package:otzaria/plugins/models/plugin_manifest.dart';
import 'package:otzaria/plugins/repository/plugin_registry_repository.dart';
import 'package:otzaria/plugins/models/plugin_store_trust.dart';
import 'package:otzaria/plugins/services/plugin_installation_lock.dart';
import 'package:otzaria/plugins/services/plugin_installer_service.dart';
import 'package:otzaria/plugins/services/plugin_trust_store.dart';
import 'package:otzaria/plugins/storage/plugin_system_database.dart';
import 'package:otzaria/services/direct_error_report_service.dart';
import 'package:otzaria/services/sent_reports_counter.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/storage/personal_notes_database.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/services/backup_service.dart';
import 'package:otzaria/tools/shamor_zachor/models/mishnah_progress_record.dart';
import 'package:otzaria/tools/shamor_zachor/models/progress_model.dart';
import 'package:otzaria/settings/services/backup/backup_import_merge.dart';
import 'package:otzaria/settings/services/backup/backup_store.dart';
import 'package:otzaria/shortcuts/shortcut_validator.dart';
import 'package:otzaria/workspaces/workspace_repository.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart' as sqlite3;

import '../../shamor_zachor/helpers/mishnah_tracking_fixture.dart';
import '../../plugins/services/plugin_trust_token_test_support.dart';
import '../../models/direct_error_report_text_correction_test.dart'
    show buildCorrectionReport, trickyLine;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;
  late Box<dynamic> box;
  var userBookIndexDrops = 0;

  setUp(() async {
    userBookIndexDrops = 0;
    BackupService.dropUserBookIndexEntries = () async {
      userBookIndexDrops++;
      return true;
    };
    tempDir = await Directory.systemTemp.createTemp('backup_service_test_');
    Hive.init(tempDir.path);
    box = await Hive.openBox<dynamic>(HiveCache.keyName);
    // בלי אפיק חלונות, ולכן המשבצת היא של החלון היחיד.
    RunnerWindowChannel.debugSupportedOverride = false;
    UserStateDatabase.instance.overridePath(
      p.join(tempDir.path, 'user_state.db'),
    );
    await Settings.init(cacheProvider: HiveCache());
    await Settings.setValue<String>(
      SettingsRepository.keyBackupPath,
      p.join(tempDir.path, 'backups'),
    );
    await Settings.setValue<String>(
      SettingsRepository.keyDatabasesPath,
      p.join(tempDir.path, 'databases'),
    );
  });

  tearDown(() async {
    await PersonalNotesDatabase.instance.close();
    await Hive.close();
    // סוגר את חיבורי ה-DB כדי שמחיקת התיקייה תצליח (Windows נועל קבצים
    // פתוחים), ומאפס את ה-override של נתיב הנתונים.
    PluginSystemDatabase.instance.resetForTests();
    UserStateDatabase.instance.close();
    RunnerWindowChannel.debugSupportedOverride = null;
    AppPaths.debugOverrideDataRootPath(null);
    await tempDir.delete(recursive: true);
  });

  for (final notes in [100, 3000]) {
    test('PROBE analyze cost $notes', () async {
      final dir = Directory(p.join(tempDir.path, 'backups'))..createSync(recursive: true);
      final settings = <String, dynamic>{for (var i = 0; i < 150; i++) 'key-$i': 'value $i'};
      final data = {
        'version': '3.0',
        'settings': settings,
        'notes': [
          for (var b = 0; b < 50; b++)
            {
              'bookId': 'ספר $b',
              'notes': [
                for (var n = 0; n < notes ~/ 50; n++)
                  {'id': '$b-$n', 'content': 'הערה ארוכה ' * 20, 'charStart': n, 'charEnd': n + 10}
              ],
            }
        ],
        'bookmarks': [for (var i = 0; i < 300; i++) {'ref': 'ספר $i', 'index': i}],
        'history': [for (var i = 0; i < 200; i++) {'ref': 'ספר $i', 'index': i}],
      };
      final f = File(p.join(dir.path, 'otzaria_backup_2026-01-01T00-00-00.000.json'))
        ..writeAsStringSync(jsonEncode(data))
        ..setLastModifiedSync(DateTime.now().subtract(const Duration(days: 3)));
      for (final key in settings.keys) {
        await Settings.setValue<String>(key, settings[key] as String);
      }
      await BackupService.analyzeBackupStatus();
      final sw = Stopwatch()..start();
      for (var i = 0; i < 5; i++) {
        await BackupService.analyzeBackupStatus();
      }
      // ignore: avoid_print
      print('PROBE notes=$notes size=${f.lengthSync()} avg_ms=${sw.elapsedMilliseconds / 5}');
    });
  }
}
