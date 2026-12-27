// load-links2: open Genesis as the library does and stay 12 s; links reads are logged by the local instrumentation.
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/utils/navigation/open_book.dart' as nav;

import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';

import '../support/action_probe.dart';

void main() => runActionProbe([
  ProbeAction(
    'open genesis',
    setup: (c) async => c.closeAllTabs(),
    act: (c) async {
      final book = await c.textBook('בראשית');
      nav.bookOpenCoordinatorOf(c.appContext, fromLibrary: true).openBook(book, 0, '');
    },
    expect: (c) => find.textContaining('בראשית ברא'),
    reset: (c) async {
      await Future<void>.delayed(const Duration(seconds: 12));
      await c.closeAllTabs();
    },
  ),
  // A restored tab: TextBookTab.fromJson with a saved choice of one commentator.
  ProbeAction(
    'restored genesis',
    setup: (c) async => c.closeAllTabs(),
    act: (c) async {
      c.tabs.add(AddTab(TextBookTab(
        book: await c.textBook('בראשית'),
        index: 0,
        commentators: const ['רש"י על בראשית'],
      )));
    },
    expect: (c) => find.textContaining('בראשית ברא'),
    reset: (c) async {
      await Future<void>.delayed(const Duration(seconds: 12));
      await c.closeAllTabs();
    },
  ),
]);
