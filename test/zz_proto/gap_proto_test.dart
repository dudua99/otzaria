import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/theme/app_fonts.dart';

const double fs = 25;
const String font = 'FrankRuhlCLM';
const base = TextStyle(fontSize: fs, fontFamily: font, letterSpacing: 0.25, height: 1.5, color: Color(0xFF000000));
const before = 'אחת שתים שלש ארבע חמש שש שבע שמונה תשע עשר אחת עשרה שתים עשרה ומה '
    'טוב ומה נעים ומה יפה ומה מתוק ומה נאה ובלבד שיכוין לבו בתחנוניו כי '
    'וטוב למי שמקדים שיכוין לשעות לכן';
const after = 'צריך האדם להתגבר כארי לעמוד בבקר לעבודת בוראו שיהא הוא מעורר השחר ומה טוב ומה נעים';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    final l = FontLoader(font)..addFont(rootBundle.load(AppFonts.fontPaths[font]!));
    await l.load();
  });
  for (final mode in ['wordSpacing', 'fontSize']) {
    test(mode, () {
      const hidden = TextStyle(fontSize: fs * 0.01, color: Color(0x00000000));
      final gapStyle = mode == 'wordSpacing'
          ? const TextStyle(wordSpacing: 6)
          : const TextStyle(fontSize: fs * 2);
      final span = TextSpan(style: base, children: [
        const TextSpan(text: before),
        TextSpan(text: ' ', style: gapStyle),
        const TextSpan(text: '[סעיף\u00A0', style: hidden),
        const TextSpan(text: 'א', style: TextStyle(fontWeight: FontWeight.bold, fontSize: fs * 1.3)),
        const TextSpan(text: ']', style: hidden),
        const TextSpan(text: '\u00A0$after'),
      ]);
      final plain = span.toPlainText();
      final prev = plain.indexOf('לכן');
      final letter = plain.indexOf('א', plain.indexOf('סעיף') + 4);
      final p = TextPainter(text: span, textDirection: TextDirection.rtl, textAlign: TextAlign.justify);
      var opens = 0, mid = 0;
      final out = <String>[];
      for (var w = 300.0; w <= 900; w += 1) {
        p.layout(maxWidth: w);
        Rect box(int s, int e) => p.getBoxesForSelection(TextSelection(baseOffset: s, extentOffset: e)).first.toRect();
        final lb = box(letter, letter + 1);
        final pb = box(prev, prev + 3);
        if (lb.top > pb.top + 1) {
          opens++;
          if ((lb.right - w).abs() > 2.5 || pb.left.abs() > 0.6) {final sp = plain.indexOf('[') - 1; final sb = box(sp, sp+1); final bb = box(sp+1, sp+2); out.add('OPEN w=$w letterRight=${lb.right.toStringAsFixed(2)} prevEnd=${pb.left.toStringAsFixed(2)} space=${sb.left.toStringAsFixed(1)}..${sb.right.toStringAsFixed(1)} top=${sb.top} bracket=${bb.right.toStringAsFixed(1)} top=${bb.top} prevTop=${pb.top} lTop=${lb.top}');}
        } else {
          mid++;
          // gap vs a normal space in the same line: space before 'לכן'
          final shp = plain.lastIndexOf(' ', prev - 1);
          final w1 = box(shp - 1, shp).left; // char before space (left edge)
          final w2 = box(shp + 1, shp + 2).right;
          final normal = w1 - w2;
          final gap = pb.left - lb.right;
          final sp = plain.indexOf('[') - 1; final sb = box(sp, sp+1); final nb = box(shp, shp+1); if (w % 50 == 0) out.add('MID w=$w gap=${gap.toStringAsFixed(2)} normal=${normal.toStringAsFixed(2)} wideSpaceBox=${sb.width.toStringAsFixed(2)} normalSpaceBox=${nb.width.toStringAsFixed(2)}');
        }
      }
      // ignore: avoid_print
      print('$mode opens=$opens mid=$mid\n${out.take(40).join('\n')}');
    });
  }
}
