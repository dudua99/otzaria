// QA fresh0101h: עריכת אירוע קיים שהופך לשנתי עברי באדר ב׳.

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kosher_dart/kosher_dart.dart';
import 'package:otzaria/core/ui_snack.dart';
import 'package:otzaria/tools/calendar/bloc/calendar_cubit.dart';
import 'package:otzaria/tools/calendar/dialogs/calendar_event_dialog.dart';
import 'package:otzaria/widgets/controls/action_buttons.dart';
import 'package:otzaria/widgets/misc/app_dropdown_field.dart';

import '../../../support/golden_fonts.dart';

DateTime _hebrew(int year, int month, int day) {
  final date = (JewishDate()..setJewishDate(year, month, day))
      .getGregorianCalendar();
  return DateTime(date.year, date.month, date.day);
}

void main() {
  setUpAll(loadGoldenFonts);

  // י״ד אדר ב׳ תשפ״ד (מעוברת) = 24.3.2024. האירוע הקיים חוזר חודשית.
  testWidgets(
    'אירוע קיים שהופך לשנתי עברי באדר ב׳ נשמר עם אדר ב׳ שמוצג, כמו אירוע חדש',
    (tester) async {
      tester.view.physicalSize = const Size(360, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final existing = CustomEvent(
        id: 'e',
        title: 'יארצייט',
        description: '',
        createdAt: DateTime(2025),
        baseGregorianDate: DateTime(2024, 3, 24),
        baseJewishYear: 5784,
        baseJewishMonth: JewishDate.ADAR_II,
        baseJewishDay: 14,
        recurrenceType: RecurrenceType.monthlyHebrew,
      );
      CalendarEventDialogResult? result;
      await tester.pumpWidget(
        MaterialApp(
          navigatorKey: navigatorKey,
          locale: const Locale('he', 'IL'),
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          supportedLocales: const [Locale('he', 'IL')],
          home: Builder(
            builder: (context) => Scaffold(
              body: ActionButton.neutral(
                text: 'פתח',
                onPressed: () async {
                  result = await showCalendarEventDialog(
                    context: context,
                    state: CalendarState.initial(),
                    existingEvent: existing,
                  );
                },
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('פתח'));
      await tester.pumpAndSettle();
      expect(find.text('בשנה מעוברת'), findsNothing);

      final recurrence = find.byType(AppDropdownField<RecurrenceType>);
      await tester.ensureVisible(recurrence);
      await tester.pumpAndSettle();
      await tester.tap(recurrence);
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('שנתי עברי').last);
      await tester.pumpAndSettle();
      expect(find.text('בשנה מעוברת'), findsOneWidget);

      await tester.tap(find.text('שמור שינויים'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(result, isNotNull);
      expect(result!.recurrenceType, RecurrenceType.annualHebrew);

      // האירוע כפי שנשמר (calendar_screen.dart: copyWith עם leapAdarMonth).
      final saved = existing.copyWith(
        recurrenceType: result!.recurrenceType,
        leapAdarMonth: () => result!.leapAdarMonth,
      );
      // תשפ״ה פשוטה: האירוע צריך לחול בי״ד אדר, כמו אירוע חדש באדר ב׳.
      expect(
        saved.occursOn(_hebrew(5785, JewishDate.ADAR, 14)),
        isTrue,
        reason: 'leapAdarMonth=${result!.leapAdarMonth}',
      );
    },
    variant: TargetPlatformVariant.only(goldenPlatform),
  );
}
