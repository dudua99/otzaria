// Real-app screenshot scenario for #8167 (local only, never committed).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search_feedback/search_feedback_service.dart';
import 'package:otzaria/semantic_search/repository/semantic_search_repository.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';

import 'package:otzaria/widgets/navigation/sidebar_nav_item.dart';
import '../support/action_probe.dart';

Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

void note(String s) => stdout.writeln('[SHOTS] $s');

Future<void> shot(String name) async {
  final dir = Platform.environment['SHOTS_DIR'] ?? '/tmp/shots';
  File('$dir/ready_$name.txt').writeAsStringSync('1');
  final done = File('$dir/done_$name.txt');
  for (var i = 0; i < 300 && !done.existsSync(); i++) {
    await Future<void>.delayed(const Duration(milliseconds: 100));
  }
  note('shot $name done=${done.existsSync()}');
}

void main() => runActionProbe([
  ProbeAction(
    'shot offline message',
    setup: (c) async {
      await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
      await Settings.setValue<bool>(SettingsRepository.keyOfflineMode, true);
      await SearchFeedbackService.instance.grant();
      await SemanticSearchRepository.instance.enableAndDownload();
      final av = SemanticSearchRepository.instance.availability;
      note('availability phase=${av.phase} hidden=${av.hiddenReason} failure=${av.failure?.kind}');
      await c.tap(nav('הגדרות'));
      await c.settle();
      for (final e in find.text('מערכת').evaluate().toList()) {
        note('tab candidate ${e.widget.runtimeType} at ${(e.renderObject as RenderBox).localToGlobal(Offset.zero)}');
      }
      final item = find.byWidgetPredicate(
        (w) => w is SidebarNavItem && w.label == 'מערכת',
      );
      note('sidebar items: ${item.evaluate().length}');
      (item.evaluate().first.widget as SidebarNavItem).onTap();
      await c.settle();
      note('system tab texts: ${find.textContaining('חיפוש חכם').evaluate().map((e) => (e.widget as Text).data).toList()}');
      final tile = find.byKey(const ValueKey('semantic-data-status'));
      await c.waitFor(() => tile.evaluate().isNotEmpty, 'semantic tile');
      await Scrollable.ensureVisible(tile.evaluate().first, alignment: 0.3);
      await c.settle();
      for (final e in find
          .descendant(of: tile, matching: find.byType(Text))
          .evaluate()) {
        final w = e.widget as Text;
        note('tile text: ${w.data ?? w.textSpan?.toPlainText()}');
      }
      final rail = find.byType(NavRailItem).evaluate().length;
      note('nav rail items $rail; hebrew nav: ${find.text('ספרייה').evaluate().isNotEmpty}');
      note('indexing toast: ${find.textContaining('אינדוקס').evaluate().isNotEmpty}');
      await shot('offline_message');
    },
    act: (c) async {},
    expect: (c) => find.byKey(const ValueKey('semantic-data-status')),
  ),
]);
