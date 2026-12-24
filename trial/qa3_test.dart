// qa-btn-search3: actions while background indexing runs (local scenario, not for a PR).
// The first action (scroll gemara) starts indexing when S3_INDEX=1; the others run while it goes on.
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/search/view/tantivy_search_results.dart';

import '../support/action_probe.dart';
import 'examples_test.dart' as ex;
import 's3_scroll_test.dart' as s3;

const _wanted = {'open text book', 'find-ref typing'};

ProbeAction _logged(ProbeAction a, {String? name, Finder Function(ProbeContext c)? expect}) =>
    ProbeAction(
      name ?? a.name,
      setup: (c) async {
        if (a.setup != null) await a.setup!(c);
        final s = c.appContext.read<IndexingBloc>().state;
        probeLog('${name ?? a.name}: indexing ${s.runtimeType} ${s.booksProcessed}/${s.totalBooks}');
      },
      act: a.act,
      expect: expect ?? a.expect,
      reset: a.reset,
    );

void main() {
  final submit = ex.actions.firstWhere((a) => a.name == 'search submit');
  runActionProbe([
    ...s3.actions,
    ...ex.actions.where((a) => _wanted.contains(a.name)).map(_logged),
    // The first result card (or the empty-result text): the search itself, not only the view.
    _logged(
      submit,
      name: 'search results',
      expect: (c) => find.byWidgetPredicate(
        (w) => w is EngineResultCard || (w is Text && w.data == 'אין תוצאות'),
      ),
    ),
  ]);
}
