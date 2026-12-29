import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

Future<(int, int, int, int)?> inkBox(WidgetTester tester, GlobalKey key) async {
  final boundary = key.currentContext!.findRenderObject() as RenderRepaintBoundary;
  final image = await tester.runAsync(() => boundary.toImage());
  final data = await tester.runAsync(() => image!.toByteData(format: ui.ImageByteFormat.rawRgba));
  final w = image!.width, h = image.height;
  final bytes = data!.buffer.asUint8List();
  int? top, bottom, left, right;
  for (var y = 0; y < h; y++) {
    for (var x = 0; x < w; x++) {
      final i = (y * w + x) * 4;
      if (bytes[i] < 128 && bytes[i + 3] > 128) {
        top ??= y; bottom = y;
        left = left == null || x < left ? x : left;
        right = right == null || x > right ? x : right;
      }
    }
  }
  return top == null ? null : (left!, top, right!, bottom!);
}

void main() {
  testWidgets('font8449 probe', (tester) async {
    for (final k in ['a', 'b', 'c', 'd']) {
      final bytes = File('/tmp/w/fx/font_$k.ttf').readAsBytesSync();
      await tester.runAsync(() => (FontLoader('T8449$k')..addFont(Future.value(ByteData.sublistView(bytes)))).load());
    }
    final out = StringBuffer();
    for (final k in ['a', 'b', 'c', 'd']) {
      for (final text in ['\u05D1', '\u05D1\u05BC', '\u05D1\u05B7', '\u05D1\u05BC\u05B7']) {
        final key = GlobalKey();
        await tester.pumpWidget(Directionality(
          textDirection: TextDirection.rtl,
          child: Center(
            child: RepaintBoundary(
              key: key,
              child: Container(
                color: Colors.white,
                padding: const EdgeInsets.all(20),
                child: Text(text, style: TextStyle(fontFamily: 'T8449$k', fontSize: 100, color: Colors.black, height: 1.5)),
              ),
            ),
          ),
        ));
        await tester.pump();
        final box = await inkBox(tester, key);
        final size = key.currentContext!.size!;
        out.writeln('font=$k text=${text.runes.map((r) => r.toRadixString(16)).join('+')} box=$size ink(l,t,r,b)=$box');
      }
    }
    // ignore: avoid_print
    print(out);
  });
}
