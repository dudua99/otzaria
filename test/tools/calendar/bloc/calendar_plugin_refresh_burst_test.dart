import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/plugins/adapters/plugin_calendar_adapter.dart';
import 'package:otzaria/tools/calendar/bloc/calendar_cubit.dart';
import 'package:otzaria/tools/calendar/services/calendar_alerts_client.dart';
import 'package:otzaria/tools/calendar/services/calendar_alerts_owner.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;

import '../support/calendar_alerts_fakes.dart';
import '../support/calendar_cubit_fakes.dart';

/// מקור אירועי תוסף דרך המתאם האמיתי: כל רשומה שהטוען מחזיר עוברת את
/// הפענוח שרץ ב-isolate הראשי (JSON, תאריך, תאריך עברי).
class _AdapterPluginSource implements CalendarPluginSource {
  final PluginCalendarAdapter adapter;

  _AdapterPluginSource(this.adapter);

  @override
  Future<List<CustomEvent>> loadAndMergePluginEvents(
    List<CustomEvent> existingEvents, {
    String? currentWorkspaceId,
    String? currentBookId,
    String? currentBookUid,
  }) => adapter.loadAndMergePluginEvents(
    existingEvents,
    currentWorkspaceId: currentWorkspaceId,
    currentBookId: currentBookId,
    currentBookUid: currentBookUid,
  );

  @override
  Future<void> removePluginEvent(String eventId, String scope) async {}
}

/// מקור שכל טעינה שלו ממתינה עד שהבדיקה משחררת אותה.
class _HeldPluginSource implements CalendarPluginSource {
  final loads = <Completer<List<CustomEvent>>>[];
  bool held = false;

  @override
  Future<List<CustomEvent>> loadAndMergePluginEvents(
    List<CustomEvent> existingEvents, {
    String? currentWorkspaceId,
    String? currentBookId,
    String? currentBookUid,
  }) {
    if (!held) return Future.value(const []);
    final load = Completer<List<CustomEvent>>();
    loads.add(load);
    return load.future;
  }

  @override
  Future<void> removePluginEvent(String eventId, String scope) async {}
}

/// מקור שמחזיר את הרשומות הנוכחיות אחרי משימה אחת, כמו תשובה מהמסד.
class _AutoPluginSource implements CalendarPluginSource {
  final List<CustomEvent> Function() records;

  _AutoPluginSource(this.records);

  @override
  Future<List<CustomEvent>> loadAndMergePluginEvents(
    List<CustomEvent> existingEvents, {
    String? currentWorkspaceId,
    String? currentBookId,
    String? currentBookUid,
  }) async {
    final snapshot = records();
    await Future<void>.delayed(Duration.zero);
    return snapshot;
  }

  @override
  Future<void> removePluginEvent(String eventId, String scope) async {}
}

Future<CalendarCubit> _cubitWith(CalendarPluginSource source) async {
  final owner = CalendarAlertsOwner(
    store: MemoryAlertsStore(),
    notifications: FakeNotificationService(),
    pluginEvents: () async => const [],
    dedupeDuplicates: false,
  );
  final cubit = CalendarCubit(
    settingsRepository: InMemoryCalendarSettingsRepository(),
    alertsClient: LocalCalendarAlertsClient(owner),
    googleCalendarService: FakeGoogleCalendarService(),
    pluginCalendarAdapter: source,
  );
  addTearDown(() async {
    await cubit.close();
    await owner.idle;
    owner.dispose();
  });
  await cubit.initialized;
  await pumpEventQueue();
  return cubit;
}

