import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tools/calendar/models/calendar_event.dart';
import 'package:otzaria/tools/calendar/services/calendar_alerts_owner.dart';
import 'package:otzaria/tools/calendar/services/calendar_alerts_store.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;

import '../tools/calendar/support/calendar_alerts_fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  tz_data.initializeTimeZones();

  test('#8670: שני כותבים על אחסון אחד, כל פקודה והפעלה מחדש — האירוע החוזר והישן נשארים', () async {
    var now = DateTime(2026, 10, 20, 9);
    final store = MemoryAlertsStore();
    CalendarAlertsOwner make() {
      final o = CalendarAlertsOwner(
        store: store,
        notifications: WindowsLikeNotifications(),
        pluginIds: MemoryPluginIds(),
        pluginEvents: () async => const [],
        now: () => now,
        dedupeDuplicates: false,
        pluginEventsDelay: const Duration(milliseconds: 1),
      );
      addTearDown(() async {
        await o.idle;
        o.dispose();
      });
      return o;
    }

    Map<String, Object?> args(CustomEvent e) => {
      'event': jsonDecode(jsonEncode(e.toJson())),
    };
    final recurring = futureEvent('rec', day: 1).copyWith(
      recurrenceType: RecurrenceType.monthlyGregorian,
    );
    final oldSingle = futureEvent('old', day: 2);
    final a = make();
    await a.execute('upsertEvent', args(recurring));
    await a.execute('upsertEvent', args(oldSingle));
    final b = make();
    now = DateTime(2026, 11, 1, 18, 30); // הגיע מועד המופע וההתראה הוצגה
    final ops = <(CalendarAlertsOwner, String, Map<String, Object?>)>[
      (b, 'snapshot', {}),
      (b, 'upsertEvent', args(futureEvent('x'))),
      (a, 'deleteEvent', {'id': 'x'}),
      (b, 'removeSourceEvents', {'kind': 'google'}),
      (a, 'removeSourceEvents', {'kind': 'ics', 'sourceId': 's'}),
      (b, 'replaceSourceEvents', {'kind': 'google', 'events': []}),
      (a, 'importGoogleEvents', {'before': [], 'events': []}),
      (b, 'discardGoogleWrites', {}),
      (a, 'setNotificationPrefs', {'time': 30}),
      (b, 'setCity', {'city': 'בני ברק'}),
      (a, 'removeIcsSubscription', {'id': 's'}),
    ];
    for (final (owner, op, arg) in ops) {
      final ack = await owner.execute(op, arg);
      expect(ack['ok'], isTrue, reason: op);
      await a.idle;
      await b.idle;
    }
    // הפעלה מחדש: בעלים חדש על אותו אחסון.
    final c = make();
    await c.restoreIfNeeded();
    await c.idle;
    final ids = [
      for (final e in jsonDecode(store.values[CalendarAlertsKeys.events] as String) as List)
        (e as Map)['id'],
    ];
    expect(ids, ['rec', 'old']);
    final stored = CustomEvent.fromJson(
      (jsonDecode(store.values[CalendarAlertsKeys.events] as String) as List).first,
    );
    expect(stored.occursOn(DateTime(2026, 12, 1)), isTrue);
  });
}
