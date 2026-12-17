import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/plugins/models/installed_plugin.dart';
import 'package:otzaria/plugins/models/plugin_manifest.dart';
import 'package:otzaria/plugins/models/plugin_search_field_action.dart';
import 'package:otzaria/plugins/services/context_menu_registry.dart';
import 'package:otzaria/plugins/services/plugin_search_dialog_registry.dart';
import 'package:otzaria/plugins/services/plugin_search_field_actions_registry.dart';
import 'package:otzaria/plugins/services/plugin_shortcut_registry.dart';
import 'package:otzaria/plugins/services/plugin_toolbar_registry.dart';
import 'package:otzaria/plugins/services/plugin_ui_components_policy.dart';
import 'package:otzaria/plugins/storage/plugin_system_database.dart';
import 'package:sqlite3/sqlite3.dart';

/// #7673: שליטה פרטנית ברכיבי הממשק שתוסף מוסיף — רכיב כבוי נאכף ברישומים
/// עצמם (גם לרישום בזמן ריצה), השינוי חל מיד, והבחירה שורדת עדכון תוסף.
void main() {
  late PluginUiComponentsPolicy policy;

  setUp(() => policy = PluginUiComponentsPolicy.forTesting());
  tearDown(() => policy.dispose());

  group('רישום בזמן ריצה', () {
    test('פקד שורת כלים כבוי מסונן, השני נשאר, וההפעלה מחדש מיידית', () {
      final registry = PluginToolbarRegistry.forTesting(uiPolicy: policy);
      addTearDown(registry.dispose);
      // reader.addToolbarItem ממופע חי של התוסף.
      for (final id in ['a', 'b']) {
        registry.registerPayload('p1', {
          'id': id,
          'title': 'פקד $id',
          'icon': 'apps_24_regular',
        }, instanceId: 'tab-1');
      }
      var notified = 0;
      registry.addListener(() => notified++);

      policy.setBlocked('p1', 'reader.toolbar', 'a', true);
      expect(registry.getAll().map((r) => r.$2.id), ['b']);
      expect(notified, 1, reason: 'שורת הפקדים נבנית מחדש בלי הפעלה מחדש');
      expect(
        registry.componentsOf('p1'),
        {'a': 'פקד a', 'b': 'פקד b'},
        reason: 'מסך ההרשאות ממשיך להציג את הרכיב הכבוי כדי להחזירו',
      );

      policy.setBlocked('p1', 'reader.toolbar', 'a', false);
      expect(registry.getAll().map((r) => r.$2.id), ['a', 'b']);
      expect(notified, 2);
    });

    test('פריט תפריט הקשר כבוי אינו נמצא גם להפעלה בקיצור', () {
      final registry = ContextMenuRegistry.forTesting(uiPolicy: policy);
      addTearDown(registry.dispose);
      registry.registerPayload('p1', {
        'id': 'menu',
        'type': 'submenu',
        'title': 'תפריט',
        'children': [
          {'id': 'child', 'title': 'פעולה'},
        ],
      }, instanceId: 'tab-1');
      registry.registerPayload('p1', {
        'id': 'other',
        'title': 'אחר',
      }, instanceId: 'tab-1');

      policy.setBlocked('p1', 'reader.context_menu', 'menu', true);

      expect(registry.getAll().map((r) => r.$2.id), ['other']);
      expect(registry.findItem('p1', 'child'), isNull);
      expect(registry.findVisibleItem('p1', 'child'), isNull);
      expect(registry.isItemVisible('p1', 'child'), isFalse);
      expect(registry.findItem('p1', 'other'), isNotNull);
    });

    test('מפריד בלי כותרת אינו מוצג כרכיב במסך ההרשאות', () {
      final registry = ContextMenuRegistry.forTesting(uiPolicy: policy);
      addTearDown(registry.dispose);
      registry.registerPayload('p1', {'id': 'sep', 'type': 'separator'});
      registry.registerPayload('p1', {'id': 'item', 'title': 'פריט'});

      expect(registry.componentsOf('p1'), {'item': 'פריט'});
    });

    test('קיצור מקלדת כבוי אינו מוחזר ונשלחת הודעת שינוי', () {
      final registry = PluginShortcutRegistry.forTesting(uiPolicy: policy);
      addTearDown(registry.dispose);
      registry.registerPayload('p1', {
        'id': 'run',
        'label': 'הרצה',
        'key': 'ctrl+alt+r',
        'command': 'run',
      });
      var notified = 0;
      registry.addListener(() => notified++);

      policy.setBlocked('p1', 'app.shortcuts', 'run', true);

      expect(registry.getAll(), isEmpty);
      expect(registry.find('p1', 'run'), isNull);
      expect(notified, 1, reason: 'מטפל המקלדת נרשם מחדש מיד');
      expect(registry.componentsOf('p1'), {'run': 'הרצה'});
    });

    test('שורת דיאלוג החיפוש וכפתור שדה החיפוש מסוננים', () {
      final dialog = PluginSearchDialogRegistry.forTesting(uiPolicy: policy);
      final actions = PluginSearchFieldActionsRegistry.forTesting(
        uiPolicy: policy,
      );
      addTearDown(dialog.dispose);
      addTearDown(actions.dispose);
      dialog.registerPayload('p1', {
        'id': 'row',
        'type': 'checkbox',
        'title': 'שורה',
      });
      actions.registerPayload('p1', {
        'id': 'dictate',
        'title': 'דיבור',
        'fields': ['library'],
      });

      policy
        ..setBlocked('p1', 'search.dialog', 'row', true)
        ..setBlocked('p1', 'search.field_actions', 'dictate', true);

      expect(dialog.getAll(), isEmpty);
      expect(actions.actionsFor(PluginSearchField.library), isEmpty);
      expect(actions.hasActionsFor(PluginSearchField.library), isFalse);
      expect(actions.find('p1', 'dictate'), isNull);
    });

    test('ברירת מחדל: בלי בחירה שמורה הכל מוצג, ותוסף אחר אינו מושפע', () {
      final registry = PluginToolbarRegistry.forTesting(uiPolicy: policy);
      addTearDown(registry.dispose);
      for (final plugin in ['p1', 'p2']) {
        registry.registerPayload(plugin, {
          'id': 'a',
          'title': 'פקד',
          'icon': 'apps_24_regular',
        });
      }
      expect(registry.getAll(), hasLength(2));

      policy.setBlocked('p1', 'reader.toolbar', 'a', true);
      expect(registry.getAll().single.$1, 'p2');
      // אותו מזהה באזור אחר אינו כבוי.
      expect(policy.isBlocked('p1', 'reader.context_menu', 'a'), isFalse);
    });
  });

  group('שמירה במסד', () {
    late Database db;

    setUp(() {
      db = sqlite3.openInMemory();
      db.execute('''
        CREATE TABLE plugin_installation (
          plugin_id TEXT PRIMARY KEY, name TEXT NOT NULL,
          version TEXT NOT NULL, install_path TEXT NOT NULL,
          entrypoint_path TEXT NOT NULL, icon_path TEXT,
          enabled INTEGER NOT NULL, pinned INTEGER NOT NULL DEFAULT 1,
          allow_order_before_built_ins_granted INTEGER,
          manifest_json TEXT NOT NULL, installed_at TEXT NOT NULL,
          updated_at TEXT NOT NULL,
          source_type TEXT NOT NULL DEFAULT 'packaged', dev_root_path TEXT
        )
      ''');
      db.execute('''
        CREATE TABLE plugin_permission_grant (
          plugin_id TEXT NOT NULL, permission TEXT NOT NULL,
          granted INTEGER NOT NULL, granted_at TEXT NOT NULL,
          PRIMARY KEY (plugin_id, permission)
        )
      ''');
      PluginSystemDatabase.ensureSchemaUpgrades(db);
    });

    tearDown(() => db.close());

    test('הבחירה נשמרת, חוזרת, ושורדת עדכון של התוסף', () {
      PluginSystemDatabase.applyPluginInstall(db, _plugin('1.0.0'), {
        'reader.toolbar': true,
      });
      PluginSystemDatabase.applyUiComponentBlocked(
        db,
        'p1',
        'reader.toolbar',
        'a',
        true,
      );
      // כפילות אינה שוברת את השמירה.
      PluginSystemDatabase.applyUiComponentBlocked(
        db,
        'p1',
        'reader.toolbar',
        'a',
        true,
      );
      expect(PluginSystemDatabase.readBlockedUiComponents(db), [
        ('p1', 'reader.toolbar', 'a'),
      ]);

      // עדכון כותב את ההרשאות מחדש — הבחירה ברכיב נשארת.
      PluginSystemDatabase.applyPluginInstall(db, _plugin('2.0.0'), {
        'reader.toolbar': true,
      });
      expect(PluginSystemDatabase.readBlockedUiComponents(db), [
        ('p1', 'reader.toolbar', 'a'),
      ]);

      PluginSystemDatabase.applyUiComponentBlocked(
        db,
        'p1',
        'reader.toolbar',
        'a',
        false,
      );
      expect(PluginSystemDatabase.readBlockedUiComponents(db), isEmpty);
    });

    test('טעינה מהמסד מחליפה את הבחירות ומודיעה רק על שינוי', () {
      var notified = 0;
      policy.addListener(() => notified++);
      policy.replaceAll(const [('p1', 'reader.toolbar', 'a')]);
      policy.replaceAll(const [('p1', 'reader.toolbar', 'a')]);
      expect(notified, 1);
      expect(policy.isBlocked('p1', 'reader.toolbar', 'a'), isTrue);
      policy.replaceAll(const []);
      expect(policy.isBlocked('p1', 'reader.toolbar', 'a'), isFalse);
      expect(notified, 2);
    });
  });
}

InstalledPlugin _plugin(String version) {
  final manifest = PluginManifest.fromJson({
    'schemaVersion': 1,
    'id': 'p1',
    'name': 'Test',
    'version': version,
    'entrypoint': 'index.html',
    'permissions': ['reader.toolbar'],
  });
  return InstalledPlugin(
    pluginId: 'p1',
    name: 'Test',
    version: version,
    installPath: '/plugins/p1',
    entrypointPath: 'index.html',
    enabled: true,
    pinned: false,
    manifest: manifest,
    installedAt: DateTime.utc(2026),
    updatedAt: DateTime.utc(2026),
  );
}
