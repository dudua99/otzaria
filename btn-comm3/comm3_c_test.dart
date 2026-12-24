// btn-comm3 C: one commentator on/off with the side commentary panel shown.
// The act sends exactly the event of the panel's checkbox
// (tabbed_commentary_panel.dart onSelectedCommentatorsOverrideChanged ->
// UpdateCommentators(commentators)); the click path itself is not measured.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/tabbed_commentary_panel.dart';

import '../support/action_probe.dart';

Finder _never() => find.byKey(const ValueKey('never'));

TextBookTab? _tab(ProbeContext c) {
  final t = c.tabs.state.currentTab;
  return t is TextBookTab ? t : null;
}

TextBookLoaded? _state(ProbeContext c) {
  final s = _tab(c)?.bloc.state;
  return s is TextBookLoaded ? s : null;
}

const _pick = 'תרגום אונקלוס על בראשית';
List<String> _want = const [];

Future<void> _setup(ProbeContext c) async {
  if (_state(c)?.book.title != 'בראשית') {
    await c.closeAllTabs();
    await c.openBook('בראשית');
    await c.settle();
  }
  if (find.byType(TabbedCommentaryPanel).evaluate().isEmpty) {
    await c.tap(find.byTooltip('הצג מפרשים'));
    await c.waitFor(
      () => find.byType(TabbedCommentaryPanel).evaluate().isNotEmpty,
      'commentary panel',
    );
  }
  await c.waitFor(
    () => _state(c)?.commentatorsLoaded == true && _state(c)?.linksLoading == false,
    'commentators',
  );
  await c.settle(quiet: const Duration(seconds: 1));
  final now = List.of(_state(c)!.activeCommentators);
  _want = now.contains(_pick)
      ? [for (final t in now) if (t != _pick) t]
      : [...now, _pick];
}

final actions = <ProbeAction>[
  ProbeAction(
    'one commentator on/off',
    setup: _setup,
    act: (c) async => _tab(c)!.bloc.add(UpdateCommentators(_want)),
    expect: (c) {
      final s = _state(c);
      return s != null &&
              s.activeCommentators.contains(_pick) == _want.contains(_pick) &&
              !s.linksLoading
          ? find.byType(TabbedCommentaryPanel)
          : _never();
    },
  ),
];

void main() => runActionProbe(actions);
