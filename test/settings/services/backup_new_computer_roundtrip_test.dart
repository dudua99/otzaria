import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/app_runtime_reset.dart';
import 'package:otzaria/core/user_state/user_state_database.dart';
import 'package:otzaria/core/windowing/runner_window_channel.dart';
import 'package:otzaria/data/data_providers/hive_data_provider.dart';
import 'package:otzaria/plugins/storage/plugin_system_database.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/services/backup/backup_import_merge.dart';
import 'package:otzaria/settings/services/backup_service.dart';
import 'package:otzaria/shortcuts/shortcut_validator.dart';
import 'package:otzaria/tools/calendar/services/calendar_alerts_owner.dart';
import 'package:path/path.dart' as p;

/// issue #8371 — מחשב חדש: גיבוי מלא, פרופיל נקי, שחזור, טעינה מחדש.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory root;

  Future<void> openProfile() async {
    Hive.init(root.path);
    await Settings.init(cacheProvider: HiveCache());
  }

  setUp(() async {
    root = await Directory.systemTemp.createTemp('backup_new_computer_');
    AppPaths.debugOverrideDataRootPath(root.path);
    AppPaths.debugOverrideDocumentsRootPath(root.path);
    RunnerWindowChannel.debugSupportedOverride = false;
    UserStateDatabase.instance.overridePath(p.join(root.path, 'user_state.db'));
    await openProfile();
    await SettingsRepository().loadSettings();
  });

  tearDown(() async {
    await CalendarAlertsOwner.instance.idle;
    await PluginSystemDatabase.instance.close();
    await Hive.close();
    UserStateDatabase.instance.close();
    RunnerWindowChannel.debugSupportedOverride = null;
    AppPaths.debugOverrideDataRootPath(null);
    AppPaths.debugOverrideDocumentsRootPath(null);
    await root.delete(recursive: true);
  });

  final shortcutKey = ShortcutValidator.shortcutKeys.first;
  final changed = <String, Object>{
    SettingsRepository.keyDarkMode: true,
    SettingsRepository.keyFollowSystemTheme: false,
    SettingsRepository.keySwatchColor: 0xff123456,
    SettingsRepository.keyDarkSwatchColor: 0xffabcdef,
    SettingsRepository.keyTextColumnWidth: 777.5,
    SettingsRepository.keyFontSize: 31.0,
    SettingsRepository.keyFontFamily: 'Some Font',
    SettingsRepository.keyCommentatorsFontFamily: 'Other Font',
    SettingsRepository.keyPageShapeBottomFont: 'Bottom Font',
    SettingsRepository.keyFontBold: true,
    SettingsRepository.keyCommentatorsFontSize: 19.5,
    SettingsRepository.keySearchResultsFontSize: 21.0,
    SettingsRepository.keyLineHeight: 2.25,
    SettingsRepository.keyShowTeamim: false,
    SettingsRepository.keyDefaultNikud: false,
    SettingsRepository.keyDefaultSidebarOpen: true,
    SettingsRepository.keySidebarWidth: 412.0,
    SettingsRepository.keySelectedLinkTypes: ['commentary', 'targum'],
    SettingsRepository.keySettingsLanguage: 'en',
    shortcutKey: 'ctrl+alt+q',
  };

  Future<String> fullBackup() async {
    final backup = await BackupService.createBackup(
      includeSettings: true,
      includeBookmarks: true,
      includeHistory: true,
      includeNotes: true,
      includeWorkspaces: true,
      includeShamorZachor: true,
      includePlugins: true,
    );
    expect(backup.skippedSections, isEmpty);
    return backup.path;
  }

  /// "מחשב חדש": קובץ הגיבוי מועתק, וכל שאר הנתונים נעלמים.
  Future<String> moveToNewComputer(String backupPath) async {
    final copy = p.join(
      (await Directory.systemTemp.createTemp('backup_copy_')).path,
      p.basename(backupPath),
    );
    await File(backupPath).copy(copy);
    await Hive.close();
    await PluginSystemDatabase.instance.close();
    UserStateDatabase.instance.close();
    for (final entity in root.listSync()) {
      await entity.delete(recursive: true);
    }
    UserStateDatabase.instance.overridePath(p.join(root.path, 'user_state.db'));
    await openProfile();
    await SettingsRepository().loadSettings();
    return copy;
  }

  Future<void> restartApp() async {
    await resetRuntimeStateAfterSettingsReset();
    await Hive.close();
    await openProfile();
  }

  test('שחזור מגיבוי במחשב חדש מחזיר את כל ההגדרות שהשתנו', () async {
    for (final entry in changed.entries) {
      await Settings.setValue(entry.key, entry.value);
    }
    final source = await fullBackup();
    final copy = await moveToNewComputer(source);
    for (final key in changed.keys) {
      expect(Settings.getValue(key), isNot(changed[key]), reason: key);
    }

    await BackupService.restoreFromBackup(copy);
    await restartApp();

    final lost = [
      for (final entry in changed.entries)
        if ('${Settings.getValue(entry.key)}' != '${entry.value}') entry.key,
    ];
    expect(lost, isEmpty);
    final state = SettingsRepository().readSettings();
    expect(state['isDarkMode'], true);
    expect(state['fontSize'], 31.0);
    expect(state['fontFamily'], 'Some Font');
  });
  test('ייבוא ממכשיר אחר במחשב חדש משאיר את ההגדרות בברירת מחדל', () async {
    for (final entry in changed.entries) {
      await Settings.setValue(entry.key, entry.value);
    }
    final source = await fullBackup();
    final copy = await moveToNewComputer(source);

    final result = await BackupService.restoreFromBackup(
      copy,
      mode: BackupImportMode.merge,
    );
    expect(result.added, isNotNull);
    await restartApp();

    final restored = [
      for (final entry in changed.entries)
        if ('${Settings.getValue(entry.key)}' == '${entry.value}') entry.key,
    ];
    expect(restored, isEmpty);
  });
}
