// QA of btn-reader2: opening a book (late states after the first content frame).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/reader_line/reader_line_render.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';

import '../support/action_probe.dart';
import 'examples_test.dart' as examples;

TextBook? _book;
TextBookTab? _tab;

ProbeAction _open(String name, String title) => ProbeAction(
  name,
  setup: (c) async {
    await c.closeAllTabs();
    final reading = find.descendant(
      of: find.ancestor(
        of: find.text('עיון'),
        matching: find.byType(NavRailItem),
      ),
      matching: find.byType(IconButton),
    );
    if (reading.evaluate().isNotEmpty) await c.tap(reading);
    await c.settle();
    _book = await c.textBook(title);
  },
  act: (c) async {
    _tab = TextBookTab(book: _book!, index: 0, commentators: const []);
    c.tabs.add(AddTab(_tab!));
  },
  expect: (c) =>
      _tab?.bloc.state is TextBookLoaded &&
          find.byType(ReaderLineBlock).evaluate().isNotEmpty
      ? find.byType(ReaderLineBlock)
      : find.byKey(const ValueKey('never')),
);

final actions = <ProbeAction>[
  examples.actions.firstWhere((a) => a.name == 'open text book'),
  _open('open gemara', 'ברכות'),
];

void main() => runActionProbe(actions);
