import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/app_scope/app_scope_providers.dart';
import 'package:otzaria/app_scope/window_scope_providers.dart';
import 'package:otzaria/history/history_repository.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/tabs_repository.dart';

import '../helpers/memory_settings_cache.dart';

void main() {
  setUpAll(() async {
    await Settings.init(cacheProvider: MemorySettingsCache());
  });

  testWidgets('start of a window reads the saved tabs of its slot once', (
    tester,
  ) async {
    var slotReads = 0;
    final session = WindowTabsSession(
      slot: () {
        slotReads++;
        return null;
      },
    );
    late BuildContext ctx;
    await tester.pumpWidget(
      AppScopeProviders(
        settingsRepository: SettingsRepository(),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: WindowScopeProviders(
            historyRepository: HistoryRepository(),
            tabsSession: session,
            child: Builder(
              builder: (context) {
                ctx = context;
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      ),
    );
    ctx.read<TabsBloc>();
    await tester.pump();
    final afterTabs = slotReads;
    ctx.read<NavigationBloc>();
    await tester.pump();
    debugPrint('slot reads: tabsBloc=$afterTabs, +navigationBloc=$slotReads');
    expect(slotReads, afterTabs);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
