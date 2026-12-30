import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> load(String family, String path) async {
  final l = FontLoader(family)..addFont(Future.value(ByteData.sublistView(File(path).readAsBytesSync())));
  await l.load();
}

bool inside(String s, int o) => o > 0 && o < s.length && (s.codeUnitAt(o - 1) & 0xFC00) == 0xD800 && (s.codeUnitAt(o) & 0xFC00) == 0xDC00;

void main() {
  setUpAll(() async {
    await load('Heb', '/home/user/otzaria/fonts/NotoSerifHebrew-VariableFont_wdth,wght.ttf');
    await load('Emoji', '/usr/share/fonts/truetype/noto/NotoColorEmoji.ttf');
  });
  // Own samples (not the producer's): other emoji, flags, ZWJ family, emoji in the middle.
  final samples = {
    'mid': 'יישר כח \u{1F64F}\u{1F3FD} על הספר',
    'flag': 'שבת שלום \u{1F1EE}\u{1F1F1}',
    'zwj': 'משפחה \u{1F468}\u200D\u{1F469}\u200D\u{1F467}',
    'thumbs': 'מעולה\u{1F44D}\u{1F3FF}\u{1F44D}',
    'latin': 'great \u{1F44D}\u{1F3FF}\u{1F44D} ok',
  };
  for (final dir in TextDirection.values) {
    for (final e in samples.entries) {
      test('${dir.name} ${e.key}', () {
        final tp = TextPainter(
            text: TextSpan(text: e.value, style: const TextStyle(fontFamily: 'Heb', fontFamilyFallback: ['Emoji'], fontSize: 18)),
            textDirection: dir)
          ..layout();
        final bad = <int>{};
        for (double x = -2; x <= tp.width + 2; x += 0.25) {
          final p = tp.getPositionForOffset(Offset(x, tp.height / 2));
          if (inside(e.value, p.offset)) bad.add(p.offset);
        }
        // ignore: avoid_print
        print('RESULT ${dir.name} ${e.key} len=${e.value.length} insidePair=$bad');
      });
    }
  }
}
