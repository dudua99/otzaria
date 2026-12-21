import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/bloc/plugin_system_event.dart';
import 'package:otzaria/plugins/bloc/plugin_system_state.dart';
import 'package:otzaria/plugins/models/installed_plugin.dart';
import 'package:otzaria/plugins/models/plugin_manifest.dart';
import 'package:otzaria/plugins/models/plugin_valid_permissions.dart';
import 'package:otzaria/plugins/repository/plugin_registry_repository.dart';
import 'package:otzaria/plugins/services/context_menu_registry.dart';
import 'package:otzaria/plugins/services/plugin_new_tab_page_registry.dart';
import 'package:otzaria/plugins/services/plugin_new_tab_page_service.dart';
import 'package:otzaria/plugins/services/plugin_toolbar_registry.dart';
import 'package:otzaria/plugins/storage/plugin_system_database.dart';
import 'package:otzaria/plugins/utils/plugin_safe_mode.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tools/tool_catalog_entry.dart';

import '../../test_helpers/memory_cache_provider.dart';

class _Bloc extends PluginSystemBloc {
  _Bloc({required super.repository});
  Completer<void>? nextLoad;
  @override
  void onDone(PluginSystemEvent event, [Object? error, StackTrace? st]) {
    super.onDone(event, error, st);
    if (event is LoadPlugins) {
      nextLoad?.complete();
      nextLoad = null;
    }
  }
}

const _id = 'book-home';

/// המניפסט האמיתי של התוסף (shishkoM/otzaria-book-home, גרסה 0.1.5 —
/// גרסה 0.1.3 של המדווח אינה זמינה מכאן; התרומות זהות בסוגן).
final Map<String, dynamic> _manifest =
    jsonDecode(r'''
{
  "schemaVersion": 1,
  "id": "book-home",
  "name": "דף הבית",
  "version": "0.1.5",
  "stability": "beta",
  "description": "דף בית משודרג לאוצריא עם חיפוש מלא, ניווט, ספרים שנסגרו, כרטיסים, ייבוא משערי תורה וסמלי תוספים לפי ערכת הנושא של אוצריא",
  "author": "shishko",
  "entrypoint": "index.html",
  "minAppVersion": "0.9.99",
  "sdkVersion": "1.x",
  "permissions": [
    "library.books.read",
    "library.content.read",
    "reader.open",
    "reader.toolbar",
    "history.read",
    "fs.user_files.read",
    "fs.user_files.write",
    "search.fulltext.read",
    "network.access",
    "app.startup_contributions",
    "navigation.write",
    "plugin.open_other",
    "events.subscribe:reader.current_book_changed",
    "events.subscribe:settings.changed",
    "events.subscribe:plugin.permissions_changed"
  ],
  "contributes": {
    "toolTab": {
      "title": "דף הבית",
      "order": 900,
      "allowOrderBeforeBuiltIns": false,
      "defaultPinned": true,
      "iconName": "home_24_regular",
      "allowMultipleInstances": true
    },
    "startup": {
      "toolbarItems": [
        {
          "id": "book-home-add-to-card",
          "type": "menu",
          "title": "הוסף לכרטיס בדף הבית",
          "icon": "gift_card_add_24_regular",
          "contexts": [
            "reader-text",
            "reader-pdf"
          ],
          "children": [
            {
              "id": "book-home-add-existing-card",
              "title": "הוסף לכרטיס קיים…",
              "openPlugin": true
            },
            {
              "id": "book-home-create-card-from-book",
              "title": "צור כרטיס חדש מהספר הזה…",
              "openPlugin": true
            }
          ]
        }
      ]
    }
  },
  "network": {
    "enabled": true,
    "required": false,
    "allowlist": [
      "https://otzaria.org"
    ]
  }
}
''') as Map<String, dynamic>;

InstalledPlugin _plugin() => InstalledPlugin(
  pluginId: _id,
  name: 'דף הבית',
  version: _manifest['version'] as String,
  installPath: '/plugins/$_id',
  entrypointPath: 'index.html',
  enabled: true,
  pinned: true,
  pinnedToNavRail: true,
  manifest: PluginManifest.fromJson(_manifest),
  installedAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final database = PluginSystemDatabase.instance;
  late Directory tempDir;
  late PluginRegistryRepository repository;

  setUp(() async {
    PluginSafeMode.resetForTesting();
    PluginNewTabPageService.instance.resetQueueForTesting();
    tempDir = await Directory.systemTemp.createTemp('plugin_disable_all_');
    await Settings.init(cacheProvider: MemoryCacheProvider());
    AppPaths.debugOverrideDataRootPath(tempDir.path);
    database.resetForTests();
    repository = PluginRegistryRepository(database: database);
    await repository.savePluginWithPermissions(_plugin(), {
      for (final p in (_manifest['permissions'] as List).cast<String>()) p: true,
    });
    expect(
      await repository.grantNewTabPage(
        _id,
        allowPreviouslyDenied: true,
        expectedOwner: null,
        onGranted: () {},
      ),
      isTrue,
    );
  });

  tearDown(() async {
    PluginNewTabPageRegistry.instance.remove(_id);
    ContextMenuRegistry.instance.removeAll(_id);
    PluginToolbarRegistry.instance.removeAll(_id);
    PluginSafeMode.resetForTesting();
    await database.close();
    database.resetForTests();
    AppPaths.debugOverrideDataRootPath(null);
    await tempDir.delete(recursive: true);
  });

  Future<void> send(_Bloc bloc, PluginSystemEvent event) async {
    final loaded = Completer<void>();
    bloc.nextLoad = loaded;
    bloc.add(event);
    await loaded.future;
    expect(bloc.state, isA<PluginSystemLoaded>());
  }

  Map<String, Object> visible(PluginSystemState state) => {
    'navRail': (state as PluginSystemLoaded).pluginsPinnedToNavRail
        .map((p) => p.pluginId)
        .toList(),
    'catalog': buildToolCatalog(
      hiddenBuiltInToolIds: const {},
      isOfflineMode: false,
      pluginState: state,
    ).where((e) => e.plugin != null).map((e) => e.toolId).toList(),
    'newTab': PluginNewTabPageRegistry.instance.hasActiveRegistration,
    'toolbar': PluginToolbarRegistry.instance
        .getAll()
        .where((r) => r.$1 == _id)
        .length,
    'contextMenu': ContextMenuRegistry.instance
        .getAll()
        .where((r) => r.$1 == _id)
        .length,
  };

  test('book-home האמיתי מושבת נעלם מכל מקום, גם אחרי הפעלה מחדש (#7883)', () async {
    final bloc = _Bloc(repository: repository);
    await send(bloc, LoadPlugins());
    expect(visible(bloc.state), {
      'navRail': [_id],
      'catalog': [_id],
      'newTab': true,
      'toolbar': 1,
      'contextMenu': 0,
    });

    await send(bloc, const DisablePluginRequested(_id));
    const gone = {
      'navRail': <String>[],
      'catalog': <String>[],
      'newTab': false,
      'toolbar': 0,
      'contextMenu': 0,
    };
    expect(visible(bloc.state), gone);
    await bloc.close();

    // "הפעלה מחדש": מסד נפתח מחדש ובלוק חדש טוען מהרישום השמור.
    PluginNewTabPageRegistry.instance.remove(_id);
    await database.close();
    final restarted = _Bloc(repository: repository);
    await send(restarted, LoadPlugins());
    expect(
      (restarted.state as PluginSystemLoaded).plugins.single.enabled,
      isFalse,
    );
    expect(visible(restarted.state), gone);
    await restarted.close();
  });
}
