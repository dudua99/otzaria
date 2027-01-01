// זמני (win8734, לא ל-PR): #8734 כרטיסייה של תוסף בשני חלונות אמיתיים של
// Windows. השבתה: אזהרה אחת, ושתי הכרטיסיות נסגרות. ואחר כך מחיקה: אותו דבר.
// מבוסס על prbody/shots7883-fix:shots_7883_main.dart (Linux), בלי ספר.
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart' show find;
import 'package:otzaria/core/windowing/app_window_id.dart';
import 'package:otzaria/core/windowing/app_window_keys.dart';
import 'package:otzaria/core/windowing/multiview/view_window_registry.dart';
import 'package:otzaria/core/windowing/window_opener.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/bloc/plugin_system_event.dart';
import 'package:otzaria/plugins/bloc/plugin_system_state.dart';
import 'package:otzaria/plugins/view/plugin_actions.dart';
import 'package:otzaria/plugins/view/plugin_install_screen.dart';
import 'package:otzaria/plugins/view/plugin_settings_screen.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/tool_tab.dart';
import 'package:otzaria/widgets/dialogs/app_dialogs.dart';
import 'package:window_manager/window_manager.dart';

import 'common.dart';

const _archive = String.fromEnvironment('ARCHIVE');
const _pid = 'com.otzaria.design-gallery';

