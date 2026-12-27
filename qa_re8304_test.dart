import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/widgets/feedback/scrollable_positioned_list_scrollbar.dart';
import 'package:otzaria/widgets/layout/adaptive_side_pane.dart';
import 'package:otzaria/widgets/layout/resizable_drag_handle.dart';
import 'package:positioned_sliver_list/positioned_list.dart';

class _ListFixture {
  _ListFixture(this.heights);

  final List<double> heights;
  final item = ItemScrollController();
  final pixels = ScrollController(keepScrollOffset: false);

  Widget app({
    TextDirection direction = TextDirection.ltr,
    bool reverse = false,
    bool accurateEstimates = true,
    EdgeInsets? padding,
    String Function(int)? label,
    VoidCallback? onNavigationStart,
    IndexedWidgetBuilder? itemBuilder,
  }) => MaterialApp(
    home: Directionality(
      textDirection: direction,
      child: Scaffold(
        body: ScrollablePositionedListScrollbar(
          scrollController: item,
          itemCount: heights.length,
          labelForIndex: label,
          onNavigationStart: onNavigationStart,
          child: ScrollablePositionedList.builder(
            key: ValueKey(this),
            itemScrollController: item,
            scrollController: pixels,
            itemCount: heights.length,
            reverse: reverse,
            padding: padding,
            estimateExtent: accurateEstimates
                ? (index, width) => heights[index]
                : null,
            itemBuilder:
                itemBuilder ??
                (_, index) => SizedBox(
                  height: heights[index],
                  child: Text('שורה $index'),
                ),
          ),
        ),
      ),
    ),
  );
}

final _track = find.byKey(ScrollablePositionedListScrollbar.trackKey);
final _thumb = find.byKey(ScrollablePositionedListScrollbar.thumbKey);

