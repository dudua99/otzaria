import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:otzaria/data/sqlite/sqlite3_api.dart';
import 'package:otzaria/plugins/models/installed_plugin.dart';
import 'package:otzaria/plugins/models/plugin_valid_permissions.dart';
import 'package:otzaria/plugins/storage/plugin_system_database.dart';

/// מספר ימי השימוש באוצריא בלי שימוש יזום בתוסף, שאחריהם מבוטלת ההרשאה
/// להפעלה בעליית התוכנה (#7673).
const int pluginHibernationStartupDays = 30;

/// מספר ימי השימוש באוצריא בלי שימוש יזום בתוסף, שאחריהם מבוטלות כל ההרשאות.
const int pluginHibernationAllDays = 60;

/// מצב ההקפאה של הרשאות תוסף שאינו בשימוש — בדומה ל-App Hibernation באנדרואיד.
enum PluginHibernationLevel {
  /// ההרשאות כפי שהמשתמש קבע.
  none,

  /// בוטלה ההרשאה להפעלה בעליית התוכנה.
  startupRevoked,

  /// בוטלו כל ההרשאות.
  allRevoked,
}

/// רשומת השימוש וההקפאה של תוסף אחד.
@immutable
class PluginHibernationRecord {
  final String pluginId;

  /// מועד השימוש היזום האחרון; `null` — לא נרשם שימוש מאז שהמעקב התחיל.
  final DateTime? lastUsedAt;

  /// ימים שבהם אוצריא הייתה בשימוש מאז השימוש היזום האחרון בתוסף.
  final int idleActiveDays;
  final PluginHibernationLevel level;

  /// התוסף הוחרג ממנגנון ההקפאה.
  final bool excluded;

  /// ההרשאות שההקפאה ביטלה — הן בלבד חוזרות בשחזור.
  final List<String> revokedPermissions;

  const PluginHibernationRecord({
    required this.pluginId,
    this.lastUsedAt,
    this.idleActiveDays = 0,
    this.level = PluginHibernationLevel.none,
    this.excluded = false,
    this.revokedPermissions = const [],
  });

  bool get isHibernated => level != PluginHibernationLevel.none;

  factory PluginHibernationRecord.fromRow(Row row) => PluginHibernationRecord(
    pluginId: row['plugin_id'] as String,
    lastUsedAt: switch (row['last_used_at']) {
      final String value => DateTime.tryParse(value),
      _ => null,
    },
    idleActiveDays: row['idle_active_days'] as int,
    level:
        PluginHibernationLevel.values[(row['level'] as int).clamp(
          0,
          PluginHibernationLevel.values.length - 1,
        )],
    excluded: row['excluded'] == 1,
    revokedPermissions: [
      for (final value
          in jsonDecode(row['revoked_permissions'] as String) as List)
        value as String,
    ],
  );
}

/// תוסף שההקפאה שלו התקדמה בבדיקה האחרונה, וההרשאות שבוטלו בה.
typedef PluginHibernationChange = ({
  String pluginId,
  PluginHibernationLevel level,
  List<String> revoked,
});

/// תוסף שהוקפא, להתראה המשותפת.
typedef PluginHibernationNotice = ({
  InstalledPlugin plugin,
  PluginHibernationLevel level,
  List<String> revoked,
});

/// מונה ימי השימוש וההקפאה במסד התוספים. כל הפעולות סטטיות על [Database],
/// כדי שהבדיקות ירוצו על מסד בזיכרון.
abstract final class PluginHibernationStore {
  static const _lastActiveDayKey = 'last_active_day';

  static void createSchema(Database db) {
    db.execute('''
      CREATE TABLE IF NOT EXISTS plugin_hibernation (
        plugin_id TEXT PRIMARY KEY,
        last_used_at TEXT,
        idle_active_days INTEGER NOT NULL DEFAULT 0,
        level INTEGER NOT NULL DEFAULT 0,
        excluded INTEGER NOT NULL DEFAULT 0,
        revoked_permissions TEXT NOT NULL DEFAULT '[]'
      )
    ''');
    db.execute('''
      CREATE TABLE IF NOT EXISTS plugin_hibernation_meta (
        key TEXT PRIMARY KEY,
        value TEXT NOT NULL
      )
    ''');
  }

  static String dayKey(DateTime time) {
    final local = time.toLocal();
    String two(int value) => value.toString().padLeft(2, '0');
    return '${local.year}-${two(local.month)}-${two(local.day)}';
  }

  static PluginHibernationRecord read(Database db, String pluginId) {
    final rows = db.select(
      'SELECT * FROM plugin_hibernation WHERE plugin_id = ?',
      [pluginId],
    );
    return rows.isEmpty
        ? PluginHibernationRecord(pluginId: pluginId)
        : PluginHibernationRecord.fromRow(rows.single);
  }

  static void _ensureRow(Database db, String pluginId) => db.execute(
    'INSERT OR IGNORE INTO plugin_hibernation (plugin_id) VALUES (?)',
    [pluginId],
  );

