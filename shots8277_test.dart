// shots-8277 (local, never committed): library search "פלא" / "משנה", grid and
// list view, real library. Captures the whole X screen with ImageMagick.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/widgets/text/otzaria_search_field.dart';

import '../support/action_probe.dart';

final _phase = Platform.environment['SHOTS_PHASE'] ?? 'x';

Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

Finder get _field => find.descendant(
  of: find.byType(OtzariaSearchField),
  matching: find.byType(TextField),
);

Future<void> shot(String name) async {
  final path = '/root/shots77/${_phase}_$name.png';
  final r = await Process.run('import', ['-window', 'root', path]);
  probeLog('[SHOTS] shot $path rc=${r.exitCode} ${r.stderr}');
}

/// Texts on screen in reading order (top to bottom, right to left).
List<String> _ordered(ProbeContext c) {
  final items = <(Offset, String)>[];
  for (final e in find.byType(Text).hitTestable().evaluate()) {
    final t = (e.widget as Text).data ?? '';
    if (t.trim().isEmpty) continue;
    final box = e.renderObject;
    if (box is! RenderBox || !box.hasSize) continue;
    items.add((box.localToGlobal(Offset.zero) + box.size.topRight(Offset.zero), t));
  }
  items.sort((a, b) {
    final dy = (a.$1.dy - b.$1.dy);
    if (dy.abs() > 8) return dy.sign.toInt();
    return (b.$1.dx - a.$1.dx).sign.toInt();
  });
  return [for (final i in items) i.$2];
}

Future<void> one(ProbeContext c, String query, String mode) async {
  final settings = c.tester.element(find.byType(OtzariaSearchField).first).read<SettingsBloc>();
  settings.add(UpdateLibraryViewMode(mode));
  await c.settle();
  await c.enterText(_field, '');
  await c.settle();
  await c.enterText(_field, query);
  await Future<void>.delayed(const Duration(seconds: 3));
  await c.settle();
  await Future<void>.delayed(const Duration(seconds: 1));
  await c.settle();
  final texts = _ordered(c);
  probeLog('[SHOTS] $query/$mode viewMode=${settings.state.libraryViewMode}');
  probeLog('[SHOTS] $query/$mode ordered: ${texts.take(70).join(' | ')}');
  int at(String t) => texts.indexOf(t);
  probeLog('[SHOTS] $query/$mode index: פלא יועץ=${at('פלא יועץ')} ספר הפלאה(first)=${at('ספר הפלאה')} count ספר הפלאה=${texts.where((t) => t == 'ספר הפלאה').length} משנה(first)=${at('משנה')} אינדוקס=${texts.where((t) => t.contains('אינדוקס')).length}');
  await shot('${query == 'פלא' ? 'pele' : 'mishna'}_$mode');
}

final actions = <ProbeAction>[
  ProbeAction(
    'shots 8277',
    setup: (c) async {
      await c.closeAllTabs();
      await c.tap(nav('ספרייה'));
      await c.settle();
      await Future<void>.delayed(const Duration(seconds: 2));
      for (final q in ['פלא', 'משנה']) {
        for (final m in ['grid', 'list']) {
          await one(c, q, m);
        }
      }
    },
    act: (c) async {},
    expect: (c) => find.byType(OtzariaSearchField),
  ),
];

void main() => runActionProbe(actions);