void main() => runGuarded(() async {
  final ctx = await startApp();
  await prepare(ctx);
  final tabs = ctx.read<TabsBloc>();
  final plugins = ctx.read<PluginSystemBloc>();
  note('archive=$_archive exists=${File(_archive).existsSync()}');
  for (final w in ViewWindowRegistry.instance.windows) {
    await w.requestClose();
  }
  tabs.add(CloseAllTabs());
  await wait(const Duration(seconds: 2));
  await windowManager.setSize(const Size(640, 740));
  await windowManager.setPosition(Offset.zero);
  await waitUntil(() => plugins.state is PluginSystemLoaded);
  bool installed() =>
      (plugins.state is PluginSystemLoaded) &&
      (plugins.state as PluginSystemLoaded).plugins.any(
        (p) => p.pluginId == _pid,
      );
  dynamic plugin() => (plugins.state as PluginSystemLoaded).plugins.firstWhere(
    (p) => p.pluginId == _pid,
  );
  bool savedEnabled() => installed() && plugin().savedEnabled as bool;

  Future<void> install() async {
    plugins.add(InstallPluginRequested(_archive, isUserInitiated: true));
    final screen = find.byType(PluginInstallScreen);
    if (!await waitUntil(
      () => screen.evaluate().isNotEmpty,
      timeout: const Duration(seconds: 60),
      throwOnTimeout: false,
    )) {
      note('install dialog did not open; texts=${texts().take(30).toList()}');
      finish('fail', 4);
    }
    await wait(const Duration(seconds: 2));
    await tapFinder(
      find.descendant(of: screen, matching: find.text('התקן')).last,
    );
    await waitUntil(installed, timeout: const Duration(seconds: 60));
    await wait(const Duration(seconds: 3));
    if (!savedEnabled()) {
      plugins.add(EnablePluginRequested(_pid));
      await waitUntil(savedEnabled, timeout: const Duration(seconds: 20));
    }
    note('installed name=${plugin().name} savedEnabled=${savedEnabled()}');
  }

  if (!installed()) await install();
  final name = plugin().name as String;

  late TabsBloc tabs2;
  Future<void> openBoth(String label) async {
    tabs.add(AddTab(ToolTab(toolId: _pid, title: name)));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await wait(const Duration(seconds: 6));
    final opened = await WindowOpener.current.openWindow(
      tab: ToolTab(toolId: _pid, title: name),
      bounds: (left: 640, top: 0, width: 640, height: 740),
      inheritPlacement: false,
    );
    await waitUntil(
      () => AppWindowKeys.registered.length >= 2,
      timeout: const Duration(seconds: 30),
      throwOnTimeout: false,
    );
    await wait(const Duration(seconds: 8));
    final second = AppWindowKeys.registered
        .where((w) => w.id != AppWindowId.primary)
        .where(
          (w) =>
              w.navigator.currentContext?.read<TabsBloc>().state.tabs.any(
                (t) => t is ToolTab && t.toolId == _pid,
              ) ??
              false,
        )
        .firstOrNull;
    if (second == null) {
      note('$label no second window opened=$opened');
      finish('fail', 5);
    }
    tabs2 = second!.navigator.currentContext!.read<TabsBloc>();
    note(
      '$label second window opened=$opened runnerWindows=${runnerWindows().length}',
    );
  }

  bool hasTab(TabsBloc b) =>
      b.state.tabs.any((t) => t is ToolTab && t.toolId == _pid);
  void logTabs(String label) {
    String list(TabsBloc b) => b.state.tabs
        .map((t) => '${t.runtimeType}:${t.title}')
        .toList()
        .toString();
    note(
      '$label main=${list(tabs)} second=${list(tabs2)} '
      'installed=${installed()} savedEnabled=${savedEnabled()} '
      'disabledMsg=${find.textContaining('מושבת').evaluate().length}',
    );
  }

  BuildContext navCtx() => AppWindowKeys.registered
      .firstWhere((w) => w.id == AppWindowId.primary)
      .navigator
      .currentContext!;
  final dialog = find.byType(AppDialog);

  Future<void> tapButton(String text) async {
    final f = find.descendant(of: dialog, matching: find.text(text));
    note('tap "$text" found=${f.evaluate().length}');
    if (f.evaluate().isNotEmpty) await tapFinder(f.last);
    await wait(const Duration(seconds: 3));
  }

  // ---- 1. השבתה ----
  await openBoth('A');
  logTabs('A two windows');
  await shot('${phase}_8734_0_two_windows');
  unawaited(Future.sync(() => togglePluginEnabled(navCtx(), plugin())));
  await waitUntil(
    () => dialog.evaluate().isNotEmpty || !savedEnabled(),
    timeout: const Duration(seconds: 20),
    throwOnTimeout: false,
  );
  await wait(const Duration(seconds: 2));
  note(
    'A disable: dialogs=${dialog.evaluate().length} texts=${dialog.evaluate().isEmpty ? [] : texts(dialog)}',
  );
  await shot('${phase}_8734_1_disable_warning');
  if (dialog.evaluate().isNotEmpty) await tapButton('המשך');
  await waitUntil(
    () => !savedEnabled(),
    timeout: const Duration(seconds: 30),
    throwOnTimeout: false,
  );
  await wait(const Duration(seconds: 5));
  logTabs('A after disable');
  note(
    'A RESULT dialogs-shown-at-once=see above mainClosed=${!hasTab(tabs)} secondClosed=${!hasTab(tabs2)}',
  );
  await shot('${phase}_8734_2_after_disable');

  // ---- 2. מחיקה ----
  plugins.add(EnablePluginRequested(_pid));
  await waitUntil(savedEnabled, timeout: const Duration(seconds: 30));
  for (final w in ViewWindowRegistry.instance.windows) {
    await w.requestClose();
  }
  tabs.add(CloseAllTabs());
  await waitUntil(
    () => AppWindowKeys.registered.length == 1,
    timeout: const Duration(seconds: 20),
    throwOnTimeout: false,
  );
  await wait(const Duration(seconds: 3));
  await openBoth('B');
  logTabs('B two windows');
  unawaited(showDeletePluginDialog(navCtx(), plugin()));
  await waitUntil(
    () => dialog.evaluate().isNotEmpty,
    timeout: const Duration(seconds: 20),
    throwOnTimeout: false,
  );
  await wait(const Duration(seconds: 2));
  note(
    'B delete: dialogs=${dialog.evaluate().length} texts=${dialog.evaluate().isEmpty ? [] : texts(dialog)}',
  );
  await shot('${phase}_8734_3_delete_dialog');
  await tapButton('מחק');
  await waitUntil(
    () => !installed(),
    timeout: const Duration(seconds: 60),
    throwOnTimeout: false,
  );
  await wait(const Duration(seconds: 3));
  note(
    'B after delete: further dialogs=${dialog.evaluate().length} ${dialog.evaluate().isEmpty ? '' : texts(dialog)}',
  );
  if (dialog.evaluate().isNotEmpty) {
    await shot('${phase}_8734_3b_second_dialog');
  }
  await wait(const Duration(seconds: 4));
  logTabs('B after delete');
  note(
    'B RESULT installed=${installed()} mainClosed=${!hasTab(tabs)} secondClosed=${!hasTab(tabs2)}',
  );
  await shot('${phase}_8734_4_after_delete');
  note(
    'errors.txt tail: ${errorsSince(0).split('\n').where((l) => l.contains('Message') || l.contains('כותרת') || l.startsWith('===')).take(20).join(' | ')}',
  );
  finish('ok');
});
