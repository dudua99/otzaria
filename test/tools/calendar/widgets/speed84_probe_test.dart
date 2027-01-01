// SPEED84 probe: rebuilds per navigation action in the real CalendarWidget. Not for a PR.
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kosher_dart/kosher_dart.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tools/calendar/calendar_screen.dart';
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

  Future<void> pumpCalendar(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1400, 900);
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

  Future<void> measure(
    WidgetTester tester,
    String name,
    void Function() action,
  ) async {
    final byType = <String, int>{};
    var total = 0;
    final previous = debugOnRebuildDirtyWidget;
    debugOnRebuildDirtyWidget = (element, _) {
      total++;
      var t = 'other';
      const panels = {'CalendarTopBar','CalendarMainPanel','CalendarTimesPanel','CalendarEventsPanel','CalendarDatePickerPanel','CalendarSidePanel','CalendarSettingsPanel','HoverableDayCell'};
      final self = element.widget.runtimeType.toString();
      if (panels.contains(self)) { t = self; } else {
      element.visitAncestorElements((a) {
        final n = a.widget.runtimeType.toString();
        if (panels.contains(n)) { t = n; return false; }
        return true;
      });}
      if (t == 'other') t = 'other:$self';
      byType[t] = (byType[t] ?? 0) + 1;
    };
    final sw = Stopwatch()..start();
    try {
      action();
      await tester.pumpAndSettle();
    } finally {
      debugOnRebuildDirtyWidget = previous;
    }
    final top = byType.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    debugPrint(
      'SPEED84 $name: total=$total ms=${sw.elapsedMilliseconds} top=${top.take(25).map((e) => '${e.key}:${e.value}').join(', ')}',
    );
  }

  testWidgets('probe', (tester) async {
    await pumpCalendar(tester);
    final sel = cubit.state.selectedJewishDate;
    final day = sel.getJewishDayOfMonth() == 10 ? 20 : 10;
    final jd = JewishDate()
      ..setJewishDate(sel.getJewishYear(), sel.getJewishMonth(), day);
    await measure(tester, 'selectDay', () => cubit.selectDate(jd, jd.getGregorianCalendar()));
    await measure(tester, 'selectDay2', () => cubit.navigateToNextDay());
    await measure(tester, 'nextMonth', cubit.next);
    await measure(tester, 'prevMonth', cubit.previous);
    await measure(tester, 'weekView', () => cubit.changeCalendarView(CalendarView.week));
    await measure(tester, 'nextWeek', cubit.next);
    await measure(tester, 'weekNextDay', cubit.navigateToNextDay);
    await measure(tester, 'dayView', () => cubit.changeCalendarView(CalendarView.day));
    await measure(tester, 'nextDay', cubit.next);
    await measure(tester, 'nextDay2', cubit.next);
    await measure(tester, 'monthView', () => cubit.changeCalendarView(CalendarView.month));
    await measure(tester, 'today', cubit.jumpToToday);
    // events tab active
    await tester.tap(find.byTooltip('אירועים').first);
    await tester.pumpAndSettle();
    await measure(tester, 'EV selectDay', cubit.navigateToNextDay);
    await measure(tester, 'EV selectDay2', cubit.navigateToNextDay);
    // close side panel
    await tester.tap(find.byTooltip('אירועים').first);
    await tester.pumpAndSettle();
    await measure(tester, 'CLOSED selectDay', cubit.navigateToNextDay);
    await measure(tester, 'CLOSED selectDay2', cubit.navigateToNextDay);
    await measure(tester, 'CLOSED nextMonth', cubit.next);
  });
}
