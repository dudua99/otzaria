import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/indexing/bloc/indexing_state.dart';
import 'package:otzaria/indexing/indexing_work_status.dart';
import 'package:otzaria/work_status/work_status_cubit.dart';
import 'package:otzaria/work_status/work_status_item.dart';
import 'package:otzaria/work_status/work_status_overlay.dart';

/// שאר החלון: סופר כמה פעמים הוא מצויר.
class _WindowPainter extends CustomPainter {
  int paints = 0;

  @override
  void paint(Canvas canvas, Size size) => paints++;

  @override
  bool shouldRepaint(_WindowPainter oldDelegate) => false;
}

WorkStatusItem _indexing({required int processed, bool finalizing = false}) =>
    indexingWorkStatusItem(
      IndexingInProgress(
        booksProcessed: processed,
        totalBooks: 8270,
        isFinalizing: finalizing,
      ),
      onTogglePause: () {},
      onToggleEconomy: () {},
    );

const _download = WorkStatusItem(
  id: 'download',
  title: 'הורדה',
  message: 'מוריד',
  progress: 0.3,
);

/// מד ההתקדמות מתעדכן כ-10 פעמים בשנייה באינדוקס ומסתובב כל פריים במיזוג;
/// זה לא אמור לצייר מחדש את שאר החלון (speed95).
void _test(
  String name,
  Future<void> Function(WidgetTester tester, WorkStatusCubit cubit) body, {
  bool showCollapsed = false,
  List<WorkStatusItem> also = const [],
}) {
  testWidgets(name, (tester) async {
    final window = _WindowPainter();
    final cubit = WorkStatusCubit();
    addTearDown(cubit.close);
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider.value(
          value: cubit,
          child: Scaffold(
            body: Stack(
              children: [
                Positioned.fill(child: CustomPaint(painter: window)),
                WorkStatusOverlay(showCollapsed: showCollapsed),
              ],
            ),
          ),
        ),
      ),
    );
    also.forEach(cubit.upsert);
    cubit.upsert(_indexing(processed: 100));
    await tester.pump();
    await tester.pump();
    final before = window.paints;

    await body(tester, cubit);

    expect(window.paints - before, 0);
    // הפריט מוסר כדי שלא יישאר מד מסתובב בסוף הבדיקה.
    cubit.remove(kIndexingWorkStatusId);
    for (final item in also) {
      cubit.remove(item.id);
    }
    await tester.pump();
    await tester.pump();
  });
}

Future<void> _progressTicks(WidgetTester tester, WorkStatusCubit cubit) async {
  for (var i = 1; i <= 10; i++) {
    cubit.upsert(_indexing(processed: 100 + i * 100));
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _finalizing(WidgetTester tester, WorkStatusCubit cubit) async {
  cubit.upsert(_indexing(processed: 8270, finalizing: true));
  await tester.pump();
  // ה-repaint של המעבר עצמו מותר; הספירה היא על הסיבוב שאחריו.
  await tester.pump(const Duration(milliseconds: 16));
}

Future<void> _spin(WidgetTester tester) async {
  for (var i = 0; i < 30; i++) {
    await tester.pump(const Duration(milliseconds: 16));
  }
}

void main() {
  _test('כרטיס יחיד: עדכוני התקדמות לא מציירים את החלון', _progressTicks);

  _test(
    'כרטיס מצומצם (חלון צר): עדכוני התקדמות',
    _progressTicks,
    showCollapsed: true,
  );

  _test(
    'כמה עבודות (שורות עם מד קווי): עדכוני התקדמות',
    _progressTicks,
    also: const [_download],
  );

  testWidgets('שלב המיזוג: המד המסתובב לא מצייר את החלון', (tester) async {
    final window = _WindowPainter();
    final cubit = WorkStatusCubit();
    addTearDown(cubit.close);
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider.value(
          value: cubit,
          child: Scaffold(
            body: Stack(
              children: [
                Positioned.fill(child: CustomPaint(painter: window)),
                const WorkStatusOverlay(),
              ],
            ),
          ),
        ),
      ),
    );
    cubit.upsert(_indexing(processed: 8000));
    await tester.pump();
    await tester.pump();
    await _finalizing(tester, cubit);
    final before = window.paints;

    await _spin(tester);

    expect(window.paints - before, 0);
    cubit.remove(kIndexingWorkStatusId);
    await tester.pump();
    await tester.pump();
  });
}
