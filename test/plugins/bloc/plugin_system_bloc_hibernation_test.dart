import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/app_scope/process_duties.dart';
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/bloc/plugin_system_event.dart';
import 'package:otzaria/plugins/bloc/plugin_system_state.dart';
import 'package:otzaria/plugins/models/installed_plugin.dart';
import 'package:otzaria/plugins/models/plugin_manifest.dart';
import 'package:otzaria/plugins/models/plugin_permission_grant.dart';
import 'package:otzaria/plugins/models/plugin_toolbar_item.dart';
import 'package:otzaria/plugins/models/plugin_valid_permissions.dart';
import 'package:otzaria/plugins/repository/plugin_registry_repository.dart';
import 'package:otzaria/plugins/services/plugin_hibernation.dart';
import 'package:otzaria/plugins/services/plugin_toolbar_registry.dart';
import 'package:sqlite3/sqlite3.dart';

InstalledPlugin _plugin(String id) => InstalledPlugin(
  pluginId: id,
  name: 'תוסף $id',
  version: '1.0.0',
  installPath: '/x/$id',
  entrypointPath: 'index.html',
  enabled: true,
  pinned: true,
  manifest: PluginManifest.fromJson({
    'schemaVersion': 1,
    'id': id,
    'name': 'תוסף $id',
    'version': '1.0.0',
    'entrypoint': 'index.html',
    'permissions': [pluginRunOnStartupPermission, 'reader.toolbar'],
  }),
  installedAt: DateTime.utc(2026, 1, 1),
  updatedAt: DateTime.utc(2026, 1, 1),
);

class _FakeRepo implements PluginRegistryRepository {
  final List<InstalledPlugin> plugins;
  final writes = <(String, String, bool)>[];
  _FakeRepo(this.plugins);

  @override
  Future<void> setPermission(String id, String perm, bool granted) async =>
      writes.add((id, perm, granted));

  @override
  Future<List<String>> getGrantedPermissionNames(String id) async => [];

  @override
  Future<List<PluginPermissionGrant>> getPluginPermissions(String id) async =>
      [];

  @override
  Future<bool?> getPermission(String id, String perm) async => null;

  @override
  Future<String?> getNewTabPageOwner() async => null;

  @override
  Future<List<InstalledPlugin>> getAllPlugins() async => List.of(plugins);

  @override
  Future<List<InstalledPlugin>> getDevelopmentPlugins() async => [];

  @override
  Future<InstalledPlugin?> getPlugin(String id) async => null;

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

/// השירות האמיתי, אבל ה"יום" שהבדיקה בוחרת קובע מה הוקפא.
class _FakeHibernation extends PluginHibernationService {
  List<PluginHibernationChange> next = const [];
  int checks = 0;
  final restored = <String>[];
  final excluded = <String, bool>{};

  _FakeHibernation()
    : super(database: () async => throw UnimplementedError('no db'));

  @override
  Future<List<PluginHibernationChange>> recordActiveDay(
    List<InstalledPlugin> plugins,
  ) async {
    checks++;
    final result = next;
    next = const [];
    return result;
  }

  @override
  Future<List<String>> restore(String pluginId) async {
    restored.add(pluginId);
    return [pluginRunOnStartupPermission, 'reader.toolbar'];
  }

