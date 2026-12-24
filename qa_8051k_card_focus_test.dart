import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/library/view/grid_items.dart';
import 'package:otzaria/models/book_source.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/widgets/layout/app_card.dart';

import '../../test_helpers/memory_cache_provider.dart';

class _FakeFs extends FileSystemData {
  @override
  Future<bool> canDeleteUserBookFromLibrary({
    required String title,
    int? categoryId,
    String fileType = 'txt',
    required BookSource source,
  }) async => false;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FileSystemData orig;
  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    orig = FileSystemData.instance;
  });
  setUp(() => FileSystemData.instance = _FakeFs());
  tearDown(() => FileSystemData.instance = orig);

  Widget card(FocusNode node, {bool doubleTap = true, String title = 'ברכות'}) =>
      SizedBox(
        width: 260,
        height: 90,
        child: BookGridItem(
          book: TextBook(title: title),
          focusNode: node,
          onBookClickCallback: () {},
          onBookDoubleTap: doubleTap ? () {} : null,
        ),
      );

  for (final kind in [PointerDeviceKind.mouse, PointerDeviceKind.touch]) {
    for (final dbl in [true, false]) {
      testWidgets('no dialog: tap focuses the book card ($kind, doubleTap=$dbl)', (
        tester,
      ) async {
        final node = FocusNode();
        addTearDown(node.dispose);
        await tester.pumpWidget(
          MaterialApp(home: Material(child: Center(child: card(node, doubleTap: dbl)))),
        );
        await tester.tap(find.text('ברכות'), kind: kind);
        await tester.pumpAndSettle(kDoubleTapTimeout);
        expect(node.hasFocus, isTrue);
      });
    }
  }

  testWidgets('BookGridItem with double tap: dialog opened while waiting keeps focus', (
    tester,
  ) async {
    final node = FocusNode();
    final field = FocusNode();
    addTearDown(node.dispose);
    addTearDown(field.dispose);
    await tester.pumpWidget(
      MaterialApp(home: Material(child: Center(child: card(node)))),
    );
    await tester.tap(find.text('ברכות'));
    await tester.pump(const Duration(milliseconds: 120));
    showDialog<void>(
      context: tester.element(find.text('ברכות')),
      builder: (_) => Dialog(child: TextField(focusNode: field, autofocus: true)),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 20));
    expect(field.hasFocus, isTrue);
    await tester.pumpAndSettle(kDoubleTapTimeout);
    expect(field.hasFocus, isTrue, reason: 'dialog field lost the keyboard');
    expect(node.hasFocus, isFalse);
  });

  testWidgets('a book card inside a dialog still takes focus', (tester) async {
    final node = FocusNode();
    addTearDown(node.dispose);
    await tester.pumpWidget(
      MaterialApp(home: Builder(builder: (c) => const Material())),
    );
    final ctx = tester.element(find.byType(Material).first);
    showDialog<void>(
      context: ctx,
      builder: (_) => Dialog(child: card(node)),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('ברכות'));
    await tester.pumpAndSettle(kDoubleTapTimeout);
    expect(node.hasFocus, isTrue);
  });

  testWidgets('a book card inside a bottom sheet still takes focus', (tester) async {
    final node = FocusNode();
    addTearDown(node.dispose);
    await tester.pumpWidget(
      MaterialApp(home: Builder(builder: (c) => const Material())),
    );
    final ctx = tester.element(find.byType(Material).first);
    showModalBottomSheet<void>(context: ctx, builder: (_) => card(node));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ברכות'));
    await tester.pumpAndSettle(kDoubleTapTimeout);
    expect(node.hasFocus, isTrue);
  });

  testWidgets('build count: 300 cards, one tapped, dialog open+close', (tester) async {
    final nodes = List.generate(300, (_) => FocusNode());
    addTearDown(() {
      for (final n in nodes) {
        n.dispose();
      }
    });
    tester.view.physicalSize = const Size(4000, 12000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: Material(
          child: Wrap(
            children: [
              for (var i = 0; i < 300; i++)
                SizedBox(
                  width: 260,
                  height: 90,
                  child: AppCard(
                    focusNode: nodes[i],
                    requestFocusOnTap: true,
                    onTap: () {},
                    child: Text('c$i'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
    var builds = 0;
    debugOnRebuildDirtyWidget = (e, _) {
      if (e.widget is AppCard) builds++;
    };
    addTearDown(() => debugOnRebuildDirtyWidget = null);
    await tester.tap(find.text('c5'));
    await tester.pumpAndSettle();
    expect(nodes[5].hasFocus, isTrue);
    final afterTap = builds;
    showDialog<void>(
      context: tester.element(find.text('c5')),
      builder: (_) => const Dialog(child: Text('d')),
    );
    await tester.pumpAndSettle();
    final afterOpen = builds;
    Navigator.of(tester.element(find.text('d'))).pop();
    await tester.pumpAndSettle();
    // ignore: avoid_print
    print('QA8051K builds tap=$afterTap open=${afterOpen - afterTap} close=${builds - afterOpen}');
  });
}
