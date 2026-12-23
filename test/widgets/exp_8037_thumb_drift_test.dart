import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/widgets/feedback/scrollable_positioned_list_scrollbar.dart';
import 'package:positioned_sliver_list/positioned_list.dart';

final _track = find.byKey(ScrollablePositionedListScrollbar.trackKey);
final _thumb = find.byKey(ScrollablePositionedListScrollbar.thumbKey);

void main() {
  for (final estimate in ['none', 'flat40']) {
    testWidgets('EXP drift estimate=$estimate', (tester) async {
      tester.view.physicalSize = const Size(800, 600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      // 4112 lines like יבמות; real heights vary 20..400.
      final heights = [
        for (var i = 0; i < 4112; i++) 20.0 + ((i * 7919) % 23) * 17.0,
      ];
      final loaded = ValueNotifier(0);
      addTearDown(loaded.dispose);
      final item = ItemScrollController();
      final pixels = ScrollController(keepScrollOffset: false);
      addTearDown(pixels.dispose);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ScrollablePositionedListScrollbar(
              scrollController: item,
              itemCount: heights.length,
              child: ScrollablePositionedList.builder(
                itemScrollController: item,
                scrollController: pixels,
                itemCount: heights.length,
                initialScrollIndex: 2000,
                estimateExtent: estimate == 'none'
                    ? null
                    : (index, width) => 40,
                itemBuilder: (_, index) => ValueListenableBuilder<int>(
                  valueListenable: loaded,
                  builder: (_, stage, _) => SizedBox(
                    height: stage > 0 && (index - 2000).abs() < 30 * stage
                        ? heights[index]
                        : 24,
                    child: Text('$index'),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      final tops = <String>[];
      for (var frame = 0; frame < 120; frame++) {
        if (frame % 20 == 10) loaded.value++;
        await tester.pump(const Duration(milliseconds: 16));
        if (_thumb.evaluate().isEmpty) {
          tops.add('-');
          continue;
        }
        final t = tester.getRect(_track);
        final th = tester.getRect(_thumb);
        final a = item.listController?.anchor;
        final idx = a == null
            ? '-'
            : ((a.index + a.offsetInItem / a.itemExtent) / heights.length)
                  .toStringAsFixed(4);
        tops.add(
          'f$frame:px=${((th.top - t.top) / t.height).toStringAsFixed(4)}/idx=$idx',
        );
      }
      final distinct = <String>[];
      for (final v in tops) {
        if (distinct.isEmpty ||
            distinct.last.split(':')[1] != v.split(':')[1]) {
          distinct.add(v);
        }
      }
      // ignore: avoid_print
      print(
        'EXP estimate=$estimate thumb changes=${distinct.length - 1}: '
        '${distinct.take(30).join(' ')}',
      );
      final anchor = item.listController?.anchor;
      // ignore: avoid_print
      print('EXP anchor=${anchor?.index} ideal=${2000 / 4112}');
    });
  }
}