CustomEvent _pluginEvent(String id) => CustomEvent(
  id: id,
  title: id,
  description: '',
  createdAt: DateTime(2027),
  baseGregorianDate: DateTime(2027),
  baseJewishYear: 5787,
  baseJewishMonth: 1,
  baseJewishDay: 1,
  recurrenceType: RecurrenceType.none,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(tz_data.initializeTimeZones);

  // #8514: תוסף שמפרסם אירועי לוח ברצף. כל פרסום מבקש רענון, וכל רענון
  // מפענח את כל הרשומות ב-isolate הראשי; N רענונים בו-זמניים פענחו N×N
  // רשומות, ו-DateTime.parse של כל אחת נראה בדגימת התקיעה.
  test('N בקשות רענון בו-זמניות אינן מפענחות את כל הרשומות N פעמים', () async {
    const count = 300;
    final records = [
      for (var i = 0; i < count; i++)
        {
          'plugin_id': 'org.example.daily',
          'key': 'day:$i',
          'scope': 'global',
          'payload_json': jsonEncode({
            'title': 'יום $i',
            'startsAt': DateTime(2027).add(Duration(days: i)).toIso8601String(),
          }),
        },
    ];
    var parsedRecords = 0;
    final source = _AdapterPluginSource(
      PluginCalendarAdapter(
        recordsLoader: (type) async {
          // התשובה מה-isolate של המסד מגיעה בתור משימה נפרדת.
          await Future<void>.delayed(Duration.zero);
          parsedRecords += records.length;
          return records;
        },
      ),
    );
    final owner = CalendarAlertsOwner(
      store: MemoryAlertsStore(),
      notifications: FakeNotificationService(),
      pluginEvents: () async => const [],
      dedupeDuplicates: false,
    );
    final cubit = CalendarCubit(
      settingsRepository: InMemoryCalendarSettingsRepository(),
      alertsClient: LocalCalendarAlertsClient(owner),
      googleCalendarService: FakeGoogleCalendarService(),
      pluginCalendarAdapter: source,
    );
    addTearDown(() async {
      await cubit.close();
      await owner.idle;
      owner.dispose();
    });
    await cubit.initialized;
    parsedRecords = 0;

    await Future.wait([
      for (var i = 0; i < count; i++) cubit.refreshPluginEvents(),
    ]);

    expect(
      cubit.state.events.where((e) => e.id.startsWith('org.example.daily:')),
      hasLength(count),
    );
    expect(
      parsedRecords,
      lessThanOrEqualTo(2 * count),
      reason: 'בקשות שהגיעו בזמן טעינה מתאחדות לטעינה אחת נוספת',
    );
  });

  group('טעינה שמתאחדת', () {
    late _HeldPluginSource source;
    late CalendarCubit cubit;

    setUp(() async {
      source = _HeldPluginSource();
      final owner = CalendarAlertsOwner(
        store: MemoryAlertsStore(),
        notifications: FakeNotificationService(),
        pluginEvents: () async => const [],
        dedupeDuplicates: false,
      );
      cubit = CalendarCubit(
        settingsRepository: InMemoryCalendarSettingsRepository(),
        alertsClient: LocalCalendarAlertsClient(owner),
        googleCalendarService: FakeGoogleCalendarService(),
        pluginCalendarAdapter: source,
      );
      addTearDown(() async {
        await cubit.close();
        await owner.idle;
        owner.dispose();
      });
      await cubit.initialized;
      await pumpEventQueue();
      source.held = true;
    });

    Iterable<String> pluginIds() =>
        cubit.state.events.where((e) => e.id.contains(':')).map((e) => e.id);

    test('בקשה שהגיעה בזמן טעינה שנכשלה מקבלת טעינה משלה', () async {
      // הממתין הראשון יכול לקבל את השגיאה או את הטעינה החדשה; העיקר שהבקשה
      // החדשה לא תאבד.
      final failing = cubit.refreshPluginEvents().catchError((_) {});
      final later = cubit.refreshPluginEvents(currentBookId: 'b');
      source.loads.first.completeError(StateError('db'));
      await pumpEventQueue();

      expect(source.loads, hasLength(2));
      source.loads.last.complete([_pluginEvent('p:b')]);
      await later;
      await failing;
      expect(pluginIds(), ['p:b']);
    });

    test('בקשה מיד אחרי סוף טעינה פותחת טעינה חדשה', () async {
      final first = cubit.refreshPluginEvents();
      Future<void>? next;
      source.loads.single.complete([_pluginEvent('p:1')]);
      scheduleMicrotask(() => next = cubit.refreshPluginEvents());
      await first;
      await pumpEventQueue();

      expect(source.loads, hasLength(2));
      source.loads.last.complete([_pluginEvent('p:2')]);
      await next;
      expect(pluginIds(), ['p:2']);
    });

    test('בקשה ממאזין ל-emit של הטעינה אינה הולכת לאיבוד', () async {
      source.held = false;
      var records = <CustomEvent>[];
      final auto = _AutoPluginSource(() => records);
      final cubit2 = await _cubitWith(auto);
      records = [_pluginEvent('p:1')];
      var asked = false;
      final sub = cubit2.stream.listen((_) {
        if (asked) return;
        asked = true;
        records = [_pluginEvent('p:1'), _pluginEvent('p:2')];
        cubit2.refreshPluginEvents();
      });
      addTearDown(sub.cancel);
      await cubit2.refreshPluginEvents();
      await pumpEventQueue();

      expect(
        cubit2.state.events.where((e) => e.id.contains(':')).map((e) => e.id),
        ['p:1', 'p:2'],
      );
    });
  });
}
