import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/widgets/settings_card.dart';
import 'package:otzaria/tools/calendar/bloc/calendar_cubit.dart';
import 'package:otzaria/tools/calendar/dialogs/calendar_event_dialog.dart';
import 'package:otzaria/tools/calendar/services/calendar_alert_planner.dart';

import '../../helpers/memory_settings_cache.dart';

/// issue #8669: אירוע בלוח השנה לא יכול היה להיות בלי התראה. ברשימת מועד
/// ההתראה לא הייתה אפשרות כזו, ו-notificationMinutes ריק פירושו "ההגדרה
/// הכללית", כך שכל אירוע קיבל תזכורת.

CustomEvent _event({
  RecurrenceType recurrence = RecurrenceType.none,
  bool notificationOff = false,
}) => CustomEvent(
  id: 'e1',
  title: 'שיעור',
  description: '',
  createdAt: DateTime(2026),
  baseGregorianDate: DateTime(2027, 1, 10),
  baseJewishYear: 5787,
  baseJewishMonth: 10,
  baseJewishDay: 1,
  recurrenceType: recurrence,
  weeklyDays: recurrence == RecurrenceType.weekly ? const [7] : null,
  eventTime: const TimeOfDay(hour: 20, minute: 0),
  notificationMinutes: 60,
  notificationOff: notificationOff,
);

List<PlannedAlert> _plan(CustomEvent event) =>
    CalendarAlertPlanner.planEventReminders(
      events: [event],
      enabled: true,
      defaultMinutes: 15,
      soundEnabled: true,
      now: DateTime(2027, 1, 1),
    );

void main() {
  group('מודל', () {
    test('"ללא התראה" נשמר ונטען', () {
      final json = _event(notificationOff: true).toJson();
      expect(json['notificationOff'], isTrue);
      // גרסה ישנה קוראת את הדקות כמו קודם, ולא נתקלת בערך שאינו מספר.
      expect(json['notificationMinutes'], 60);
      expect(CustomEvent.fromJson(json).notificationOff, isTrue);
    });

    test('אירוע ישן, בלי השדה, נשאר עם התראה', () {
      final json = _event().toJson();
      expect(json.containsKey('notificationOff'), isFalse);
      expect(CustomEvent.fromJson(json).notificationOff, isFalse);
    });

    test('copyWith מחזיר את ההתראה', () {
      final event = _event(notificationOff: true);
      expect(event.copyWith(notificationOff: false).notificationOff, isFalse);
      expect(event.copyWith(title: 'אחר').notificationOff, isTrue);
    });
  });

  group('מתזמן ההתראות', () {
    test('אירוע חד-פעמי עם התראה מקבל התראה', () {
      expect(_plan(_event()), hasLength(1));
    });

    for (final recurrence in [RecurrenceType.none, RecurrenceType.weekly]) {
      test('"ללא התראה" — אין התראה ($recurrence)', () {
        expect(
          _plan(_event(recurrence: recurrence, notificationOff: true)),
          isEmpty,
        );
      });
    }
  });

  group('דיאלוג האירוע', () {
    setUp(() async {
      await Settings.init(cacheProvider: MemorySettingsCache());
    });

    Future<Future<CalendarEventDialogResult?> Function()> pumpDialog(
      WidgetTester tester, {
      CustomEvent? existingEvent,
    }) async {
      tester.view.physicalSize = const Size(1000, 1400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      CalendarEventDialogResult? result;
      var closed = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Directionality(
            textDirection: TextDirection.rtl,
            child: Builder(
              builder: (context) => TextButton(
                onPressed: () async {
                  result = await showCalendarEventDialog(
                    context: context,
                    state: CalendarState.initial(),
                    existingEvent: existingEvent,
                  );
                  closed = true;
                },
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );
      return () async {
        expect(closed, isTrue);
        return result;
      };
    }

    SettingsDropdownTile<int> reminderTile(WidgetTester tester) =>
        tester.widget<SettingsDropdownTile<int>>(
          find.byWidgetPredicate(
            (w) => w is SettingsDropdownTile<int> && w.title == 'מועד ההתראה',
          ),
        );

    testWidgets('אפשר לבחור "ללא התראה" ולשמור', (tester) async {
      final result = await pumpDialog(tester);
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).first, 'שיעור');

      final tile = reminderTile(tester);
      final none = tile.entries.where((e) => e.label == 'ללא התראה');
      expect(none, hasLength(1), reason: 'ברשימה חייבת להיות "ללא התראה"');
      tile.onSelected(none.single.value);
      await tester.pumpAndSettle();
      expect(reminderTile(tester).value, none.single.value);

      await tester.tap(find.text('צור'));
      await tester.pumpAndSettle();
      expect((await result())!.notificationOff, isTrue);
    });

    testWidgets('עריכת אירוע בלי התראה מציגה "ללא התראה"', (tester) async {
      final result = await pumpDialog(
        tester,
        existingEvent: _event(notificationOff: true),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      final tile = reminderTile(tester);
      final selected = tile.entries.where((e) => e.value == tile.value);
      expect(selected.single.label, 'ללא התראה');

      // בחירה בזמן מחזירה את ההתראה.
      tile.onSelected(60);
      await tester.pumpAndSettle();
      await tester.tap(find.text('שמור שינויים'));
      await tester.pumpAndSettle();
      final saved = (await result())!;
      expect(saved.notificationOff, isFalse);
      expect(saved.notificationMinutes, 60);
    });
  });
}
