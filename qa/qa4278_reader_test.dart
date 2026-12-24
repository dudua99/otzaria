// QA 4278j item 6 (local, never committed): does the book reader dance too?
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';

void log(String s) {
  // ignore: avoid_print
  print('[qa4278r] $s');
  File('/root/q/reader.tsv').writeAsStringSync('$s\n', mode: FileMode.append);
}

Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('qa4278 reader', (tester) async {
    app.main(const <String>[]);
    for (var i = 0; i < 600; i++) {
      await tester.pump(const Duration(milliseconds: 100));
      if (find.byType(App).evaluate().isNotEmpty && nav('עיון').evaluate().isNotEmpty) break;
    }
    await Future<void>.delayed(const Duration(seconds: 8));
    await tester.pump();
    final library = await DataRepository.instance.library;
    for (final title in (Platform.environment['QA_BOOKS'] ?? 'בראשית').split(',')) {
      final book = library.getAllBooks().whereType<TextBook>().firstWhere((b) => b.title == title);
      final tab = TextBookTab(book: book, index: 0, commentators: const []);
      tester.element(find.byType(NavRailItem).first).read<TabsBloc>().add(AddTab(tab));
      await tester.pump(const Duration(milliseconds: 200));
      if (nav('עיון').evaluate().isNotEmpty) await tester.tap(nav('עיון').first);
      for (var i = 0; i < 300 && tab.bloc.state is! TextBookLoaded; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      for (var i = 0; i < 50; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      const dpr = 1.25;
      tester.view.devicePixelRatio = dpr;
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      // the reader list = the tallest vertical scrollable on screen
      ScrollableState? best;
      double area = 0;
      for (final e in find.byType(Scrollable).evaluate()) {
        final s = (e as StatefulElement).state as ScrollableState;
        if (s.axisDirection != AxisDirection.down) continue;
        final box = e.renderObject as RenderBox?;
        if (box == null || !box.hasSize || !box.attached) continue;
        final a = box.size.width * box.size.height;
        if (a > area && s.position.maxScrollExtent > 50) { area = a; best = s; }
      }
      final position = best!.position;
      final box = best.context.findRenderObject()! as RenderBox;
      final g = box.localToGlobal(Offset.zero) & box.size;
      final phys = Rect.fromLTRB((g.left * dpr).ceilToDouble() + 24, (g.top * dpr).ceilToDouble() + 4,
          (g.right * dpr).floorToDouble() - 24, (g.bottom * dpr).floorToDouble() - 4);
      final base = position.pixels.floorToDouble() + 40;
      for (var i = 0; i < 61; i++) {
        position.jumpTo(base + i * 0.1);
        await tester.pump();
        await tester.pump();
        final layer = binding.renderViews.first.debugLayer! as OffsetLayer;
        final img = await layer.toImage(phys, pixelRatio: 1);
        final bd = await img.toByteData(format: ui.ImageByteFormat.rawRgba);
        File('/root/q/rd-$title-$i.raw').writeAsBytesSync(bd!.buffer.asUint8List());
        if (i == 0) log('$title\t${img.width}\t${img.height}\tbase $base');
        img.dispose();
      }
      tester.view.resetDevicePixelRatio();
      await tester.pump();
    }
    log('done');
  }, timeout: const Timeout(Duration(minutes: 20)));
}
