// Local-only (#7777): SkParagraph layout cost of one long styled paragraph on the
// STOCK engine of this SDK (flutter_tester). Never committed.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('scaling', () async {
    const fontFile = String.fromEnvironment('FONT', defaultValue: 'fonts/FrankRuehlCLM-Medium.ttf');
    final loader = FontLoader('FR')
      ..addFont(Future.value(ByteData.sublistView(
          File(fontFile).readAsBytesSync())));
    await loader.load();
    // ignore: avoid_print
    print('[PARA] font=$fontFile');
    int measure(int groups, {required bool styled}) {
      final b = ui.ParagraphBuilder(ui.ParagraphStyle(
          textDirection: ui.TextDirection.rtl,
          textAlign: ui.TextAlign.justify,
          fontFamily: 'FR',
          fontSize: 20));
      final normal = ui.TextStyle(fontFamily: 'FR');
      final hl = ui.TextStyle(
          fontFamily: 'FR', background: ui.Paint()..color = const ui.Color(0xffffff00));
      var chars = 0;
      for (var g = 0; g < groups; g++) {
        final a = const bool.fromEnvironment('NIKUD') ? 'וַיֹּאמֶר רַבִּי יַעֲקֹב בְּשֵׁם ' : 'ויאמר רבי יעקב בשם ';
        const m = 'הגאון';
        if (styled) {
          b..pushStyle(normal)..addText(a)..pop()..pushStyle(hl)..addText(m)..pop()..pushStyle(normal)..addText(' ')..pop();
        } else {
          b.addText('$a$m ');
        }
        chars += a.length + m.length + 1;
      }
      final p = b.build();
      final sw = Stopwatch()..start();
      p.layout(const ui.ParagraphConstraints(width: 1100));
      final us = sw.elapsedMicroseconds;
      // ignore: avoid_print
      print('[PARA] styled=$styled groups=$groups chars=$chars lines=${p.computeLineMetrics().length} layout_ms=${(us / 1000).toStringAsFixed(1)}');
      p.dispose();
      return us;
    }
    for (final styled in [false, true]) {
      for (final g in const [400, 1600]) {
        measure(g, styled: styled); // warm
        measure(g, styled: styled);
      }
    }
  });
}
