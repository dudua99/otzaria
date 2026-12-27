import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('widths', (tester) async {
    await tester.runAsync(() async {
      final a = FontLoader('NotoRashiHebrew')..addFont(rootBundle.load('fonts/NotoRashiHebrew-VariableFont_wght.ttf'));
      await a.load();
      final b = FontLoader('FrankRuhlCLM')..addFont(rootBundle.load('fonts/FrankRuehlCLM-Medium.ttf'));
      await b.load();
    });
    for (final f in const [('NotoRashiHebrew', 18.0), ('FrankRuhlCLM', 25.0)]) {
      final out = <String>[];
      for (final ch in 'גוזינשאמ'.split('')) {
        final tp = TextPainter(text: TextSpan(text: ch, style: TextStyle(fontFamily: f.$1, fontSize: f.$2)), textDirection: TextDirection.rtl)..layout();
        out.add('$ch=${tp.width.toStringAsFixed(1)}');
        tp.dispose();
      }
      print('W ${f.$1} ${f.$2}: ${out.join(' ')}');
    }
  });
}
