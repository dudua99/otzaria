import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tools/calendar/calendar_screen.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../test_helpers/memory_cache_provider.dart';
import '../tools/calendar/support/calendar_cubit_fakes.dart';

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 120; i++) {
    await tester.pump(const Duration(milliseconds: 16));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Asia/Jerusalem'));
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  for (final size in [const Size(1400, 900)]) {
  testWidgets('probe $size', (tester) async {
    final settingsBloc = SettingsBloc(repository: SettingsRepository())..add(LoadSettings());
    final cubit = CalendarCubit(
      notificationService: FakeNotificationService(),
      googleCalendarService: FakeGoogleCalendarService(),
    );
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    Future<void> measure(String name, Future<void> Function() action) async {
      final byType = <String, int>{};
      var total = 0;
      final previous = debugOnRebuildDirtyWidget;
      debugOnRebuildDirtyWidget = (element, _) {
        total++;
        var t = '?';
        final re = RegExp(r'^(_?Calendar|_?Zman|Hoverable|_?Day|AppTopBar|BarButton|_?Times|AppIconButton|_?Event|_Molad|_?Parasha|_?Daf|AdaptiveSidePane|ContextOverlay|_?Side|_?Month|_?Week)');
        final own = element.widget.runtimeType.toString();
        if (re.hasMatch(own)) {
          t = own;
        } else {
          element.visitAncestorElements((a) {
            final n = a.widget.runtimeType.toString();
            if (re.hasMatch(n)) { t = n; return false; }
            return true;
          });
        }
        byType[t] = (byType[t] ?? 0) + 1;
      };
      final sw = Stopwatch()..start();
      await action();
      sw.stop();
      debugOnRebuildDirtyWidget = previous;
      final top = byType.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
      // ignore: avoid_print
      print('[CAL] $size | $name | builds=$total ms=${sw.elapsedMilliseconds} | ${top.take(25).map((e) => '${e.key}=${e.value}').join(' ')}');
    }
    await measure('open', () async {
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: MultiBlocProvider(providers: [BlocProvider.value(value: settingsBloc), BlocProvider.value(value: cubit)], child: const CalendarWidget()))));
      await settle(tester);
    });
    for (var i = 0; i < 2; i++) {
      await measure('next month $i', () async { cubit.next(); await settle(tester); });
    }
    for (var i = 0; i < 3; i++) {
      await measure('next day $i', () async { cubit.navigateToNextDay(); await settle(tester); });
    }
    addTearDown(cubit.close);
    addTearDown(settingsBloc.close);
  });
  }
}
