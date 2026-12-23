import 'package:flutter_test/flutter_test.dart';
import 'package:opentype_shaper/opentype_shaper.dart';

import 'shaping_test.dart' show readTestFont;

/// What a run of 4096 UTF-16 units leaves behind, the length past which the
/// native side also stops reusing its buffer: 8192 text units and 16384
/// six-field records.
const int _maxRetainedBytes = 8192 * 2 + 16384 * 6 * 4;

void main() {
  final fontBytes = readTestFont();

  for (final cacheByteCapacity in [0, 8 * 1024 * 1024]) {
    group('ShaperFont scratch, cacheByteCapacity $cacheByteCapacity', () {
      late ShaperFont font;

      setUp(() {
        font = ShaperFont.register(fontBytes!)
          ..cacheByteCapacity = cacheByteCapacity;
      });

      tearDown(() => font.dispose());

      test('a large run does not keep its scratch buffers', () {
        // About 100,000 UTF-16 units, shaped as one run.
        final large = 'שָׁלוֹם עוֹלָם ' * 7000;

        final short = font.shape('שלום', rtl: true, script: 'hebr');
        final shortScratch = font.retainedScratchBytes;
        expect(shortScratch, greaterThan(0));

        final first = font.shape(large, rtl: true, script: 'hebr');
        expect(first.glyphCount, greaterThan(large.length ~/ 2));
        expect(font.retainedScratchBytes, lessThanOrEqualTo(_maxRetainedBytes));

        final shortAgain = font.shape('עולם', rtl: true, script: 'hebr');
        expect(shortAgain.glyphCount, 4);
        expect(font.retainedScratchBytes, lessThanOrEqualTo(_maxRetainedBytes));

        final second = font.shape(large, rtl: true, script: 'hebr');
        expect(font.retainedScratchBytes, lessThanOrEqualTo(_maxRetainedBytes));
        expect(second.records, orderedEquals(first.records));
        expect(
          font.shape('שלום', rtl: true, script: 'hebr').records,
          orderedEquals(short.records),
        );
      });

      test('short words keep reusing one small buffer', () {
        font.shape('שלום', rtl: true, script: 'hebr');
        final scratch = font.retainedScratchBytes;
        for (final word in ['עולם', 'שָׁלוֹם', 'בְּרֵאשִׁית', 'a', 'אדם']) {
          font.shape(word, rtl: true, script: 'hebr');
          expect(font.retainedScratchBytes, scratch);
        }
      });

      test('a run of 4096 units keeps its buffers for the next one', () {
        final text = 'א' * 4096;
        font.shape(text, rtl: true, script: 'hebr');
        final scratch = font.retainedScratchBytes;
        expect(scratch, greaterThan(0));
        expect(scratch, lessThanOrEqualTo(_maxRetainedBytes));
        font.shape('ב' * 4096, rtl: true, script: 'hebr');
        expect(font.retainedScratchBytes, scratch);
      });

      test('a large run that fails still frees its scratch', () {
        final attached = ShaperFont.attach(font.handle)
          ..cacheByteCapacity = cacheByteCapacity;
        addTearDown(attached.dispose);
        attached.shape('שלום', rtl: true, script: 'hebr');
        // Releasing the owner makes the borrowed handle unknown, so the
        // native call fails after the Dart side has grown its buffers.
        font.dispose();
        expect(
          () => attached.shape('א' * 50000, rtl: true, script: 'hebr'),
          throwsA(isA<ShaperException>()),
        );
        expect(
          attached.retainedScratchBytes,
          lessThanOrEqualTo(_maxRetainedBytes),
        );
      });

      test('dispose after a large run is still harmless twice', () {
        font.shape('א' * 50000, rtl: true, script: 'hebr');
        font.dispose();
        font.dispose();
        expect(() => font.shape('א'), throwsA(isA<ShaperException>()));
      });
    }, skip: fontBytes == null ? 'set OPENTYPE_SHAPER_TEST_FONT' : null);
  }
}
