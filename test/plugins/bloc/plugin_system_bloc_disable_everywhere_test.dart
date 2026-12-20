import 'dart:async';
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

const _id = 'test.book-home';

InstalledPlugin _plugin() => InstalledPlugin(
  pluginId: _id,
  name: 'דף הבית',
  version: '0.1.3',
  installPath: '/plugins/$_id',
  entrypointPath: 'index.html',
  enabled: true,
  pinned: false,
  pinnedToNavRail: true,
  manifest: PluginManifest.fromJson({
    'schemaVersion': 1,
    'id': _id,
    'name': 'דף הבית',
    'version': '0.1.3',
    'entrypoint': 'index.html',
    'permissions': [
      'navigation.write',
      pluginStartupContributionsPermission,
      'reader.toolbar',
      'reader.context_menu',
    ],
    'contributes': {
      'startup': {
        'toolbarItems': [
          {'id': 'b1', 'title': 'כפתור', 'icon': 'apps_24_regular'},
        ],
        'contextMenuItems': [
          {'id': 'm1', 'title': 'פריט'},
        ],
      },
    },
  }),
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
      'navigation.write': true,
      pluginStartupContributionsPermission: true,
      'reader.toolbar': true,
      'reader.context_menu': true,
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

  test('תוסף מוצמד מושבת נעלם מכל מקום, גם אחרי הפעלה מחדש', () async {
    final bloc = _Bloc(repository: repository);
    await send(bloc, LoadPlugins());
    expect(visible(bloc.state), {
      'navRail': [_id],
      'catalog': [_id],
      'newTab': true,
      'toolbar': 1,
      'contextMenu': 1,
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
