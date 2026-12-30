import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> load(String family, String path) async {
  final loader = FontLoader(family)
    ..addFont(Future.value(ByteData.sublistView(File(path).readAsBytesSync())));
  await loader.load();
}

bool insidePair(String s, int o) =>
    o > 0 && o < s.length &&
    (s.codeUnitAt(o - 1) & 0xFC00) == 0xD800 &&
    (s.codeUnitAt(o) & 0xFC00) == 0xDC00;

void main() {
  setUpAll(() async {
    await load('Rubik', '/home/user/otzaria/fonts/Rubik-VariableFont_wght.ttf');
    await load('Emoji', '/usr/share/fonts/truetype/noto/NotoColorEmoji.ttf');
  });
  final samples = <String, String>{
    'he+emoji': 'שלום \u{1F44F}\u{1F3FB}\u{1F600}\u{1F44D} עולם',
    'emoji-only': '\u{1F44F}\u{1F3FB}\u{1F600}\u{1F44D}\u{1F64F}',
    'he-end-emoji': 'תודה רבה \u{1F44F}\u{1F3FB}\u{1F600}',
    'latin+emoji': 'abc \u{1F44F}\u{1F3FB}\u{1F600}\u{1F44D} def',
  };
  for (final dir in [TextDirection.rtl, TextDirection.ltr]) {
    for (final e in samples.entries) {
      test('${dir.name} ${e.key}', () {
        final tp = TextPainter(
          text: TextSpan(text: e.value, style: const TextStyle(fontFamily: 'Rubik', fontFamilyFallback: ['Emoji'], fontSize: 20)),
          textDirection: dir,
        )..layout();
        final bad = <int>{};
        final y = tp.height / 2;
        for (double x = -2; x <= tp.width + 2; x += 0.25) {
          final p = tp.getPositionForOffset(Offset(x, y));
          if (insidePair(e.value, p.offset)) bad.add(p.offset);
        }
        // also every caret offset -> word boundary helpers
        print('${dir.name} ${e.key}: width=${tp.width.toStringAsFixed(1)} len=${e.value.length} insidePairOffsets=$bad');
      });
    }
  }
}
