import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/models/installed_plugin.dart';
import 'package:otzaria/plugins/models/plugin_manifest.dart';
import 'package:otzaria/plugins/repository/plugin_registry_repository.dart';
import 'package:otzaria/plugins/services/plugin_installer_service.dart';
import 'package:otzaria/plugins/services/plugin_ui_components_policy.dart';
import 'package:otzaria/plugins/storage/plugin_system_database.dart';
import 'package:otzaria/plugins/view/plugin_settings_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';

import '../../helpers/memory_settings_cache.dart';

class _FakeRepo extends Mock implements PluginRegistryRepository {
  @override
  Future<List<InstalledPlugin>> getAllPlugins() async => [];
  @override
  Future<List<InstalledPlugin>> getDevelopmentPlugins() async => [];
}

InstalledPlugin _plugin() {
  final manifest = PluginManifest.fromJson({
    'schemaVersion': 1,
    'id': 'ui.plugin',
    'name': 'תוסף רכיבים',
    'version': '1.0.0',
    'entrypoint': 'index.html',
    'permissions': [
      'app.startup_contributions',
      'reader.toolbar',
      'reader.context_menu',
    ],
    'contributes': {
      'startup': {
        'toolbarItems': [
          {'id': 'first', 'title': 'פקד ראשון', 'icon': 'apps_24_regular'},
          {'id': 'second', 'title': 'פקד שני', 'icon': 'apps_24_regular'},
        ],
        'contextMenuItems': [
          {'id': 'only', 'title': 'פריט יחיד'},
        ],
      },
    },
  });
  return InstalledPlugin(
    pluginId: manifest.id,
    name: manifest.name,
    version: manifest.version,
    installPath: '/tmp/ui.plugin',
    entrypointPath: 'index.html',
    enabled: true,
    pinned: false,
    manifest: manifest,
    installedAt: DateTime.utc(2026),
    updatedAt: DateTime.utc(2026),
  );
}

Future<void> _pumpDialog(WidgetTester tester, InstalledPlugin plugin) async {
  final repo = _FakeRepo();
  final bloc = PluginSystemBloc(
    repository: repo,
    installerService: PluginInstallerService(repository: repo),
  );
  addTearDown(bloc.close);
  tester.view.physicalSize = const Size(1000, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      home: BlocProvider<PluginSystemBloc>.value(
        value: bloc,
        child: Scaffold(body: PluginSettingsScreen(plugin: plugin)),
      ),
    ),
  );
  await tester.runAsync(() => Future<void>.delayed(Duration.zero));
  await tester.pump();
}

void main() {
  group('תת-תפריט רכיבי הממשק במסך ההרשאות (#7673)', () {
    late Directory tempDir;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('otzaria-plugin-ui-');
      await Settings.init(cacheProvider: MemorySettingsCache());
      AppPaths.debugOverrideDataRootPath(tempDir.path);
      await PluginSystemDatabase.instance.close();
      await PluginRegistryRepository().savePluginWithPermissions(_plugin(), {
        'app.startup_contributions': true,
        'reader.toolbar': true,
        'reader.context_menu': true,
      });
    });

    tearDown(() async {
      PluginUiComponentsPolicy.instance.replaceAll(const []);
      await PluginSystemDatabase.instance.close();
      AppPaths.debugOverrideDataRootPath(null);
      if (await tempDir.exists()) await tempDir.delete(recursive: true);
    });

    testWidgets('אזור עם כמה רכיבים מציג מתג לכל רכיב, ואזור עם רכיב אחד לא', (
      tester,
    ) async {
      await _pumpDialog(tester, _plugin());

      expect(find.text('רכיבי ממשק'), findsOneWidget);
      expect(find.text('פקד ראשון'), findsOneWidget);
      expect(find.text('פקד שני'), findsOneWidget);
      expect(
        find.text('פריט יחיד'),
        findsNothing,
        reason: 'רכיב יחיד נשלט במתג האזור עצמו',
      );
    });

    testWidgets('כיבוי רכיב נשמר ונאכף מיד', (tester) async {
      await _pumpDialog(tester, _plugin());

      final tile = find.ancestor(
        of: find.text('פקד ראשון'),
        matching: find.byType(ListTile),
      );
      final toggle = find.descendant(of: tile, matching: find.byType(Switch));
      expect(tester.widget<Switch>(toggle).value, isTrue);

      await tester.tap(toggle);
      await tester.runAsync(() async {
        for (var i = 0; i < 50; i++) {
          if (PluginUiComponentsPolicy.instance.isBlocked(
            'ui.plugin',
            'reader.toolbar',
            'first',
          )) {
            break;
          }
          await Future<void>.delayed(const Duration(milliseconds: 20));
        }
      });
      await tester.pump();

      expect(
        PluginUiComponentsPolicy.instance.isBlocked(
          'ui.plugin',
          'reader.toolbar',
          'first',
        ),
        isTrue,
      );
      expect(tester.widget<Switch>(toggle).value, isFalse);
      final saved = await tester.runAsync(
        () => PluginRegistryRepository().getBlockedUiComponents(),
      );
      expect(saved, [('ui.plugin', 'reader.toolbar', 'first')]);
    });
  });
}
