import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/theme/app_fonts.dart';

const double fs = 25;
const String font = 'FrankRuhlCLM';
const base = TextStyle(fontSize: fs, fontFamily: font, color: Color(0xFF000000));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    final l = FontLoader(font)..addFont(rootBundle.load(AppFonts.fontPaths[font]!));
    await l.load();
  });
  test('break around placeholder', () {
    // 'אאאאאאאא' + PH + 'בבבבבבבב' with no spaces: any break must be at the placeholder.
    final span = TextSpan(style: base, children: const [
      TextSpan(text: 'אאאאאאאאאא'),
      WidgetSpan(child: SizedBox(width: 8, height: 1)),
      TextSpan(text: 'בבבבבבבבבב'),
    ]);
    final p = TextPainter(text: span, textDirection: TextDirection.rtl);
    p.setPlaceholderDimensions(const [PlaceholderDimensions(size: Size(8, 1), alignment: ui.PlaceholderAlignment.baseline, baseline: TextBaseline.alphabetic, baselineOffset: 0)]);
    p.layout(maxWidth: 1000);
    final full = p.width;
    p.layout(maxWidth: full * 0.7);
    final lines = p.computeLineMetrics().length;
    final b = p.getLineBoundary(const TextPosition(offset: 3));
    // ignore: avoid_print
    print('full=$full lines=$lines firstLine=${b.start}..${b.end}');
  });
}