  @override
  Future<void> setExcluded(String pluginId, bool value) async =>
      excluded[pluginId] = value;
}

void main() {
  const toolbarItem = PluginToolbarItem(
    id: 'button',
    title: 'Button',
    icon: 'apps_24_regular',
  );

  late _FakeRepo repo;
  late _FakeHibernation hibernation;
  late List<List<PluginHibernationNotice>> notices;

  PluginSystemBloc createBloc({bool owner = true}) {
    final bloc = PluginSystemBloc(
      repository: repo,
      processDuties: ProcessDuties(isProcessOwner: () => owner),
      hibernation: hibernation,
      onPluginsHibernated: notices.add,
    );
    addTearDown(bloc.close);
    return bloc;
  }

  setUp(() {
    repo = _FakeRepo([_plugin('a'), _plugin('b')]);
    hibernation = _FakeHibernation();
    notices = [];
  });

  tearDown(() {
    PluginToolbarRegistry.instance.removeAll('a');
    PluginToolbarRegistry.instance.removeAll('b');
  });

  test('כמה תוספים שהוקפאו באותה טעינה — התראה אחת משותפת', () async {
    hibernation.next = [
      (
        pluginId: 'a',
        level: PluginHibernationLevel.startupRevoked,
        revoked: [pluginRunOnStartupPermission],
      ),
      (
        pluginId: 'b',
        level: PluginHibernationLevel.allRevoked,
        revoked: [pluginRunOnStartupPermission, 'reader.toolbar'],
      ),
    ];
    final bloc = createBloc()..add(LoadPlugins());
    await expectLater(bloc.stream, emitsThrough(isA<PluginSystemLoaded>()));

    expect(notices, hasLength(1));
    expect(notices.single.map((n) => (n.plugin.pluginId, n.level)), [
      ('a', PluginHibernationLevel.startupRevoked),
      ('b', PluginHibernationLevel.allRevoked),
    ]);
  });

  test('תוסף שלא בוטלה לו אף הרשאה אינו מופיע בהתראה', () async {
    hibernation.next = [
      // אחרי 30 יום, אבל ההפעלה בעלייה לא הייתה מופעלת — לא הוקפא דבר.
      (
        pluginId: 'a',
        level: PluginHibernationLevel.startupRevoked,
        revoked: [],
      ),
      (
        pluginId: 'b',
        level: PluginHibernationLevel.allRevoked,
        revoked: ['reader.toolbar'],
      ),
    ];
    final bloc = createBloc()..add(LoadPlugins());
    await expectLater(bloc.stream, emitsThrough(isA<PluginSystemLoaded>()));

    expect(notices.expand((n) => n).map((n) => n.plugin.pluginId), ['b']);
  });

  test('ההקפאה נאכפת בתשתית: הרשאה שבוטלה מסירה את מה שהתוסף רשם', () async {
    PluginToolbarRegistry.instance.register('b', toolbarItem);
    hibernation.next = [
      (
        pluginId: 'b',
        level: PluginHibernationLevel.allRevoked,
        revoked: ['reader.toolbar'],
      ),
    ];
    final bloc = createBloc()..add(LoadPlugins());
    await expectLater(bloc.stream, emitsThrough(isA<PluginSystemLoaded>()));

    expect(repo.writes, [('b', 'reader.toolbar', false)]);
    expect(PluginToolbarRegistry.instance.getAll(), isEmpty);
  });

  test('בלי שינוי אין התראה', () async {
    final bloc = createBloc()..add(LoadPlugins());
    await expectLater(bloc.stream, emitsThrough(isA<PluginSystemLoaded>()));
    expect(hibernation.checks, 1);
    expect(notices, isEmpty);
  });

  test('חלון משני אינו סופר ימים ואינו מקפיא', () async {
    hibernation.next = [
      (
        pluginId: 'a',
        level: PluginHibernationLevel.startupRevoked,
        revoked: [pluginRunOnStartupPermission],
      ),
    ];
    final bloc = createBloc(owner: false)..add(LoadPlugins());
    await expectLater(bloc.stream, emitsThrough(isA<PluginSystemLoaded>()));
    expect(hibernation.checks, 0);
    expect(notices, isEmpty);
  });

  test('שחזור מחזיר כל הרשאה שבוטלה דרך המסלול הרגיל', () async {
    createBloc().add(const RestorePluginPermissionsRequested('b'));
    for (var i = 0; i < 100 && repo.writes.length < 2; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }

    expect(hibernation.restored, ['b']);
    expect(
      repo.writes,
      containsAll([
        ('b', pluginRunOnStartupPermission, true),
        ('b', 'reader.toolbar', true),
      ]),
    );
  });

  test('החרגה נשמרת בשירות ההקפאה', () async {
    final bloc = createBloc()
      ..add(const SetPluginHibernationExcludedRequested('a', excluded: true));
    await expectLater(bloc.stream, emitsThrough(isA<PluginSystemLoaded>()));
    expect(hibernation.excluded, {'a': true});
  });

  test('השימוש היזום נרשם במסד, וכלי מובנה אינו נרשם', () async {
    final db = sqlite3.openInMemory();
    addTearDown(db.dispose);
    db.execute(
      'CREATE TABLE plugin_installation (plugin_id TEXT PRIMARY KEY)',
    );
    db.execute("INSERT INTO plugin_installation VALUES ('a')");
    PluginHibernationStore.createSchema(db);
    final service = PluginHibernationService(database: () async => db);
    PluginUsageTracker.service = service;
    addTearDown(() => PluginUsageTracker.service = null);

    PluginUsageTracker.record('a');
    PluginUsageTracker.record('builtin.calendar');
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);

    expect((await service.read('a')).lastUsedAt, isNotNull);
    expect(
      db
          .select('SELECT plugin_id FROM plugin_hibernation')
          .map(
            (r) => r['plugin_id'],
          ),
      ['a'],
    );
  });
}
