import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:opentype_shaper/opentype_shaper.dart';

import 'shaping_test.dart' show readTestFont;

int rssKb() {
  final line = File('/proc/self/status')
      .readAsLinesSync()
      .firstWhere((l) => l.startsWith('VmRSS:'));
  return int.parse(line.split(RegExp(r'\s+'))[1]);
}

List<String> words(int n) {
  final r = Random(7);
  const letters = 'אבגדהוזחטיכלמנסעפצקרשת';
  const marks = ['\u05B0', '\u05B4', '\u05B7', '\u05B8', '\u05BC', '\u05B9', ''];
  return List.generate(n, (_) {
    final b = StringBuffer();
    final len = 2 + r.nextInt(6);
    for (var i = 0; i < len; i++) {
      b.write(letters[r.nextInt(letters.length)]);
      b.write(marks[r.nextInt(marks.length)]);
    }
    return b.toString();
  });
}

void main() {
  final bytes = readTestFont()!;
  test('bench', () {
    final list = words(50000);
    final large = 'שָׁלוֹם עוֹלָם ' * 7000;
    for (final cap in [0, 8 * 1024 * 1024]) {
      final font = ShaperFont.register(bytes)..cacheByteCapacity = cap;
      // warm-up
      for (final w in list.take(5000)) {
        font.shape(w, rtl: true, script: 'hebr');
      }
      final rss0 = rssKb();
      final shortTimes = <double>[];
      for (var rep = 0; rep < 5; rep++) {
        final sw = Stopwatch()..start();
        for (final w in list) {
          font.shape(w, rtl: true, script: 'hebr');
        }
        shortTimes.add(sw.elapsedMicroseconds / list.length);
      }
      final largeTimes = <double>[];
      var rssAfterLarge = 0;
      for (var rep = 0; rep < 5; rep++) {
        final sw = Stopwatch()..start();
        font.shape(large + ' ' * rep, rtl: true, script: 'hebr');
        largeTimes.add(sw.elapsedMicroseconds / 1000);
        rssAfterLarge = rssKb();
        for (final w in list.take(1000)) {
          font.shape(w, rtl: true, script: 'hebr');
        }
      }
      final rssEnd = rssKb();
      shortTimes.sort();
      largeTimes.sort();
      // ignore: avoid_print
      print('cap=$cap short us/word median=${shortTimes[2].toStringAsFixed(3)} '
          'min=${shortTimes[0].toStringAsFixed(3)} | large ms median=${largeTimes[2].toStringAsFixed(1)} '
          '| rss before=$rss0 KB afterLarge=$rssAfterLarge KB end=$rssEnd KB');
      font.dispose();
    }
  }, timeout: const Timeout(Duration(minutes: 10)));
}
