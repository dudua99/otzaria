// בחירת יום בלוח לא בונה מחדש את כפתורי הסרגל העליון: רק התאריך מתחלף.
// שינוי שהכפתורים מציגים (תצוגה, פאנל, חיפוש, סנכרון, ערכת נושא) עדיין
// בונה אותם, ולחיצה אחרי כמה ימים פועלת על היום האחרון.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kosher_dart/kosher_dart.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tools/calendar/calendar_screen.dart';
import 'package:otzaria/tools/calendar/helpers/calendar_date_helpers.dart';
import 'package:otzaria/tools/calendar/widgets/calendar_side_panel.dart';
import 'package:otzaria/theme/app_density.dart';
import 'package:otzaria/tools/calendar/widgets/calendar_top_bar.dart';
import 'package:otzaria/widgets/controls/bar_button.dart';
import 'package:otzaria/widgets/controls/segmented_control.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../../../test_helpers/memory_cache_provider.dart';
import '../support/calendar_cubit_fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Asia/Jerusalem'));
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  late CalendarCubit cubit;
  late SettingsBloc settingsBloc;

  setUp(() {
    settingsBloc = SettingsBloc(repository: SettingsRepository())
      ..add(LoadSettings());
    cubit = CalendarCubit(
      notificationService: FakeNotificationService(),
      googleCalendarService: FakeGoogleCalendarService(),
    );
  });

  tearDown(() async {
    await cubit.close();
    await settingsBloc.close();
  });

  Future<void> pumpCalendar(WidgetTester tester, double width) async {
    tester.view.physicalSize = Size(width, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MultiBlocProvider(
            providers: [
              BlocProvider.value(value: settingsBloc),
              BlocProvider.value(value: cubit),
            ],
            child: const CalendarWidget(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  /// כמה כפתורים של הסרגל העליון נבנו מחדש בזמן [action]. כפתורי הפאנל
  /// הצדדי מציגים את היום הנבחר, ולכן לא נספרים.
  Future<int> barButtonBuilds(
    WidgetTester tester,
    void Function() action,
  ) async {
    var builds = 0;
    final previous = debugOnRebuildDirtyWidget;
    debugOnRebuildDirtyWidget = (element, _) {
      if (element.widget is BarButton &&
          element.findAncestorWidgetOfExactType<CalendarTopBar>() != null) {
        builds++;
      }
    };
    try {
      action();
      await tester.pumpAndSettle();
    } finally {
      debugOnRebuildDirtyWidget = previous;
    }
    return builds;
  }

  (JewishDate, DateTime) otherDayInMonth() {
    final selected = cubit.state.selectedJewishDate;
    final day = selected.getJewishDayOfMonth() == 10 ? 20 : 10;
    final jd = JewishDate()
      ..setJewishDate(selected.getJewishYear(), selected.getJewishMonth(), day);
    return (jd, jd.getGregorianCalendar());
  }

  bool barShowsDay(WidgetTester tester, DateTime date) {
    final bar = find.byType(CalendarTopBar);
    final greg =
        '${date.day} ${getGregorianMonthName(date.month)} ${date.year}';
    return tester
        .widgetList<RichText>(
          find.descendant(of: bar, matching: find.byType(RichText)),
        )
        .any((t) => t.text.toPlainText().contains(greg));
  }

  for (final (name, width) in [
    ('צר', 500.0),
    ('בינוני', 700.0),
    ('רחב', 1400.0),
  ]) {
    testWidgets('בחירת יום לא בונה את כפתורי הסרגל ($name)', (tester) async {
      await pumpCalendar(tester, width);
      final buttonsBefore = find
          .descendant(
            of: find.byType(CalendarTopBar),
            matching: find.byType(BarButton),
          )
          .evaluate()
          .length;
      final (jd, date) = otherDayInMonth();

      final builds = await barButtonBuilds(
        tester,
        () => cubit.selectDate(jd, date),
      );

      expect(builds, 0);
      expect(barShowsDay(tester, date), isTrue);
      expect(
        find
            .descendant(
              of: find.byType(CalendarTopBar),
              matching: find.byType(BarButton),
            )
            .evaluate()
            .length,
        buttonsBefore,
      );
    });
  }

  testWidgets('מעבר חודש, שינוי תצוגה ופאנל עדיין מעדכנים את הסרגל', (
    tester,
  ) async {
    await pumpCalendar(tester, 1400);

    final nextBuilds = await barButtonBuilds(tester, cubit.next);
    expect(nextBuilds, 0);
    expect(barShowsDay(tester, cubit.state.selectedGregorianDate), isTrue);

    final viewBuilds = await barButtonBuilds(
      tester,
      () => cubit.changeCalendarView(CalendarView.week),
    );
    expect(viewBuilds, greaterThan(0));
    final switcher = tester.widget<AppSegmentedControl<CalendarView>>(
      find.byType(AppSegmentedControl<CalendarView>),
    );
    expect(switcher.currentValue, CalendarView.week);

    BarButton settingsButton() => tester.widget<BarButton>(
      find.ancestor(
        of: find.byTooltip('הגדרות לוח שנה'),
        matching: find.byType(BarButton),
      ),
    );
    expect(settingsButton().selected, isFalse);
    await tester.tap(find.byTooltip('הגדרות לוח שנה'));
    await tester.pumpAndSettle();
    expect(settingsButton().selected, isTrue);
  });

  testWidgets('חיבור Google מציג את סטטוס הסנכרון בסרגל', (tester) async {
    await pumpCalendar(tester, 1400);
    expect(find.text('Google'), findsNothing);

    // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
    cubit.emit(cubit.state.copyWith(googleCalendarEnabled: true));
    await tester.pumpAndSettle();

    expect(find.text('Google'), findsOneWidget);
  });

  group('סרגל לבד', () {
    late ValueNotifier<CalendarState> state;
    late ValueNotifier<ThemeData> theme;
    late ValueNotifier<
      ({
        bool searchOpen,
        bool settingsOpen,
        bool sideVisible,
        CalendarSidePanelView sideView,
      })
    >
    flags;
    final printed = <DateTime>[];

    setUp(() {
      printed.clear();
      state = ValueNotifier(
        CalendarState.initial().copyWith(
          selectedGregorianDate: DateTime(2026, 11, 17),
          calendarType: CalendarType.gregorian,
        ),
      );
      theme = ValueNotifier(ThemeData.light());
      flags = ValueNotifier((
        searchOpen: false,
        settingsOpen: false,
        sideVisible: false,
        sideView: CalendarSidePanelView.events,
      ));
    });

    Future<void> pumpBar(WidgetTester tester) async {
      tester.view.physicalSize = const Size(1400, 700);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ValueListenableBuilder<ThemeData>(
          valueListenable: theme,
          builder: (context, t, _) => MaterialApp(
            theme: t,
            home: BlocProvider.value(
              value: settingsBloc,
              child: Scaffold(
                body: ValueListenableBuilder<CalendarState>(
                  valueListenable: state,
                  // כמו המסך: סגירה חדשה בכל בנייה, שלוכדת את המצב שלה.
                  builder: (context, s, _) => ValueListenableBuilder(
                    valueListenable: flags,
                    builder: (context, f, _) => CalendarTopBar(
                      state: s,
                      onJumpToToday: () {},
                      onPreviousPeriod: () {},
                      onNextPeriod: () {},
                      onViewChanged: (_) {},
                      activeSidePanelView: f.sideView,
                      isSidePanelVisible: f.sideVisible,
                      isSettingsPanelOpen: f.settingsOpen,
                      onToggleTimesPanel: () {},
                      onToggleEventsPanel: () {},
                      onToggleSettingsPanel: () {},
                      onPrint: () => printed.add(s.selectedGregorianDate),
                      isJumpToDateSearchOpen: f.searchOpen,
                      onToggleJumpToDateSearch: () {},
                      onCloseJumpToDateSearch: () {},
                      parseInputDate: (_) => null,
                      onJumpToDateSelected: (_) {},
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('הדפסה אחרי כמה ימים מדפיסה את היום האחרון', (tester) async {
      await pumpBar(tester);
      for (final day in [18, 19, 20]) {
        state.value = state.value.copyWith(
          selectedGregorianDate: DateTime(2026, 11, day),
        );
        await tester.pumpAndSettle();
      }

      await tester.tap(find.byTooltip('הדפסה'));
      await tester.pump();

      expect(printed, [DateTime(2026, 11, 20)]);
    });

    testWidgets('החלפת ערכת נושא צובעת מחדש את המפרידים', (tester) async {
      await pumpBar(tester);
      Color dividerColor() => tester
          .widget<VerticalDivider>(find.byType(VerticalDivider).first)
          .color!;
      final light = ThemeData.light().colorScheme.outline;
      expect(dividerColor(), light.withValues(alpha: 0.32));

      theme.value = ThemeData.dark();
      await tester.pumpAndSettle();

      final dark = ThemeData.dark().colorScheme.outline;
      expect(dividerColor(), dark.withValues(alpha: 0.32));
    });

    testWidgets('כל ערך שהכפתורים מציגים בונה אותם מחדש', (tester) async {
      await pumpBar(tester);
      BarButton button(String tooltip) => tester.widget<BarButton>(
        find
            .ancestor(
              of: find.byTooltip(tooltip),
              matching: find.byType(BarButton),
            )
            .first,
      );
      expect(button('קודם').compact, isFalse);
      expect(button('זמנים').selected, isFalse);

      flags.value = (
        searchOpen: false,
        settingsOpen: true,
        sideVisible: true,
        sideView: CalendarSidePanelView.times,
      );
      await tester.pumpAndSettle();
      expect(button('הגדרות לוח שנה').selected, isTrue);
      expect(button('זמנים').selected, isTrue);
      expect(button('אירועים').selected, isFalse);

      flags.value = (
        searchOpen: false,
        settingsOpen: true,
        sideVisible: true,
        sideView: CalendarSidePanelView.events,
      );
      await tester.pumpAndSettle();
      expect(button('זמנים').selected, isFalse);
      expect(button('אירועים').selected, isTrue);

      flags.value = (
        searchOpen: false,
        settingsOpen: true,
        sideVisible: false,
        sideView: CalendarSidePanelView.events,
      );
      await tester.pumpAndSettle();
      expect(button('אירועים').selected, isFalse);

      flags.value = (
        searchOpen: true,
        settingsOpen: true,
        sideVisible: false,
        sideView: CalendarSidePanelView.events,
      );
      await tester.pumpAndSettle();
      expect(button('סגור מעבר לתאריך').selected, isTrue);

      theme.value = ThemeData.light().copyWith(
        extensions: const [AppDensity.compact],
      );
      await tester.pumpAndSettle();
      expect(button('קודם').compact, isTrue);
    });
  });
}
