// shots-8165b (local, never committed): right click on a Gemara line ->
// commentators submenu -> hover Rashi -> the preview with several segments.
// Captures the whole X screen with ImageMagick from inside the app process.
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/book_common/view/commentator_links_preview.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';

import '../support/action_probe.dart';

final _phase = Platform.environment['SHOTS_PHASE'] ?? 'x';
final _book = Platform.environment['SHOTS_BOOK'] ?? 'ברכות';
final _commentator = Platform.environment['SHOTS_COMMENTATOR'] ?? 'רש"י על ברכות';
final _yFrac = double.parse(Platform.environment['SHOTS_Y'] ?? '0.6');

Future<void> hover(ProbeContext c, Offset at) async {
  final pointer = TestPointer(9, PointerDeviceKind.mouse);
  await c.tester.sendEventToBinding(pointer.hover(at));
}

void logTexts(String tag) {
  final texts = find
      .byType(Text)
      .evaluate()
      .map((e) => (e.widget as Text).data ?? '')
      .where((t) => t.trim().isNotEmpty)
      .take(80)
      .join(' | ');
  probeLog('[SHOTS] $tag texts: $texts');
}

Future<void> shot(String name) async {
  final path = '/root/shots/${_phase}_$name.png';
  final r = await Process.run('import', ['-window', 'root', path]);
  probeLog('[SHOTS] shot $path rc=${r.exitCode} ${r.stderr}');
}

final actions = <ProbeAction>[
  ProbeAction(
    'shots 8165',
    setup: (c) async {
      await c.closeAllTabs();
      await c.openBook(_book);
      await c.settle();
      await Future<void>.delayed(const Duration(seconds: 3));
      await c.settle();
      final reader = find.byType(CombinedView).first;
      final rect = c.tester.getRect(reader);
      final at = Offset(rect.left + rect.width * 0.5, rect.top + rect.height * _yFrac);
      probeLog('[SHOTS] book=$_book reader=$rect click=$at');
      await c.tester.tapAt(
        at,
        buttons: kSecondaryMouseButton,
        kind: PointerDeviceKind.mouse,
      );
      await c.settle();
      await Future<void>.delayed(const Duration(milliseconds: 800));
      logTexts('menu');
      final sub = find.text('מפרשים על פסקה זו');
      probeLog('[SHOTS] submenu entries: ${sub.evaluate().length}');
      if (sub.evaluate().isNotEmpty) {
        await hover(c, c.tester.getCenter(sub.last));
        await c.settle();
        await Future<void>.delayed(const Duration(milliseconds: 1200));
        await c.settle();
        logTexts('submenu');
        final item = find.text(_commentator);
        probeLog('[SHOTS] commentator entries: ${item.evaluate().length}');
        if (item.evaluate().isNotEmpty) {
          await hover(c, c.tester.getCenter(item.last));
          await c.settle();
          await Future<void>.delayed(const Duration(milliseconds: 2500));
          await c.settle();
          final previews = find.byType(CommentatorLinksPreview);
          final dividers = find.descendant(
            of: previews,
            matching: find.byType(Divider),
          );
          probeLog(
            '[SHOTS] previews=${previews.evaluate().length} dividers in preview=${dividers.evaluate().length}',
          );
          logTexts('preview');
          final bodies = find
              .descendant(of: previews, matching: find.byType(SmartTextWidget))
              .evaluate()
              .map((e) => (e.renderObject! as RenderBox))
              .map((r) => r.localToGlobal(Offset.zero) & r.size)
              .toList();
          probeLog('[SHOTS] bodies in preview=${bodies.length}');
          for (var i = 1; i < bodies.length; i++) {
            probeLog(
              '[SHOTS] gap body${i - 1}->body$i = ${(bodies[i].top - bodies[i - 1].bottom).toStringAsFixed(1)} px',
            );
          }
        }
      }
      await shot('preview');
    },
    act: (c) async {},
    expect: (c) => find.byType(CombinedView),
  ),
];

void main() => runActionProbe(actions);
