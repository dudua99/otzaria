import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/theme/app_fonts.dart';

// Option M: the space before the tag is also non-breaking (letter never opens a wrapped line).
// How often is the gap before the letter NOT larger than the stretched spaces of its line?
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
  for (final glue in [false, true]) {
    test('glue=$glue', () {
      const hidden = TextStyle(fontSize: fs * 0.01, color: Color(0x00000000));
      const gapStyle = TextStyle(fontSize: fs / 1.3, color: Color(0x00000000));
      final span = TextSpan(style: base, children: [
        const TextSpan(text: before),
        TextSpan(text: glue ? '\u00A0' : ' '),
        const TextSpan(text: '[סעיף', style: hidden),
        const TextSpan(text: '\u00A0', style: gapStyle),
        const TextSpan(text: 'א', style: TextStyle(fontWeight: FontWeight.bold, fontSize: fs * 1.3)),
        const TextSpan(text: ']', style: hidden),
        const TextSpan(text: '\u00A0$after'),
      ]);
      final plain = span.toPlainText();
      final prev = plain.indexOf('לכן');
      final letter = plain.indexOf('א', plain.indexOf('סעיף') + 4);
      final p = TextPainter(text: span, textDirection: TextDirection.rtl, textAlign: TextAlign.justify);
      var mid = 0, notLarger = 0, opens = 0;
      final gaps = <double>[], normals = <double>[];
      for (var w = 300.0; w <= 1200; w += 1) {
        p.layout(maxWidth: w);
        Rect box(int s, int e) => p.getBoxesForSelection(TextSelection(baseOffset: s, extentOffset: e)).first.toRect();
        final lb = box(letter, letter + 1);
        final pb = box(prev, prev + 3);
        if (lb.top > pb.top + 1) { opens++; continue; }
        final shp = plain.lastIndexOf(' ', prev - 1);
        if (box(shp - 1, shp).top != pb.top) continue; // need a normal space on the same line
        final normal = box(shp - 1, shp).left - box(shp + 1, shp + 2).right;
        final gap = pb.left - lb.right;
        mid++;
        gaps.add(gap); normals.add(normal);
        if (gap <= normal + 0.5) notLarger++;
      }
      gaps.sort(); normals.sort();
      // ignore: avoid_print
      print('glue=$glue widths=901 letterOpensWrappedLine=$opens midSamples=$mid gapNotLargerThanNeighbourSpace=$notLarger gap[min,med,max]=${gaps.first.toStringAsFixed(1)},${gaps[gaps.length~/2].toStringAsFixed(1)},${gaps.last.toStringAsFixed(1)} neighbour[min,med,max]=${normals.first.toStringAsFixed(1)},${normals[normals.length~/2].toStringAsFixed(1)},${normals.last.toStringAsFixed(1)}');
    });
  }
}
