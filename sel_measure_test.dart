import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/text_book_screen.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart' show zzSelMs, zzSelCalls, zzSeg, zzPrefetch, zzLens;
import 'package:otzaria/utils/text/text_manipulation.dart' as text_utils;

import '../test_helpers/memory_cache_provider.dart';
import '../test_helpers/reader_screen_rig.dart';
import '../test_helpers/stub_text_book_bloc.dart';

final _content = List<String>.generate(
  2000,
  (i) => '($i) ${List.filled(30, 'מילים בפסקה ארוכה').join(' ')}:',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    DataRepository.instance.library = Future.value(Library(categories: const []));
    await text_utils.splitByEra(const []);
  });

  Future<ReaderRig> pump(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final rig = ReaderRig.create(content: _content);
    addTearDown(rig.dispose);
    await tester.pumpWidget(rig.wrap(MaterialApp(
      home: Builder(
        builder: (context) => TextBookViewerBloc(
          tab: context.read<TabsBloc>().state.tabs.single as TextBookTab,
          isInCombinedView: false,
          openBookCallback: (_) {},
        ),
      ),
    )));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    return rig;
  }

  Map<String, int> hist = {};
  int total = 0;
  void startCount() {
    hist = {};
    total = 0;
    debugOnRebuildDirtyWidget = (e, _) {
      total++;
      final n = e.widget.runtimeType.toString();
      hist[n] = (hist[n] ?? 0) + 1;
    };
  }

  String top() {
    final l = hist.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    return l.take(25).map((e) => '${e.key}=${e.value}').join(', ');
  }

  testWidgets('drag moves', (tester) async {
    await pump(tester);
    final title = 'ספר בדיקה';
    final f1 = find.byKey(ValueKey('html_${title}_1'));
    final f4 = find.byKey(ValueKey('html_${title}_2'));
    // ignore: avoid_print
    print('found lines: ${f1.evaluate().length} ${f4.evaluate().length}');
    final first = tester.getRect(f1);
    // ignore: avoid_print
    print('line1 rect $first');
    final last = tester.getRect(f4);
    final g = await tester.startGesture(Offset(first.center.dx, first.top + 8),
        kind: PointerDeviceKind.mouse);
    await tester.pump();
    startCount();
    zzSelMs = 0; zzSelCalls = 0; zzSeg.clear();
    const moves = 10;
    final step = (last.center - first.topCenter) / moves.toDouble();
    final sw = Stopwatch()..start();
    for (var i = 0; i < moves; i++) {
      await g.moveBy(step);
      await tester.pump();
    }
    sw.stop();
    debugOnRebuildDirtyWidget = null;
    // ignore: avoid_print
    print('SEG $zzSeg prefetch=$zzPrefetch');
    // ignore: avoid_print
    print('SEL us=$zzSelMs calls=$zzSelCalls DRAG rebuilds total=$total per move=${total / moves} ms=${sw.elapsedMilliseconds}\n  ${top()}');
    await g.up();
    await tester.pump(const Duration(milliseconds: 600));
  });

  testWidgets('selectedTextForNote emits', (tester) async {
    final rig = await pump(tester);
    final bloc = rig.bloc as EmittingStubTextBookBloc;
    startCount();
    const n = 10;
    for (var i = 0; i < n; i++) {
      final s = bloc.state as TextBookLoaded;
      bloc.emitState(s.copyWith(
          selectedTextForNote: 'מילים ' * (i + 1),
          selectedTextSectionIndex: 1,
          selectedTextStart: 0,
          selectedTextEnd: 6 * (i + 1)));
      await tester.pump();
    }
    debugOnRebuildDirtyWidget = null;
    // ignore: avoid_print
    print('EMIT rebuilds total=$total per emit=${total / n}\n  ${top()}');
  });

  testWidgets('select all + copy', (tester) async {
    await pump(tester);
    String? clip;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        clip = (call.arguments as Map)['text'] as String?;
      }
      return null;
    });
    final title = 'ספר בדיקה';
    final r = tester.getRect(find.byKey(ValueKey('html_${title}_1')));
    await tester.tapAt(r.center);
    await tester.pump(const Duration(milliseconds: 400));
    for (var round = 0; round < 3; round++) {
      startCount();
      zzSelMs = 0; zzSelCalls = 0; zzSeg.clear(); zzLens.clear();
      final sw = Stopwatch()..start();
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyA);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pump();
      final a = sw.elapsedMilliseconds;
      final ta = total;
      final ha = '${top()} SEL us=$zzSelMs calls=$zzSelCalls SEG $zzSeg\n LENS ${zzLens.join('\n   ')}';
      startCount();
      sw.reset();
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyC);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      final c = sw.elapsedMilliseconds;
      debugOnRebuildDirtyWidget = null;
      // ignore: avoid_print
      print('ROUND $round CTRL+A ms=$a rebuilds=$ta | CTRL+C ms=$c rebuilds=$total clip=${clip?.length}\n  A: $ha\n  C: ${top()}');
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pump(const Duration(milliseconds: 200));
    }
  });
}
