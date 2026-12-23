import 'dart:ffi';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:opentype_shaper/opentype_shaper.dart';

import 'shaping_test.dart' show readTestFont;

final class MallInfo2 extends Struct {
  @Size() external int arena;
  @Size() external int ordblks;
  @Size() external int smblks;
  @Size() external int hblks;
  @Size() external int hblkhd;
  @Size() external int usmblks;
  @Size() external int fsmblks;
  @Size() external int uordblks;
  @Size() external int fordblks;
  @Size() external int keepcost;
}

final _mallinfo2 = DynamicLibrary.process()
    .lookupFunction<MallInfo2 Function(), MallInfo2 Function()>('mallinfo2');

int nativeInUseKb() {
  final m = _mallinfo2();
  return (m.uordblks + m.hblkhd) ~/ 1024;
}

int rssKb() => int.parse(File('/proc/self/status')
    .readAsLinesSync()
    .firstWhere((l) => l.startsWith('VmRSS:'))
    .split(RegExp(r'\s+'))[1]);

void main() {
  final bytes = readTestFont()!;
  for (final units in [105000, 1050000]) {
    for (final cap in [0, 8 * 1024 * 1024]) {
      test('units=$units cap=$cap', () {
        final large = 'שָׁלוֹם עוֹלָם ' * (units ~/ 15);
        final font = ShaperFont.register(bytes)..cacheByteCapacity = cap;
        font.shape('שלום', rtl: true, script: 'hebr');
        final n0 = nativeInUseKb();
        final r0 = rssKb();
        final out = <String>[];
        for (var rep = 0; rep < 3; rep++) {
          final sw = Stopwatch()..start();
          font.shape(large + ' ' * rep, rtl: true, script: 'hebr');
          final ms = sw.elapsedMilliseconds;
          font.shape('עולם', rtl: true, script: 'hebr');
          out.add('run$rep ${ms}ms native+${nativeInUseKb() - n0}KB rss+${rssKb() - r0}KB');
        }
        font.dispose();
        out.add('disposed native+${nativeInUseKb() - n0}KB rss+${rssKb() - r0}KB');
        // ignore: avoid_print
        print('units=$units cap=$cap | ${out.join(' | ')}');
      }, timeout: const Timeout(Duration(minutes: 10)));
    }
  }
}
