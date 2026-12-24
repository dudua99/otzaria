import 'dart:collection';
import 'package:bloc_test/bloc_test.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/messages/library_messages.dart';
import 'package:otzaria/data/data_providers/tantivy_data_provider.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/search/bloc/search_bloc.dart';
import 'package:otzaria/search/bloc/search_event.dart';
import 'package:otzaria/search/bloc/search_state.dart';
import 'package:otzaria/search/models/external_search_status.dart';
import 'package:otzaria/search/utils/index_freshness_warner.dart';
import 'package:otzaria/search/utils/result_text_status.dart';
import 'package:otzaria/search/view/search_result_source_tag.dart';
import 'package:otzaria/search/view/external_search_results_section.dart';
import 'package:otzaria/search/view/tantivy_search_results.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria_search_engine/otzaria_search_engine.dart';

import '../test_helpers/memory_cache_provider.dart';

class MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc {}

class RecordingSearchBloc extends SearchBloc {
  RecordingSearchBloc(this.initialSearchState) {
    emit(initialSearchState);
  }

  final SearchState initialSearchState;
  final List<SearchEvent> recordedEvents = [];

  /// פליטת state ישירות מהטסט (emit מוגן ולכן נחשף דרך מתודה ציבורית).
  void emitState(SearchState state) => emit(state);

  @override
  void add(SearchEvent event) {
    recordedEvents.add(event);
    if (event is! LoadMoreResults) {
      super.add(event);
    }
  }
}

// אינדקסים קבועים לתוצאות הטסט
const _kPlainTextIndex = 0;
const _kHtmlTextIndex = 1;
const _kHolyNamesIndex = 2;

String _allTextFromInlineSpan(InlineSpan span) {
  if (span is TextSpan) {
    return [
      span.text ?? '',
      for (final child in span.children ?? const <InlineSpan>[])
        _allTextFromInlineSpan(child),
    ].join();
  }
  return '';
}

String _highlightedTextFromInlineSpan(InlineSpan span) {
  if (span is TextSpan) {
    return [
      if (span.style?.fontWeight == FontWeight.bold) span.text ?? '',
      for (final child in span.children ?? const <InlineSpan>[])
        _highlightedTextFromInlineSpan(child),
    ].join();
  }
  return '';
}


SearchResult _r(int i) => SearchResult(
  id: BigInt.from(i + 1),
  title: 'ספר ${i ~/ 7}',
  reference: 'סימן $i',
  text: 'טקסט <b>בדיקה</b> ${'ארוך ' * (i % 9)}$i',
  segment: BigInt.from(i),
  isPdf: false,
  filePath: 'book_${i ~/ 7}.txt',
  mergedCount: 1,
  merged: const [],
  textStatus: TextStatus.ok,
  continuesToNextLine: false,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('probe stream 1000', (tester) async {
    final settingsBloc = MockSettingsBloc();
    whenListen(settingsBloc, const Stream<SettingsState>.empty(),
        initialState: SettingsState.initial());
    final tab = SearchingTab('חיפוש', 'בדיקה');
    final searchBloc = RecordingSearchBloc(const SearchState(searchQuery: 'ישן'));
    await tester.pumpWidget(MaterialApp(
      home: MultiBlocProvider(
        providers: [
          BlocProvider<SearchBloc>.value(value: searchBloc),
          BlocProvider<SettingsBloc>.value(value: settingsBloc),
        ],
        child: Scaffold(body: SizedBox(height: 900, child: TantivySearchResults(tab: tab))),
      ),
    ));
    await tester.pump();
    final counts = <String, int>{};
    debugOnRebuildDirtyWidget = (element, _) {
      final n = element.widget.runtimeType.toString();
      counts[n] = (counts[n] ?? 0) + 1;
    };
    final sw = Stopwatch()..start();
    searchBloc.emitState(searchBloc.state.copyWith(searchQuery: 'בדיקה', results: [], isLoading: true));
    await tester.pump();
    searchBloc.emitState(searchBloc.state.copyWith(totalResults: 1000, isCounting: false));
    await tester.pump();
    final all = <SearchResult>[];
    for (var b = 0; b < 20; b++) {
      all.addAll([for (var i = 0; i < 50; i++) _r(b * 50 + i)]);
      searchBloc.emitState(searchBloc.state.copyWith(results: UnmodifiableListView(all.take(all.length))));
      await tester.pump();
    }
    searchBloc.emitState(searchBloc.state.copyWith(results: List.of(all), isLoading: false));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    sw.stop();
    debugOnRebuildDirtyWidget = null;
    final total = counts.values.fold<int>(0, (a, b) => a + b);
    final top = counts.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    // ignore: avoid_print
    print('PROBE total=$total ms=${sw.elapsedMilliseconds} top=${top.take(25).map((e) => '${e.key}:${e.value}').join(', ')}');
    await tester.pumpWidget(const SizedBox.shrink());
    tab.dispose();
    await searchBloc.close();
  });
}
