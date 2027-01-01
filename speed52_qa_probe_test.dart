import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tabs/tabs_repository.dart';

import '../../helpers/memory_settings_cache.dart';

// QA probe speed52: decisions (focus vs new tab) and final titles must be the
// same on dev and on the branch; prints the number of reads.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() async => Settings.init(cacheProvider: MemorySettingsCache()));

  Future<(TabsBloc, TextBookTab)> start(String? Function(int) db,
      {required List<int> reads, String existingTitle = ''}) async {
    final prev = TextBookTab.locationTitleResolver;
    TextBookTab.locationTitleResolver = (_, i) async {
      reads.add(i);
      await Future<void>.delayed(const Duration(milliseconds: 5));
      return db(i);
    };
    addTearDown(() => TextBookTab.locationTitleResolver = prev);
    final bloc = TabsBloc(repository: _Repo(), disposeDelay: Duration.zero);
    addTearDown(bloc.close);
    // restored tab that was never built: empty title
    final existing =
        TextBookTab(book: TextBook(title: 'ספר א', categoryId: 1), index: 10)
          ..currentTitle.value = existingTitle;
    bloc.add(AddTab(existing));
    await bloc.stream.firstWhere((s) => s.tabs.length == 1);
    return (bloc, existing);
  }

  Future<TabsState> open(TabsBloc bloc, TextBookTab t) async {
    final before = bloc.state;
    bloc.add(OpenOrFocusTab(t));
    return bloc.stream
        .firstWhere((s) => !identical(s, before))
        .timeout(const Duration(seconds: 3), onTimeout: () => bloc.state);
  }

  for (final same in [true, false]) {
    test('restored tab empty title, target same=$same', () async {
      final reads = <int>[];
      final (bloc, existing) =
          await start((i) => i < 20 ? 'פרק א' : 'פרק ב', reads: reads);
      // the tab bar starts its read of the restored tab first
      existing.ensureLocationTitle();
      final target = TextBookTab(
          book: TextBook(title: 'ספר א', categoryId: 1),
          index: same ? 12 : 25);
      final s = await open(bloc, target);
      if (s.tabs.length == 2) await target.ensureLocationTitle();
      await existing.ensureLocationTitle();
      // ignore: avoid_print
      print('PROBE same=$same tabs=${s.tabs.length} cur=${s.currentTabIndex} '
          'reads=$reads existing="${existing.currentTitle.value}" '
          'target="${target.currentTitle.value}"');
      expect(s.tabs.length, same ? 1 : 2);
      expect(existing.currentTitle.value, 'פרק א');
    });
  }

  test('book not in DB: TOC fallback still decides', () async {
    final reads = <int>[];
    final (bloc, existing) =
        await start((_) => null, reads: reads, existingTitle: 'פרק א');
    final target = _TocBook();
    final t = TextBookTab(book: target, index: 3);
    final s = await open(bloc, t);
    // ignore: avoid_print
    print('PROBE nodb tabs=${s.tabs.length} reads=$reads toc=${target.loads} '
        'title="${t.currentTitle.value}"');
    expect(s.tabs.length, 1);
  });

  test('slow DB over the timeout: new tab, title arrives later', () async {
    final old = TabsBloc.locationTitleResolveTimeout;
    TabsBloc.locationTitleResolveTimeout = const Duration(milliseconds: 50);
    addTearDown(() => TabsBloc.locationTitleResolveTimeout = old);
    final reads = <int>[];
    final (bloc, _) = await start((i) => 'פרק א', reads: reads,
        existingTitle: 'פרק א');
    final prev = TextBookTab.locationTitleResolver;
    TextBookTab.locationTitleResolver = (b, i) async {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      return prev(b, i);
    };
    final t = TextBookTab(book: TextBook(title: 'ספר א', categoryId: 1), index: 11);
    final s = await open(bloc, t);
    await t.ensureLocationTitle();
    // ignore: avoid_print
    print('PROBE slow tabs=${s.tabs.length} reads=$reads title="${t.currentTitle.value}"');
    expect(t.currentTitle.value, 'פרק א');
  });
}

class _TocBook extends TextBook {
  _TocBook() : super(title: 'ספר א', categoryId: 1);
  int loads = 0;
  @override
  Future<List<TocEntry>> get tableOfContents async {
    loads++;
    return [TocEntry(text: 'פרק א', index: 0, level: 1)];
  }
}

class _Repo extends TabsRepository {
  @override
  List<OpenedTab> loadTabs({bool newRuntime = false}) => const [];
  @override
  int loadCurrentTabIndex() => 0;
  @override
  Future<void> saveTabs(List<OpenedTab> tabs, int currentTabIndex) async {}
  @override
  Future<void> saveCurrentTabIndex(List<OpenedTab> t, int i) async {}
}
