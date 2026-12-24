// QA 4278j (local, never committed): the real app, the real engine raster.
// For every settings tab: 61 scroll offsets in steps of 0.1 logical px; each
// frame of the content area is compared with the previous one shifted by
// k = 0, 1, 2 physical rows. "together" = one k gives an exact match.
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/settings/view/settings_screen.dart';
import 'package:otzaria/settings/widgets/settings_tab_scroll_view.dart';

final out = File(Platform.environment['QA_OUT'] ?? '/tmp/qa4278.tsv');

void log(String s) {
  // ignore: avoid_print
  print('[qa4278] $s');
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

  testWidgets('qa4278 pixels', (tester) async {
    app.main(const <String>[]);
    for (var i = 0; i < 600; i++) {
      await tester.pump(const Duration(milliseconds: 100));
      if (find.byType(App).evaluate().isNotEmpty && nav('הגדרות').evaluate().isNotEmpty) break;
    }
    await Future<void>.delayed(const Duration(seconds: 8));
    await tester.pump();
    await tester.tap(nav('הגדרות').first);
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.byType(MySettingsScreen), findsOneWidget);
    final variant = Platform.environment['QA_VARIANT'] ?? '?';

    Future<void> measure(String tab, double dpr, {bool integerOnly = false}) async {
      tester.view.devicePixelRatio = dpr;
      final label = find.descendant(
        of: find.byType(MySettingsScreen),
        matching: find.text(tab),
      );
      await tester.tap(label.last);
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      final scrollable = find.descendant(
        of: find.byType(SettingsTabScrollView),
        matching: find.byType(Scrollable),
      ).first;
      final position = tester.state<ScrollableState>(scrollable).position;
      final box = tester.renderObject<RenderBox>(scrollable);
      final g = box.localToGlobal(Offset.zero) & box.size;
      // inside the viewport, without the scrollbars at both sides
      final phys = Rect.fromLTRB(
        (g.left * dpr).ceilToDouble() + 24,
        (g.top * dpr).ceilToDouble() + 4,
        (g.right * dpr).floorToDouble() - 24,
        (g.bottom * dpr).floorToDouble() - 4,
      );
      final base = (position.maxScrollExtent - 20).clamp(0.0, 300.0).floorToDouble();
      Uint8List? prev;
      var together = 0, steps = 0, worst = 0;
      final hashes = <String>[];
      final n = integerOnly ? 6 : 61;
      for (var i = 0; i < n; i++) {
        position.jumpTo(base + (integerOnly ? i.toDouble() : i * 0.1));
        await tester.pump();
        await tester.pump();
        final (bytes, w, h) = await grab(phys);
        if (Platform.environment['QA_DUMP'] == 'all' && dpr == 1.25) {
          File('/root/q/all-$variant-${tab.replaceAll(' ', '_')}-$i.raw').writeAsBytesSync(bytes);
        }
        if (integerOnly) {
          hashes.add(fnv(bytes).toRadixString(16));
          continue;
        }
        if (prev != null) {
          final ds = [for (var k = 0; k <= 2; k++) diff(bytes, prev, w, h, k)];
          final best = ds.reduce((a, b) => a < b ? a : b);
          steps++;
          if (best == 0) together++;
          if (best > worst) worst = best;
          if (i <= 12) log('$variant\t$tab\t$dpr\tstep\t$i\t${ds.join(',')}');
          if (best > 0 && i <= 13) {
            final k = ds.indexOf(best);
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
            if (Platform.environment['QA_DUMP'] == '1' && i == 5) {
              File('/root/q/dump-$variant-$dpr-prev.raw').writeAsBytesSync(prev);
              File('/root/q/dump-$variant-$dpr-cur.raw').writeAsBytesSync(bytes);
              log('$variant\t$tab\t$dpr\tdump\t$w x $h');
            }
            log('$variant\t$tab\t$dpr\tbadrows\t$i\tk=$k\th=$h\t${ranges.take(40).join(' ')}');
          }
        }
        prev = bytes;
      }
      if (integerOnly) {
        log('$variant\t$tab\t$dpr\tinteger-hashes\t${hashes.join(',')}');
      } else {
        log('$variant\t$tab\t$dpr\tsummary\ttogether $together of $steps\tworst min-diff bytes $worst\tarea ${phys.width.toInt()}x${phys.height.toInt()}\tbase $base');
      }
      position.jumpTo(0);
      await tester.pump();
    }

    final quick = Platform.environment['QA_QUICK'] == '1';
    if (quick) {
      for (final t in (Platform.environment['QA_TABS'] ?? 'מראה').split(',')) {
        await measure(t, 1.25);
      }
      log('$variant\tdone');
      return;
    }
    for (final tab in ['מראה', 'כתב', 'ספרייה', 'קיצורי מקשים', 'מערכת']) {
      await measure(tab, 1.25);
    }
    for (final dpr in [1.0, 1.5, 1.75]) {
      await measure('מראה', dpr);
    }
    for (final tab in ['מראה', 'כתב', 'קיצורי מקשים']) {
      await measure(tab, 1.0, integerOnly: true);
    }
    tester.view.resetDevicePixelRatio();
    log('$variant\tdone');
  }, timeout: const Timeout(Duration(minutes: 20)));
}