  /// שימוש יזום: מאפס את המונה. ההרשאות שהוקפאו חוזרות רק בשחזור באישור.
  /// תוסף שאינו מותקן (למשל כלי מובנה) אינו נרשם.
  static void markUsed(Database db, String pluginId, DateTime now) {
    db.execute(
      'INSERT INTO plugin_hibernation (plugin_id, last_used_at) '
      'SELECT ?1, ?2 WHERE EXISTS '
      '(SELECT 1 FROM plugin_installation WHERE plugin_id = ?1) '
      'ON CONFLICT(plugin_id) DO UPDATE SET '
      'last_used_at = excluded.last_used_at, idle_active_days = 0',
      [pluginId, now.toUtc().toIso8601String()],
    );
  }

  static void setExcluded(Database db, String pluginId, bool excluded) {
    _ensureRow(db, pluginId);
    db.execute(
      'UPDATE plugin_hibernation SET excluded = ? WHERE plugin_id = ?',
      [excluded ? 1 : 0, pluginId],
    );
  }

  /// מחזיר את ההרשאות שההקפאה ביטלה ומאפס את ההקפאה ואת המונה. ההרשאות עצמן
  /// מוחזרות על ידי הקורא, באותו מסלול כמו הפעלה ידנית במנהל התוספים.
  static List<String> restore(Database db, String pluginId) {
    final record = read(db, pluginId);
    db.execute(
      'UPDATE plugin_hibernation SET level = 0, idle_active_days = 0, '
      "revoked_permissions = '[]' WHERE plugin_id = ?",
      [pluginId],
    );
    return record.revokedPermissions;
  }

  /// מוחק את הרשומה — בהסרת התוסף בלבד; עדכון ואיפוס נתונים שומרים אותה.
  static void delete(Database db, String pluginId) => db.execute(
    'DELETE FROM plugin_hibernation WHERE plugin_id = ?',
    [pluginId],
  );

  /// נקרא בכל טעינת תוספים. ביום חדש שבו אוצריא בשימוש מוסיף יום לכל תוסף,
  /// ומקפיא את מי שעבר את הסף. ימים שבהם התוכנה סגורה אינם נספרים — רק ימים
  /// שבהם היא נפתחה.
  static List<PluginHibernationChange> recordActiveDay(
    Database db,
    List<InstalledPlugin> plugins,
    DateTime now,
  ) {
    final today = dayKey(now);
    final rows = db.select(
      'SELECT value FROM plugin_hibernation_meta WHERE key = ?',
      [_lastActiveDayKey],
    );
    final lastDay = rows.isEmpty ? null : rows.single['value'] as String;
    if (lastDay == today) return const [];

    final changes = <PluginHibernationChange>[];
    db.execute('SAVEPOINT sp_plugin_hibernation');
    try {
      db.execute(
        'INSERT OR REPLACE INTO plugin_hibernation_meta (key, value) '
        'VALUES (?, ?)',
        [_lastActiveDayKey, today],
      );
      for (final plugin in plugins) {
        // תוסף בפיתוח נטען מחדש כל הזמן — ההקפאה לא נועדה לו.
        if (plugin.isDevelopment) continue;
        final id = plugin.pluginId;
        final isNew = db.select(
          'SELECT 1 FROM plugin_hibernation WHERE plugin_id = ?',
          [id],
        ).isEmpty;
        _ensureRow(db, id);
        // היום הראשון שבו התוסף נראה הוא נקודת ההתחלה, לא יום ללא שימוש.
        if (lastDay == null || isNew) continue;
        db.execute(
          'UPDATE plugin_hibernation SET idle_active_days = '
          'idle_active_days + 1 WHERE plugin_id = ? AND excluded = 0',
          [id],
        );
        final change = _advance(db, read(db, id));
        if (change != null) changes.add(change);
      }
      db.execute('RELEASE SAVEPOINT sp_plugin_hibernation');
    } catch (_) {
      db.execute('ROLLBACK TO SAVEPOINT sp_plugin_hibernation');
      db.execute('RELEASE SAVEPOINT sp_plugin_hibernation');
      rethrow;
    }
    return changes;
  }

  /// מעביר מיד לשלב השני (ביטול שאר ההרשאות) — הבחירה "הסר את שאר ההרשאות"
  /// בהתראה.
  static PluginHibernationChange? revokeAll(Database db, String pluginId) {
    _ensureRow(db, pluginId);
    return _advance(
      db,
      read(db, pluginId),
      target: PluginHibernationLevel.allRevoked,
    );
  }

