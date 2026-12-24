// btn-reader3: scrolling a long book with the mouse wheel (2,000 lines).
// Local scenario (not for a PR). Reads the local r3 counters of
// combined_book_screen.dart when they exist (instrumented build).
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/indexing/bloc/indexing_event.dart';
import 'package:otzaria/indexing/bloc/indexing_state.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/view/reader_line/reader_line_render.dart';

import '../support/action_probe.dart';

TextBookTab? _tab;
var _done = false;

int _firstVisible() {
  final positions = _tab!.lines.positionsListener.itemPositions.value;
  if (positions.isEmpty) return 0;
  return positions
      .where((p) => p.itemTrailingEdge > 0)
      .map((p) => p.index)
      .reduce((a, b) => a < b ? a : b);
}

Map<String, int> _counters() {
  return const {};
}

ProbeAction _scroll(
  String name,
  String title, {
  int lines = 800,
}) => ProbeAction(
  name,
  setup: (c) async {
    if (Platform.environment['S3_INDEX'] == '1') {
      final bloc = c.appContext.read<IndexingBloc>();
      if (bloc.state is! IndexingInProgress) {
        bloc.add(StartIndexing(await DataRepository.instance.library));
      }
      final until = DateTime.now().add(const Duration(seconds: 180));
      while (DateTime.now().isBefore(until)) {
        final s = bloc.state;
        if (s is IndexingInProgress && (s.booksProcessed ?? 0) >= 3) break;
        await Future<void>.delayed(const Duration(milliseconds: 500));
      }
      final s = bloc.state;
      probeLog(
        'indexing: ${s.runtimeType} ${s.booksProcessed}/${s.totalBooks}',
      );
    }
    await c.closeAllTabs();
    _done = false;
    _tab = await c.openBook(title);
    await c.settle(timeout: const Duration(seconds: 10));
  },
  act: (c) async {
    final box = c.tester.getRect(find.byType(ReaderLineBlock).first);
    final at = Offset(box.center.dx, 400);
    final idle = int.tryParse(Platform.environment['S3_IDLE'] ?? '');
    if (idle != null) {
      final before = c.appContext.read<IndexingBloc>().state.booksProcessed;
      await Future<void>.delayed(Duration(seconds: idle));
      final after = c.appContext.read<IndexingBloc>().state.booksProcessed;
      probeLog('indexing idle ${idle}s: $before -> $after');
      _done = true;
      return;
    }
    final start = _firstVisible();
    var events = 0;
    while (_firstVisible() < start + lines && events < 3000) {
      GestureBinding.instance.handlePointerEvent(
        PointerScrollEvent(
          position: at,
          scrollDelta: const Offset(0, 120),
          kind: PointerDeviceKind.mouse,
        ),
      );
      events++;
      await Future<void>.delayed(const Duration(milliseconds: 25));
    }
    probeLog(
      '$name: scrolled $events wheel events, '
      'from item $start to ${_firstVisible()}',
    );
    final ib = c.appContext.read<IndexingBloc>().state;
    probeLog(
      'indexing after scroll: ${ib.runtimeType} ${ib.booksProcessed}/${ib.totalBooks}',
    );
    _done = true;
  },
  expect: (c) => _done
      ? find.byType(ReaderLineBlock)
      : find.byKey(const ValueKey('never')),
  reset: (c) async {
    await c.settle(timeout: const Duration(seconds: 10));
    final r3 = _counters();
    probeLog(
      '$name: r3 ${r3.entries.map((e) => '${e.key}=${e.value}').join(' ')}',
    );
    final out = Platform.environment['R3_COUNTERS'];
    if (out != null && out.isNotEmpty) {
      File(out).writeAsStringSync(
        '$name\t${r3.entries.map((e) => '${e.key}=${e.value}').join(' ')}\n',
        mode: FileMode.append,
      );
    }
    await c.closeAllTabs();
  },
);

final actions = <ProbeAction>[
  _scroll('scroll gemara', 'ברכות'),
];

void main() => runActionProbe(actions);
