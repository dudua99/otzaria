// btn-readerB2: submenus of the reader's context menu (rb6) and the text
// display panel (TextBookDisplayPanel).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/text_book/view/reader_line/reader_line_render.dart';
import 'package:otzaria/text_display/view/text_display_bar_button.dart';

import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/models/link_types.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/text_book/utils/reader_menu_entries.dart';

import '../support/action_probe.dart';

Finder _line(int index) => find.descendant(
  of: find.byType(CombinedView).first,
  matching: find.byWidgetPredicate(
    (w) => w is ReaderLineBlock && w.lineIndex == index,
  ),
);

TextBookLoaded? _loaded(ProbeContext c) {
  final tab = c.tabs.state.currentTab;
  final s = tab is TextBookTab ? tab.bloc.state : null;
  return s is TextBookLoaded ? s : null;
}

Future<void> _closeOverlays(ProbeContext c) async {
  for (var i = 0; i < 3; i++) {
    if (find.text('העתקה').evaluate().isNotEmpty ||
        find.byType(TextDisplayPopupPanel).evaluate().isNotEmpty) {
      await c.tester.tapAt(const Offset(640, 790));
      await c.settle();
    }
  }
}

/// The book is open and finished opening (whole text + links window).
Future<void> _reader(ProbeContext c, [String title = 'בראשית']) async {
  await _closeOverlays(c);
  final tab = c.tabs.state.currentTab;
  if (tab is! TextBookTab || tab.book.title != title) {
    await c.closeAllTabs();
    await c.openBook(title);
  }
  await c.waitFor(() => _line(2).evaluate().isNotEmpty, 'reader lines');
  await c.waitFor(
    () {
      final s = _loaded(c);
      final flags = s?.loadedLineFlags;
      return s != null &&
          !s.linksLoading &&
          (flags == null || !flags.contains(false));
    },
    'book settled',
    timeout: const Duration(seconds: 240),
  );
  await c.settle(quiet: const Duration(milliseconds: 500));
}

Future<void> _menu(ProbeContext c) async {
  await _reader(c);
  await c.rightClick(_line(2));
  await c.waitFor(() => find.text('העתקה').evaluate().isNotEmpty, 'menu');
  await c.settle();
}

// btn-links2 lead: does opening the context menu on בראשית line 2 overflow the
// DB read worker (every link row starts link.displayReference at once), so
// that labels stay at their short fallback? LINKS_PREWARM=1 resolves the
// labels 4 at a time before the right click (reference run).
List<Link> _lineLinks = const [];
int _fallbackShown(ProbeContext c) {
  final fallback = {for (final l in _lineLinks) l.fallbackDisplayReference};
  return find
      .byWidgetPredicate((w) => w is Text && fallback.contains(w.data))
      .evaluate()
      .length;
}

void main() => runActionProbe([
  ProbeAction(
    'links labels',
    setup: (c) async {
      await _reader(c);
      final tab = c.tabs.state.currentTab as TextBookTab;
      final links = await TextBookRepository(
        fileSystem: FileSystemData.instance,
      ).getBookLinksInRange(tab.book, startIndex: 2, endIndex: 2);
      _lineLinks = paragraphLinksMenuVisibleLinks([
        for (final l in links)
          if (!LinkTypes.isDependentTextLink(l.connectionType)) l,
      ], null);
      if (Platform.environment['LINKS_PREWARM'] == '1') {
        for (var i = 0; i < _lineLinks.length; i += 4) {
          await Future.wait([
            for (final l in _lineLinks.skip(i).take(4))
              l.displayReference.timeout(
                const Duration(seconds: 3),
                onTimeout: () => '',
              ),
          ]);
        }
      }
      debugPrint(
        '[lo] links ${_lineLinks.length} prewarm=${Platform.environment['LINKS_PREWARM']}',
      );
      await _menu(c);
      await c.tap(find.text('קישורים').last);
      await Future<void>.delayed(const Duration(seconds: 20));
      debugPrint(
        '[lo] after 20 s: texts equal to a fallback label: ${_fallbackShown(c)}',
      );
      await Future<void>.delayed(const Duration(seconds: 20));
      debugPrint(
        '[lo] after 40 s: texts equal to a fallback label: ${_fallbackShown(c)}',
      );
    },
    act: (c) async {},
    expect: (c) => find.byType(Scaffold),
    reset: _closeOverlays,
  ),
]);
