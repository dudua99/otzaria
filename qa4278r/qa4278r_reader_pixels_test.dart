// QA/fix 4278r (local, never committed): the real app, the real engine raster, the READER.
// For each dpr: 61 scroll offsets in steps of 0.1 logical px; each frame of the reader's
// text area is compared with the previous one shifted by k = 0, 1, 2 physical rows.
// "together" = one k gives an exact match (all lines moved by the same whole rows).
import 'dart:io';
import 'dart:typed_data';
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
import 'package:positioned_sliver_list/positioned_list.dart';

final out = File(Platform.environment['QA_OUT'] ?? '/tmp/qa4278r.tsv');

void log(String s) {
  // ignore: avoid_print
  print('[qa4278r] $s');
  out.writeAsStringSync('$s\n', mode: FileMode.append);
}

Finder nav(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(NavRailItem)),
  matching: find.byType(IconButton),
);

int fnv(Uint8List b) {
  var h = 0x811c9dc5;
  for (final x in b) {
    h ^= x;
    h = (h * 0x01000193) & 0xffffffff;
  }
  return h;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  Future<(Uint8List, int, int)> grab(Rect phys) async {
    final layer = binding.renderViews.first.debugLayer! as OffsetLayer;
    final img = await layer.toImage(phys, pixelRatio: 1);
    final bd = await img.toByteData(format: ui.ImageByteFormat.rawRgba);
    final r = (bd!.buffer.asUint8List(), img.width, img.height);
    img.dispose();
    return r;
  }

  int diff(Uint8List cur, Uint8List prev, int w, int h, int k) {
    var n = 0;
    final rowBytes = w * 4;
    for (var y = 0; y < h - k; y++) {
      final a = y * rowBytes, b = (y + k) * rowBytes;
      for (var i = 0; i < rowBytes; i++) {
        if (cur[a + i] != prev[b + i]) n++;
      }
    }
    return n;
  }

  testWidgets('qa4278r reader pixels', (tester) async {
    app.main(const <String>[]);
    for (var i = 0; i < 600; i++) {
      await tester.pump(const Duration(milliseconds: 100));
      if (find.byType(App).evaluate().isNotEmpty && nav('עיון').evaluate().isNotEmpty) break;
    }
    await Future<void>.delayed(const Duration(seconds: 8));
    await tester.pump();
    final variant = Platform.environment['QA_VARIANT'] ?? '?';
    final ctx = tester.element(find.byType(App));
    for (final title in (Platform.environment['QA_BOOKS'] ?? 'בראשית,משנה ברורה').split(',')) {
      final library = await DataRepository.instance.library;
      final book = library.getAllBooks().whereType<TextBook>().firstWhere((b) => b.title == title);
      final tab = TextBookTab(book: book, index: 0, commentators: const []);
      ctx.read<TabsBloc>().add(AddTab(tab));
      await tester.tap(nav('עיון').first);
      for (var i = 0; i < 200; i++) {
        await tester.pump(const Duration(milliseconds: 100));
        if (tab.bloc.state is TextBookLoaded && find.byType(ScrollablePositionedList).evaluate().isNotEmpty) break;
      }
      for (var i = 0; i < 30; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      for (final dpr in (Platform.environment['QA_DPRS'] ?? '1.25,1.0,1.5,1.75').split(',').map(double.parse)) {
        tester.view.devicePixelRatio = dpr;
        for (var i = 0; i < 10; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        final scrollable = find.descendant(of: find.byType(ScrollablePositionedList), matching: find.byType(Scrollable)).first;
        final position = tester.state<ScrollableState>(scrollable).position;
        final box = tester.renderObject<RenderBox>(scrollable);
        final g = box.localToGlobal(Offset.zero) & box.size;
        // inside the viewport: away from the scrollbar (left in RTL) and the edges
        final phys = Rect.fromLTRB((g.left * dpr).ceilToDouble() + 40, (g.top * dpr).ceilToDouble() + 8,
            (g.right * dpr).floorToDouble() - 40, (g.bottom * dpr).floorToDouble() - 8);
        final base = position.pixels.floorToDouble() + 400;
        Uint8List? prev;
        var together = 0, steps = 0, worst = 0;
        final best = <int>[];
        for (var i = 0; i < 61; i++) {
          position.jumpTo(base + i * 0.1);
          await tester.pump();
          await tester.pump();
          final (bytes, w, h) = await grab(phys);
          if (i == 30) {
            // control: the same offset again, nothing else changes
            await tester.pump();
            await tester.pump();
            final (again, _, _) = await grab(phys);
            log('$variant\t$title\t$dpr\tcontrol-same-offset-diff\t${diff(again, bytes, w, h, 0)}');
          }
          if (prev != null) {
            final ds = [for (var k = 0; k <= 2; k++) diff(bytes, prev, w, h, k)];
            if (i <= 16) log('$variant\t$title\t$dpr\tstep\t$i\t${ds.join(',')}');
            if (i <= 16 && ds[0] > 5000) {
              // rows that do not match for k = 0 and for k = 1
              for (var k = 0; k <= 1; k++) {
                final rows = <int>[];
                for (var y = 0; y < h - k; y++) {
                  var bad = false;
                  for (var x = 0; x < w * 4; x++) {
                    if (bytes[y * w * 4 + x] != prev[(y + k) * w * 4 + x]) { bad = true; break; }
                  }
                  if (bad) rows.add(y);
                }
                final ranges = <String>[];
                for (var j = 0; j < rows.length; j++) {
                  final s0 = rows[j];
                  while (j + 1 < rows.length && rows[j + 1] == rows[j] + 1) { j++; }
                  ranges.add(s0 == rows[j] ? '$s0' : '$s0-${rows[j]}');
                }
                log('$variant\t$title\t$dpr\tbadrows\t$i\tk=$k\th=$h\tn=${rows.length}\t${ranges.take(60).join(' ')}');
              }
            }
            final m = ds.reduce((a, b) => a < b ? a : b);
            steps++;
            best.add(m);
            if (m == 0) together++;
            if (m > worst) worst = m;
          }
          prev = bytes;
        }
        best.sort();
        // whole-pixel offsets: the picture must equal dev byte for byte
        final hashes = <String>[];
        for (var i = 0; i < 4; i++) {
          final o = base + 100 + (i * 4 / dpr).roundToDouble();
          final o2 = ((o * dpr).roundToDouble()) / dpr;
          position.jumpTo(o2);
          await tester.pump();
          await tester.pump();
          final (bytes, _, _) = await grab(phys);
          hashes.add(fnv(bytes).toRadixString(16));
        }
        log('$variant\t$title\t$dpr\tsummary\ttogether $together of $steps\tmedian min-diff ${best[best.length ~/ 2]}\tworst $worst\tarea ${phys.width.toInt()}x${phys.height.toInt()}\tbase $base\twhole-pixel-hashes ${hashes.join(',')}');
      }
      tester.view.resetDevicePixelRatio();
      ctx.read<TabsBloc>().add(CloseAllTabs());
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }
    log('$variant\tdone');
  }, timeout: const Timeout(Duration(minutes: 40)));
}