  static PluginHibernationChange? _advance(
    Database db,
    PluginHibernationRecord record, {
    PluginHibernationLevel? target,
  }) {
    if (record.excluded) return null;
    final reached =
        target ??
        (record.idleActiveDays >= pluginHibernationAllDays
            ? PluginHibernationLevel.allRevoked
            : record.idleActiveDays >= pluginHibernationStartupDays
            ? PluginHibernationLevel.startupRevoked
            : PluginHibernationLevel.none);
    if (reached.index <= record.level.index) return null;

    final granted = [
      for (final row in db.select(
        'SELECT permission FROM plugin_permission_grant '
        'WHERE plugin_id = ? AND granted = 1 ORDER BY permission',
        [record.pluginId],
      ))
        row['permission'] as String,
    ];
    final revoked = reached == PluginHibernationLevel.allRevoked
        ? granted
        : [
            if (granted.contains(pluginRunOnStartupPermission))
              pluginRunOnStartupPermission,
          ];
    for (final permission in revoked) {
      PluginSystemDatabase.applyPermission(
        db,
        record.pluginId,
        permission,
        false,
      );
    }
    db.execute(
      'UPDATE plugin_hibernation SET level = ?, revoked_permissions = ? '
      'WHERE plugin_id = ?',
      [
        reached.index,
        jsonEncode({...record.revokedPermissions, ...revoked}.toList()),
        record.pluginId,
      ],
    );
    return (pluginId: record.pluginId, level: reached, revoked: revoked);
  }
}

/// גישה אסינכרונית ל-[PluginHibernationStore] דרך מסד התוספים של האפליקציה.
class PluginHibernationService {
  PluginHibernationService({
    Future<Database> Function()? database,
    DateTime Function()? clock,
  }) : _database = database ?? (() => PluginSystemDatabase.instance.database),
       _clock = clock ?? DateTime.now;

  static final PluginHibernationService instance = PluginHibernationService();

  final Future<Database> Function() _database;
  final DateTime Function() _clock;

  /// pluginId → היום שבו השימוש כבר נרשם; מונע כתיבה בכל לחיצה.
  final Map<String, String> _markedToday = {};

  /// נקרא אחרי שמשהו בממשק שינה רשומה — מנהל התוספים מתרענן.
  final ValueNotifier<int> changes = ValueNotifier(0);

  Future<PluginHibernationRecord> read(String pluginId) async =>
      PluginHibernationStore.read(await _database(), pluginId);

  Future<List<PluginHibernationChange>> recordActiveDay(
    List<InstalledPlugin> plugins,
  ) async {
    final result = PluginHibernationStore.recordActiveDay(
      await _database(),
      plugins,
      _clock(),
    );
    if (result.isNotEmpty) changes.value++;
    return result;
  }

  /// שימוש יזום בתוסף. מחזיר את הרשומה כשהתוסף מוקפא, כדי שהממשק יציע שחזור.
  Future<PluginHibernationRecord?> markUsed(String pluginId) async {
    final now = _clock();
    final today = PluginHibernationStore.dayKey(now);
    if (_markedToday[pluginId] == today) return null;
    _markedToday[pluginId] = today;
    final db = await _database();
    PluginHibernationStore.markUsed(db, pluginId, now);
    changes.value++;
    final record = PluginHibernationStore.read(db, pluginId);
    return record.isHibernated ? record : null;
  }

  Future<void> setExcluded(String pluginId, bool excluded) async {
    PluginHibernationStore.setExcluded(await _database(), pluginId, excluded);
    changes.value++;
  }

  Future<List<String>> restore(String pluginId) async {
    final revoked = PluginHibernationStore.restore(
      await _database(),
      pluginId,
    );
    _markedToday.remove(pluginId);
    changes.value++;
    return revoked;
  }

  Future<PluginHibernationChange?> revokeAll(String pluginId) async {
    final change = PluginHibernationStore.revokeAll(
      await _database(),
      pluginId,
    );
    changes.value++;
    return change;
  }
}

/// רושם שימוש יזום בתוסף מנקודות הכניסה של המשתמש: פתיחת הכרטיסיה או הלוח של
/// התוסף, לחיצה על פריט שלו בסרגל הכלים, בתפריט ההקשר או בחלון החיפוש, וקיצור
/// מקלדת שלו. הפעלה אוטומטית ברקע (עלייה, אירועים, keep-alive) אינה עוברת כאן.
abstract final class PluginUsageTracker {
  /// השירות של התהליך — גם מנהל ההרשאות קורא ממנו. `null` — המעקב כבוי
  /// (בדיקות שאינן עוסקות בו).
  static PluginHibernationService? service;

  /// נקרא כשהמשתמש השתמש בתוסף שהרשאותיו מוקפאות, כדי להציע שחזור.
  static void Function(PluginHibernationRecord record)? onHibernatedPluginUsed;

  static void record(String pluginId) {
    final tracker = service;
    if (tracker == null) return;
    unawaited(
      tracker.markUsed(pluginId).then(
        (record) {
          if (record != null) onHibernatedPluginUsed?.call(record);
        },
        onError: (Object error) =>
            debugPrint('Plugin usage record failed [$pluginId]: $error'),
      ),
    );
  }
}
