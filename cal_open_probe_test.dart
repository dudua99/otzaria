import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tools/calendar/calendar_screen.dart';
import 'package:otzaria/tools/calendar/widgets/calendar_day_cell.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../test_helpers/memory_cache_provider.dart';
import '../tools/calendar/support/calendar_cubit_fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Asia/Jerusalem'));
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });
  testWidgets('open probe', (tester) async {
    final settingsBloc = SettingsBloc(repository: SettingsRepository())..add(LoadSettings());
    final cubit = CalendarCubit(
      notificationService: FakeNotificationService(),
      googleCalendarService: FakeGoogleCalendarService(),
    );
    addTearDown(cubit.close);
    addTearDown(settingsBloc.close);
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    var emits = 0;
    CalendarState? prev = cubit.state;
    final sub = cubit.stream.listen((s) {
      emits++;
      // ignore: avoid_print
      print('[EMIT] $emits sel=${s.selectedGregorianDate} cur=${s.currentGregorianDate} events=${s.events.length} times=${s.dailyTimes.length} gridKeyEq=${prev?.selectedGregorianDate == s.selectedGregorianDate}');
      prev = s;
    });
    addTearDown(sub.cancel);
    var cells = 0, all = 0;
    final firsts = <String>[];
    final rebuilt = <Element>{};
    debugOnRebuildDirtyWidget = (element, _) {
      all++;
      rebuilt.add(element);
      if (element.widget is HoverableDayCell) cells++;
    };
    addTearDown(() => debugOnRebuildDirtyWidget = null);
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: MultiBlocProvider(providers: [BlocProvider.value(value: settingsBloc), BlocProvider.value(value: cubit)], child: const CalendarWidget()))));
    // ignore: avoid_print
    print('[FRAME] first cells=$cells all=$all emits=$emits');
    for (var i = 0; i < 40; i++) {
      cells = 0; all = 0; firsts.clear(); rebuilt.clear();
      await tester.pump(const Duration(milliseconds: 50));
      final roots = <String, int>{};
      for (final e in rebuilt) {
        var hasRebuiltAncestor = false;
        final chain = <String>[];
        e.visitAncestorElements((a) {
          if (rebuilt.contains(a)) { hasRebuiltAncestor = true; return false; }
          if (chain.length < 12) chain.add(a.widget.runtimeType.toString());
          return true;
        });
        if (!hasRebuiltAncestor) {
          final k = '${e.widget.runtimeType} <- ${chain.where((n) => !n.startsWith('_') ).take(8).join(' < ')}';
          roots[k] = (roots[k] ?? 0) + 1;
        }
      }
      firsts.addAll(roots.entries.map((e) => '${e.value}x ${e.key}'));
      // ignore: avoid_print
      if (all > 0) print('[FRAME] $i cells=$cells all=$all emits=$emits\n   ${firsts.join('\n   ')}');
    }
  });
}
