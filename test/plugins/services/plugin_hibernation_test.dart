import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/plugins/models/installed_plugin.dart';
import 'package:otzaria/plugins/models/plugin_manifest.dart';
import 'package:otzaria/plugins/models/plugin_valid_permissions.dart';
import 'package:otzaria/plugins/services/plugin_hibernation.dart';
import 'package:otzaria/plugins/storage/plugin_system_database.dart';
import 'package:sqlite3/sqlite3.dart';

/// מסד ישן כפי שהוא בשטח לפני #7673 — בלי טבלת ההקפאה.
const _legacySchema = '''
  CREATE TABLE plugin_installation (
    plugin_id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    version TEXT NOT NULL,
    install_path TEXT NOT NULL,
    entrypoint_path TEXT NOT NULL,
    icon_path TEXT,
    enabled INTEGER NOT NULL,
    pinned INTEGER NOT NULL DEFAULT 1,
    manifest_json TEXT NOT NULL,
    installed_at TEXT NOT NULL,
    updated_at TEXT NOT NULL,
    source_type TEXT NOT NULL DEFAULT 'packaged',
    dev_root_path TEXT
  );
  CREATE TABLE plugin_permission_grant (
    plugin_id TEXT NOT NULL,
    permission TEXT NOT NULL,
    granted INTEGER NOT NULL,
    granted_at TEXT NOT NULL,
    PRIMARY KEY (plugin_id, permission)
  );
  CREATE TABLE plugin_kv_store (
    plugin_id TEXT NOT NULL,
    namespace TEXT NOT NULL,
    key TEXT NOT NULL,
    value_json TEXT NOT NULL,
    updated_at TEXT NOT NULL,
    PRIMARY KEY (plugin_id, namespace, key)
  );
  CREATE TABLE plugin_published_record (
    plugin_id TEXT NOT NULL,
    type TEXT NOT NULL,
    scope TEXT NOT NULL,
    record_key TEXT NOT NULL,
    payload_json TEXT NOT NULL,
    version INTEGER NOT NULL DEFAULT 1,
    created_at TEXT NOT NULL,
    updated_at TEXT NOT NULL,
    expires_at TEXT,
    PRIMARY KEY (plugin_id, type, scope, record_key)
  );
''';

const _permissions = [
  pluginRunOnStartupPermission,
  'reader.toolbar',
  'library.books.read',
];

InstalledPlugin _plugin(String id, {String sourceType = 'packaged'}) =>
    InstalledPlugin(
      pluginId: id,
      name: 'תוסף $id',
      version: '1.0.0',
      installPath: '/x/$id',
      entrypointPath: 'index.html',
      enabled: true,
      pinned: true,
      sourceType: sourceType,
      manifest: PluginManifest.fromJson({
        'schemaVersion': 1,
        'id': id,
        'name': 'תוסף $id',
        'version': '1.0.0',
        'entrypoint': 'index.html',
        'permissions': _permissions,
      }),
      installedAt: DateTime.utc(2026, 1, 1),
      updatedAt: DateTime.utc(2026, 1, 1),
    );

Map<String, bool> _grants(Database db, String id) => {
  for (final row in db.select(
    'SELECT permission, granted FROM plugin_permission_grant '
    'WHERE plugin_id = ?',
    [id],
  ))
    row['permission'] as String: row['granted'] == 1,
};

