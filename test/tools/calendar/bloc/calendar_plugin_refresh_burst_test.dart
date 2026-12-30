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
}
