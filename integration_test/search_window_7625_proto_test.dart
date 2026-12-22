// אב-טיפוס ל-#7625 (ענף בלבד, לא ל-PR): עמוד בהיסט מוצג בלי לטעון את
// העמודים שלפניו, עם locate_facet_exact מהמנוע המתוקן (pin מקומי בלבד).
// flutter test integration_test/search_window_7625_proto_test.dart -d linux --dart-define=SHOTS_DIR=...
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/data/data_providers/tantivy_data_provider.dart';
import 'package:otzaria_search_engine/otzaria_search_engine.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 200));
  }
}

List<String> _texts() => <String>[
  for (final e in find.byType(Text).evaluate())
    if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
];

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  final texts = _texts();
  _note('$name: indexing=${texts.where((t) => t.contains('אינדוקס')).toList()} '
      'nav labels ${['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'].where(texts.contains).toList()}');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}


const _pageSize = 50;

/// חלון תוצאות דליל: itemCount = כל התוצאות, ורק העמודים שב-[pages] טעונים.
/// שורה בלי עמוד טעון היא מציין מקום — אין טעינה של מה שלפני היעד.
class _SparseWindow extends StatefulWidget {
  const _SparseWindow({
    required this.total,
    required this.pages,
    required this.jumpTo,
  });
  final int total;
  final Map<int, List<SearchResult>> pages;
  final int jumpTo;
  @override
  State<_SparseWindow> createState() => _SparseWindowState();
}

const double _extent = 56;

class _SparseWindowState extends State<_SparseWindow> {
  late final ScrollController controller = ScrollController(
    initialScrollOffset: widget.jumpTo * _extent,
  );

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('אב-טיפוס #7625: תוצאה ${widget.jumpTo + 1} מתוך ${widget.total}'),
      ),
      body: ListView.builder(
        controller: controller,
        itemExtent: _extent,
        itemCount: widget.total,
        itemBuilder: (context, index) {
          final page = widget.pages[index ~/ _pageSize];
          final result = page == null || index % _pageSize >= page.length
              ? null
              : page[index % _pageSize];
          return ListTile(
            key: ValueKey('row-$index'),
            dense: true,
            selected: index == widget.jumpTo,
            leading: Text('${index + 1}'),
            title: Text(
              result == null ? '…' : '${result.title} · ${result.reference}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          );
        },
      ),
    );
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('page at an offset without the pages before it (#7625)', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    _note('phase=$_phase lib=${await AppPaths.getLibraryPath()}');
    await windowManager.setSize(const Size(1536, 864));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 10));
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    tester.element(find.byType(App)).read<TabsBloc>().add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));

    final engine = await TantivyDataProvider.instance.engine;
    const query = 'אמר';
    const target = '/ספרות עזר';
    var pagesLoaded = 0;
    final pages = <int, List<SearchResult>>{};
    final sw = Stopwatch()..start();
    final first = await engine.searchAndCountExact(
      query: query,
      facets: const [],
      limit: _pageSize,
      offset: 0,
      order: ResultsOrder.catalogue,
      matchNikud: false,
      matchTaamim: false,
    );
    pagesLoaded++;
    pages[0] = first.results;
    final firstMs = sw.elapsedMilliseconds;
    sw.reset();
    final at = await engine.locateFacetExact(
      query: query,
      facets: const [],
      targetFacets: const [target],
      order: ResultsOrder.catalogue,
      matchNikud: false,
      matchTaamim: false,
    );
    final locateMs = sw.elapsedMilliseconds;
    _note('total=${first.totalCount} firstPage=${firstMs}ms locate($target)=$at in ${locateMs}ms');
    if (at == null) {
      _note('ABORT: no location');
      File('$_dir/finished.txt').writeAsStringSync('fail');
      return;
    }
    sw.reset();
    final page = at ~/ _pageSize;
    pages[page] = await engine.searchExact(
      query: query,
      facets: const [],
      limit: _pageSize,
      offset: page * _pageSize,
      order: ResultsOrder.catalogue,
      matchNikud: false,
      matchTaamim: false,
    );
    pagesLoaded++;
    _note('page $page (offset ${page * _pageSize}) in ${sw.elapsedMilliseconds}ms; pages loaded=$pagesLoaded of ${(first.totalCount / _pageSize).ceil()}');
    final filtered = await engine.searchExact(
      query: query,
      facets: const [target],
      limit: 1,
      offset: 0,
      order: ResultsOrder.catalogue,
      matchNikud: false,
      matchTaamim: false,
    );
    final hit = pages[page]![at % _pageSize];
    _note('row ${at + 1}: "${hit.title} · ${hit.reference}" id=${hit.id}; first of $target filter: id=${filtered.first.id} same=${hit.id == filtered.first.id}');

    final ctx = tester.element(find.byType(Scaffold).first);
    Navigator.of(ctx, rootNavigator: true).push(
      MaterialPageRoute<void>(
        builder: (_) => _SparseWindow(
          total: first.totalCount,
          pages: pages,
          jumpTo: at,
        ),
      ),
    );
    await _pumpFor(tester, const Duration(seconds: 3));
    final rows = find.byType(ListTile).evaluate().length;
    final visible = <String>[];
    for (final e in find.byType(ListTile).evaluate()) {
      final key = e.widget.key;
      if (key is ValueKey<String>) visible.add(key.value);
    }
    _note('visible rows=$rows first=${visible.isEmpty ? null : visible.first} last=${visible.isEmpty ? null : visible.last} '
        'target-row-present=${visible.contains('row-$at')} placeholders=${find.text('…').evaluate().length}');
    await _shot(tester, 'window_at_offset');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