void main() {
  late Database db;
  late List<InstalledPlugin> plugins;
  // יום 0 בצהריים, כדי שמעבר בין ימים לא יושפע מאזור הזמן.
  final day0 = DateTime(2026, 3, 1, 12);
  DateTime day(int n) => day0.add(Duration(days: n));

  void install(InstalledPlugin plugin) {
    PluginSystemDatabase.applyPluginInstall(db, plugin, {
      for (final permission in _permissions) permission: true,
    });
  }

  /// [days] ימים רצופים שבהם אוצריא נפתחה, אחרי יום [from].
  List<PluginHibernationChange> openApp({
    required int from,
    required int days,
  }) {
    final changes = <PluginHibernationChange>[];
    for (var n = from + 1; n <= from + days; n++) {
      changes.addAll(
        PluginHibernationStore.recordActiveDay(db, plugins, day(n)),
      );
    }
    return changes;
  }

  setUp(() {
    db = sqlite3.openInMemory();
    db.execute(_legacySchema);
    PluginSystemDatabase.ensureSchemaUpgrades(db);
    plugins = [_plugin('a')];
    install(plugins.single);
    // היום הראשון שבו המעקב פועל — נקודת ההתחלה, לא יום ללא שימוש.
    expect(PluginHibernationStore.recordActiveDay(db, plugins, day0), isEmpty);
  });

  tearDown(() => db.dispose());

  test('מסד ישן מקבל את הטבלה, ותוסף קיים מתחיל מאפס בלי הקפאה', () {
    final record = PluginHibernationStore.read(db, 'a');
    expect(record.idleActiveDays, 0);
    expect(record.level, PluginHibernationLevel.none);
    expect(record.lastUsedAt, isNull);
    expect(_grants(db, 'a').values, everyElement(isTrue));
  });

  test('29 ימי שימוש באוצריא — עדיין לא; ביום ה-30 בוטלה רק ההפעלה בעלייה', () {
    expect(openApp(from: 0, days: 29), isEmpty);
    expect(PluginHibernationStore.read(db, 'a').idleActiveDays, 29);
    expect(_grants(db, 'a').values, everyElement(isTrue));

    final changes = openApp(from: 29, days: 1);
    expect(changes, hasLength(1));
    expect(changes.single.pluginId, 'a');
    expect(changes.single.level, PluginHibernationLevel.startupRevoked);
    expect(changes.single.revoked, [pluginRunOnStartupPermission]);
    expect(_grants(db, 'a'), {
      pluginRunOnStartupPermission: false,
      'reader.toolbar': true,
      'library.books.read': true,
    });
  });

  test('ביום ה-59 אין שינוי נוסף; ביום ה-60 בוטלו כל ההרשאות', () {
    openApp(from: 0, days: 30);
    expect(openApp(from: 30, days: 29), isEmpty);
    expect(
      PluginHibernationStore.read(db, 'a').level,
      PluginHibernationLevel.startupRevoked,
    );

    final changes = openApp(from: 59, days: 1);
    expect(changes.single.level, PluginHibernationLevel.allRevoked);
    expect(changes.single.revoked, ['library.books.read', 'reader.toolbar']);
    expect(_grants(db, 'a').values, everyElement(isFalse));
    expect(PluginHibernationStore.read(db, 'a').revokedPermissions, {
      pluginRunOnStartupPermission,
      'reader.toolbar',
      'library.books.read',
    });
  });

  test('ימים שבהם התוכנה סגורה אינם נספרים', () {
    // נפתחה שוב רק אחרי 100 ימים — יום שימוש אחד בלבד.
    PluginHibernationStore.recordActiveDay(db, plugins, day(100));
    expect(PluginHibernationStore.read(db, 'a').idleActiveDays, 1);
    expect(_grants(db, 'a').values, everyElement(isTrue));
  });

  test('כמה טעינות באותו יום נספרות כיום אחד', () {
    for (var i = 0; i < 5; i++) {
      PluginHibernationStore.recordActiveDay(
        db,
        plugins,
        day(1).add(Duration(minutes: i)),
      );
    }
    expect(PluginHibernationStore.read(db, 'a').idleActiveDays, 1);
  });

  test('שימוש יזום מאפס את המונה ושומר את מועד השימוש', () {
    openApp(from: 0, days: 29);
    PluginHibernationStore.markUsed(db, 'a', day(29));
    final record = PluginHibernationStore.read(db, 'a');
    expect(record.idleActiveDays, 0);
    expect(record.lastUsedAt, day(29).toUtc());
    expect(openApp(from: 29, days: 29), isEmpty);
    expect(openApp(from: 58, days: 1), hasLength(1));
  });

  test('הפעלה ברקע אינה שימוש: בלי markUsed המונה ממשיך לרוץ', () {
    // רק ממשק המשתמש קורא ל-markUsed; הפעלה ברקע אינה נוגעת ברשומה.
    openApp(from: 0, days: 30);
    expect(
      PluginHibernationStore.read(db, 'a').level,
      PluginHibernationLevel.startupRevoked,
    );
  });

  test('שימוש ברכיב שאינו תוסף מותקן אינו יוצר רשומה', () {
    PluginHibernationStore.markUsed(db, 'builtin.calendar', day(1));
    expect(
      db.select(
        "SELECT 1 FROM plugin_hibernation WHERE plugin_id = 'builtin.calendar'",
      ),
      isEmpty,
    );
  });

  test('תוסף מוחרג אינו נספר ואינו מוקפא', () {
    PluginHibernationStore.setExcluded(db, 'a', true);
    expect(openApp(from: 0, days: 90), isEmpty);
    final record = PluginHibernationStore.read(db, 'a');
    expect(record.excluded, isTrue);
    expect(record.idleActiveDays, 0);
    expect(_grants(db, 'a').values, everyElement(isTrue));
  });

  test('תוסף בפיתוח אינו מוקפא', () {
    plugins = [_plugin('dev', sourceType: 'development')];
    install(plugins.single);
    expect(openApp(from: 0, days: 90), isEmpty);
    expect(_grants(db, 'dev').values, everyElement(isTrue));
  });

  test('תוסף שהותקן אחרי תחילת המעקב מתחיל לספור מיום ההתקנה', () {
    openApp(from: 0, days: 20);
    plugins = [...plugins, _plugin('b')];
    install(plugins.last);
    final changes = openApp(from: 20, days: 10);
    expect(changes.map((c) => c.pluginId), ['a']);
    // יום ההתקנה אינו נספר: 9 ימים בלבד.
    expect(PluginHibernationStore.read(db, 'b').idleActiveDays, 9);
  });

  test('כמה תוספים שהגיעו לסף באותו יום חוזרים יחד (להתראה אחת)', () {
    plugins = [...plugins, _plugin('b')];
    install(plugins.last);
    // יום 1: b נרשם, ו-a היה בשימוש — שניהם מתחילים לספור מאותו יום.
    openApp(from: 0, days: 1);
    PluginHibernationStore.markUsed(db, 'a', day(1));
    expect(openApp(from: 1, days: 29), isEmpty);
    final changes = openApp(from: 30, days: 1);
    expect(changes.map((c) => c.pluginId), ['a', 'b']);
  });

  test('"הסר את שאר ההרשאות" מעביר מיד לשלב השני', () {
    openApp(from: 0, days: 30);
    final change = PluginHibernationStore.revokeAll(db, 'a');
    expect(change!.level, PluginHibernationLevel.allRevoked);
    expect(_grants(db, 'a').values, everyElement(isFalse));
  });

  test('שחזור מחזיר את מה שבוטל, מאפס מונה, ונתוני התוסף נשארים', () {
    db.execute(
      'INSERT INTO plugin_kv_store VALUES (?, ?, ?, ?, ?)',
      ['a', 'default', 'counter', '7', '2026-01-01T00:00:00.000Z'],
    );
    openApp(from: 0, days: 60);
    final restored = PluginHibernationStore.restore(db, 'a');
    expect(restored.toSet(), _permissions.toSet());
    final record = PluginHibernationStore.read(db, 'a');
    expect(record.level, PluginHibernationLevel.none);
    expect(record.idleActiveDays, 0);
    expect(record.revokedPermissions, isEmpty);
    expect(
      db
          .select(
            "SELECT value_json FROM plugin_kv_store WHERE plugin_id = 'a'",
          )
          .single['value_json'],
      '7',
    );
    // ההרשאות עצמן חוזרות במסלול הרגיל של מנהל התוספים, לא כאן.
    for (final permission in restored) {
      PluginSystemDatabase.applyPermission(db, 'a', permission, true);
    }
    expect(_grants(db, 'a').values, everyElement(isTrue));
    // המונה התחיל מחדש: עוד 29 ימים בלי הקפאה.
    expect(openApp(from: 60, days: 29), isEmpty);
  });

  test('עדכון התוסף שומר את מצב ההקפאה, ההחרגה ואת הנתונים', () {
    openApp(from: 0, days: 30);
    final before = PluginHibernationStore.read(db, 'a');
    // עדכון מעביר את ההרשאות הנוכחיות (כמו מתקין התוספים).
    PluginSystemDatabase.applyPluginInstall(
      db,
      plugins.single,
      _grants(db, 'a'),
    );
    final after = PluginHibernationStore.read(db, 'a');
    expect(after.level, before.level);
    expect(after.idleActiveDays, before.idleActiveDays);
    expect(after.revokedPermissions, before.revokedPermissions);
    expect(_grants(db, 'a')[pluginRunOnStartupPermission], isFalse);
  });
}