Future<_ListFixture> _pumpList(
  WidgetTester tester, {
  List<double>? heights,
  TextDirection direction = TextDirection.ltr,
  bool reverse = false,
  bool accurateEstimates = true,
  EdgeInsets? padding,
  String Function(int)? label,
  VoidCallback? onNavigationStart,
  IndexedWidgetBuilder? itemBuilder,
}) async {
  tester.view.physicalSize = const Size(800, 600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final fixture = _ListFixture(heights ?? List.filled(100, 100));
  addTearDown(fixture.pixels.dispose);
  await tester.pumpWidget(
    fixture.app(
      direction: direction,
      reverse: reverse,
      accurateEstimates: accurateEstimates,
      padding: padding,
      label: label,
      onNavigationStart: onNavigationStart,
      itemBuilder: itemBuilder,
    ),
  );
  await tester.pumpAndSettle();
  return fixture;
}

void _expectPhysicalThumb(WidgetTester tester, _ListFixture fixture) {
  final position = fixture.pixels.position;
  final range = position.maxScrollExtent - position.minScrollExtent;
  if (range <= 0 || fixture.heights.isEmpty) {
    expect(_thumb, findsNothing);
    return;
  }
  _expectPhysicalPosition(tester, position);
}

void _expectPhysicalPosition(WidgetTester tester, ScrollPosition position) {
  final range = position.maxScrollExtent - position.minScrollExtent;
  final track = tester.getRect(_track);
  final thumb = tester.getRect(_thumb);
  final height =
      (position.viewportDimension / (range + position.viewportDimension)).clamp(
        0.05,
        1.0,
      );
  var fraction = ((position.pixels - position.minScrollExtent) / range).clamp(
    0.0,
    1.0,
  );
  if (position.axisDirection == AxisDirection.up) fraction = 1 - fraction;
  expect(thumb.height, closeTo(track.height * height, 0.01));
  expect(
    thumb.top - track.top,
    closeTo(track.height * (1 - height) * fraction, 0.01),
  );
}

double _targetAtTrack(
  WidgetTester tester,
  ScrollPosition position,
  double trackFraction,
) {
  final track = tester.getRect(_track);
  final height = tester.getRect(_thumb).height / track.height;
  final fraction = ((trackFraction - height / 2) / (1 - height)).clamp(
    0.0,
    1.0,
  );
  return position.minScrollExtent +
      fraction * (position.maxScrollExtent - position.minScrollExtent);
}

double _targetAt(WidgetTester tester, _ListFixture fixture, double dy) {
  final track = tester.getRect(_track);
  final height = tester.getRect(_thumb).height / track.height;
  var fraction = ((dy / track.height - height / 2) / (1 - height)).clamp(
    0.0,
    1.0,
  );
  final position = fixture.pixels.position;
  if (position.axisDirection == AxisDirection.up) fraction = 1 - fraction;
  return position.minScrollExtent +
      fraction * (position.maxScrollExtent - position.minScrollExtent);
}

Future<TestGesture> _hover(WidgetTester tester, Offset position) async {
  final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
  await gesture.addPointer(location: const Offset(400, 300));
  await gesture.moveTo(position);
  await tester.pump();
  addTearDown(gesture.removePointer);
  return gesture;
}

class _SettlingBook {
  final item = ItemScrollController();
  final pixels = ScrollController(keepScrollOffset: false);
  final stage = ValueNotifier(0);
  static const int length = 4112;
  static const int start = 2000;

  double heightOf(int index) =>
      stage.value > 0 && (index - start).abs() < 30 * stage.value
      ? 20.0 + ((index * 7919) % 23) * 17.0
      : 24;
}

Future<_SettlingBook> _pumpSettlingBook(
  WidgetTester tester, {
  double? estimate,
}) async {
  tester.view.physicalSize = const Size(800, 600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final book = _SettlingBook();
  addTearDown(book.pixels.dispose);
  addTearDown(book.stage.dispose);
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: ScrollablePositionedListScrollbar(
          scrollController: book.item,
          itemCount: _SettlingBook.length,
          child: ScrollablePositionedList.builder(
            itemScrollController: book.item,
            scrollController: book.pixels,
            itemCount: _SettlingBook.length,
            initialScrollIndex: _SettlingBook.start,
            estimateExtent: estimate == null ? null : (_, _) => estimate,
            itemBuilder: (_, index) => ValueListenableBuilder<int>(
              valueListenable: book.stage,
              builder: (_, _, _) =>
                  SizedBox(height: book.heightOf(index), child: Text('$index')),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  return book;
}

/// שורה בגובה 100 שסופרת קריאות של מידותיה מחוץ לבנייה, לפריסה ולציור.
class _CountingRow extends LeafRenderObjectWidget {
  const _CountingRow();

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderCountingRow();
}

class _RenderCountingRow extends RenderBox {
  static int reads = 0;

  @override
  Size get size {
    if (SchedulerBinding.instance.schedulerPhase !=
        SchedulerPhase.persistentCallbacks) {
      reads++;
    }
    return super.size;
  }

  @override
  void performLayout() {
    size = constraints.constrain(Size(constraints.maxWidth, 100));
  }
}

double _top(WidgetTester tester) =>
    tester.getRect(_thumb).top - tester.getRect(_track).top;

Future<_ListFixture> _drifted(WidgetTester tester, {bool reverse = false}) async {
  final fixture = await _pumpList(tester, reverse: reverse);
  fixture.pixels.jumpTo(5000);
  await tester.pumpAndSettle();
  final top = _top(tester);
  final update = fixture.item.updateEstimatedExtents({90: 2000});
  await tester.pumpAndSettle();
  await update;
  debugPrint('QA drift: top $top -> ${_top(tester)}');
  return fixture;
}

void main() {
  for (final up in [false, true]) {
    testWidgets('QA1 scrollTo מונפש עם אגודל לא פיזי: מונוטוני, up=$up', (
      tester,
    ) async {
      final fixture = await _drifted(tester);
      final tops = <double>[_top(tester)];
      final done = fixture.item.scrollTo(
        index: up ? 10 : 80,
        duration: const Duration(milliseconds: 300),
      );
      for (var i = 0; i < 40; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        tops.add(_top(tester));
      }
      await tester.pumpAndSettle();
      await done;
      tops.add(_top(tester));
      debugPrint('QA1 up=$up tops ${tops.map((t) => t.toStringAsFixed(1)).toSet().join(' ')}');
      var back = 0.0;
      for (var i = 1; i < tops.length; i++) {
        final d = tops[i] - tops[i - 1];
        back = math.max(back, up ? d : -d);
      }
      debugPrint('QA1 up=$up max backward step $back');
      expect(back, lessThanOrEqualTo(0.5));
    });
  }

  testWidgets('QA2 restoreAnchor במקום (settle) עם אגודל לא פיזי', (tester) async {
    final fixture = await _drifted(tester);
    final top = _top(tester);
    final pixels = fixture.pixels.offset;
    fixture.item.restoreAnchor(fixture.item.anchor!);
    await tester.pumpAndSettle();
    debugPrint('QA2 content moved ${fixture.pixels.offset - pixels}, thumb moved ${_top(tester) - top}');
  });

  testWidgets('QA3 עיגון כותרת ושינוי אומדן מעליה: האגודל במקום', (tester) async {
    final fixture = await _pumpList(tester);
    fixture.pixels.jumpTo(5000);
    await tester.pumpAndSettle();
    final top = _top(tester);
    final header = tester.renderObject<RenderBox>(find.text('שורה 51'));
    final handle = fixture.item.listController!.preserveHeader(header);
    final update = fixture.item.updateEstimatedExtents({10: 2000});
    await tester.pumpAndSettle();
    await update;
    debugPrint('QA3 pixels ${fixture.pixels.offset} top $top -> ${_top(tester)}');
    handle?.cancel();
    expect(_top(tester), closeTo(top, 0.5));
  });

  testWidgets('QA4 reverse: גלילה ועדכון אומדן באותה פריסה', (tester) async {
    final fixture = await _pumpList(tester, reverse: true);
    fixture.pixels.jumpTo(5000);
    await tester.pumpAndSettle();
    final top = _top(tester);
    fixture.pixels.jumpTo(5010);
    final update = fixture.item.updateEstimatedExtents({90: 1100});
    await tester.pump();
    await update;
    await tester.pump();
    debugPrint('QA4 reverse top $top -> ${_top(tester)}');
    // בהפוך גלילה קדימה מעלה את האגודל.
    expect(_top(tester), lessThanOrEqualTo(top + 0.01));
  });

  testWidgets('QA5 גלגלת ועדכון אומדן באותו פריים', (tester) async {
    final fixture = await _pumpList(tester);
    fixture.pixels.jumpTo(5000);
    await tester.pumpAndSettle();
    final top = _top(tester);
    final pointer = TestPointer(1, PointerDeviceKind.mouse);
    await tester.sendEventToBinding(pointer.hover(const Offset(300, 300)));
    await tester.sendEventToBinding(pointer.scroll(const Offset(0, 20)));
    final update = fixture.item.updateEstimatedExtents({90: 1100});
    await tester.pump();
    await update;
    await tester.pumpAndSettle();
    debugPrint('QA5 pixels ${fixture.pixels.offset} top $top -> ${_top(tester)}');
    expect(_top(tester), greaterThanOrEqualTo(top - 0.01));
  });

  testWidgets('QA6 גרירת תוכן ועדכון אומדן באותו פריים', (tester) async {
    final fixture = await _pumpList(tester);
    fixture.pixels.jumpTo(5000);
    await tester.pumpAndSettle();
    final top = _top(tester);
    final g = await tester.startGesture(const Offset(300, 300));
    await g.moveBy(const Offset(0, -30));
    await g.moveBy(const Offset(0, -30));
    final update = fixture.item.updateEstimatedExtents({90: 1100});
    await tester.pump();
    await update;
    await g.up();
    await tester.pumpAndSettle();
    debugPrint('QA6 pixels ${fixture.pixels.offset} top $top -> ${_top(tester)}');
    expect(_top(tester), greaterThanOrEqualTo(top - 0.01));
  });

  testWidgets('QA7 קפיצה ואז גלגלת לפני הפריים: אגודל פיזי', (tester) async {
    final fixture = await _drifted(tester);
    fixture.item.jumpTo(index: 30);
    final pointer = TestPointer(1, PointerDeviceKind.mouse);
    await tester.sendEventToBinding(pointer.hover(const Offset(300, 300)));
    await tester.sendEventToBinding(pointer.scroll(const Offset(0, 20)));
    await tester.pumpAndSettle();
    // הגלגלת מבטלת את הקפיצה שעוד לא נפרסה: התוכן זז 20 והאגודל איתו.
    debugPrint('QA7 pixels ${fixture.pixels.offset}');
    expect(fixture.pixels.offset, closeTo(5020, 0.01));
  });

  testWidgets('QA8 PageDown/End במקלדת אחרי סחיפה', (tester) async {
    final fixture = await _drifted(tester);
    final top = _top(tester);
    fixture.pixels.animateTo(fixture.pixels.offset + 600,
        duration: const Duration(milliseconds: 200), curve: Curves.linear);
    final tops = <double>[top];
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 16));
      tops.add(_top(tester));
    }
    var back = 0.0;
    for (var i = 1; i < tops.length; i++) {
      back = math.max(back, tops[i - 1] - tops[i]);
    }
    debugPrint('QA8 top $top -> ${_top(tester)} back $back');
    expect(back, lessThanOrEqualTo(0.01));
  });

  testWidgets('QA9 פתיחה מתייצבת + settle: מסלול האגודל', (tester) async {
    final book = await _pumpSettlingBook(tester);
    final tops = <double>[];
    final pix = <double>[];
    void rec() {
      tops.add(_top(tester));
      pix.add(book.pixels.offset);
    }
    rec();
    for (var stage = 1; stage <= 5; stage++) {
      book.stage.value = stage;
      await tester.pump();
      await tester.pump();
      rec();
    }
    // settle: הקפיצה החוזרת לאותה שורה אחרי שהשורות הארוכות נבנו.
    book.item.jumpTo(index: _SettlingBook.start);
    await tester.pumpAndSettle();
    rec();
    var travel = 0.0;
    for (var i = 1; i < tops.length; i++) {
      travel += (tops[i] - tops[i - 1]).abs();
    }
    debugPrint('QA9 tops ${tops.map((t) => t.toStringAsFixed(2)).join(' ')}');
    debugPrint('QA9 pixels ${pix.map((t) => t.toStringAsFixed(0)).join(' ')}');
    debugPrint('QA9 total thumb travel ${travel.toStringAsFixed(2)}');
  });

  testWidgets('QA10 קפיצה במקום ואחריה שינוי אומדן בלי תנועה: האגודל במקום', (
    tester,
  ) async {
    final fixture = await _drifted(tester);
    final top = _top(tester);
    final pixels = fixture.pixels.offset;
    fixture.item.restoreAnchor(fixture.item.anchor!);
    await tester.pumpAndSettle();
    debugPrint('QA10 after in-place jump: content ${fixture.pixels.offset - pixels} thumb ${_top(tester) - top}');
    final update = fixture.item.updateEstimatedExtents({95: 3000});
    await tester.pumpAndSettle();
    await update;
    debugPrint('QA10 after estimate change: content ${fixture.pixels.offset - pixels} thumb ${_top(tester) - top}');
    expect(_top(tester), closeTo(top, 0.01));
  });

  testWidgets('QA11 settle בפתיחה ואחריו עוד שורות נמדדות', (tester) async {
    final book = await _pumpSettlingBook(tester);
    for (var stage = 1; stage <= 3; stage++) {
      book.stage.value = stage;
      await tester.pump();
      await tester.pump();
    }
    final top = _top(tester);
    book.item.jumpTo(index: _SettlingBook.start);
    await tester.pumpAndSettle();
    final afterSettle = _top(tester);
    book.stage.value = 5;
    await tester.pumpAndSettle();
    debugPrint('QA11 top $top settle $afterSettle after-more ${_top(tester)}');
    expect(_top(tester), closeTo(top, 0.01));
  });
}
