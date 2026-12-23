import 'dart:collection';
import 'dart:convert';
import 'dart:ffi';
import 'dart:typed_data';

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;

import 'bindings.dart';
import 'errors.dart';
import 'font_metrics.dart';
import 'shaped_run.dart';

/// A font registered with the native shaper, ready to shape runs of text.
///
/// Registering parses the font's shaping tables once, which is the expensive
/// step; shaping a word then costs a few microseconds. Identical bytes share
/// one native entry, so registering the same font twice is cheap.
///
/// A font is not tied to a size: results come back in font units, so one shaped
/// run serves every point size.
class ShaperFont {
  ShaperFont._(
    this._handle,
    this.metrics,
    this.glyphAdvances,
    this.postScriptName, {
    required bool ownsHandle,
  }) : _ownsHandle = ownsHandle;

  /// Registers `bytes` and reads the font's metrics.
  ///
  /// `faceIndex` selects a face inside a font collection (`.ttc`/`.otc`).
  factory ShaperFont.register(Uint8List bytes, {int faceIndex = 0}) {
    if (bytes.isEmpty) {
      throw const ShaperException('The font data is empty.');
    }
    final bindings = ShaperBindings.instance;
    final native = calloc<Uint8>(bytes.length);
    try {
      native.asTypedList(bytes.length).setAll(0, bytes);
      final handle = bindings.registerFont(native, bytes.length, faceIndex);
      if (handle <= 0) {
        throw ShaperException(
          'The font could not be registered: ${ShaperStatus.describe(handle)}.',
          code: handle,
        );
      }
      try {
        return ShaperFont._attach(handle, ownsHandle: true);
      } catch (_) {
        bindings.releaseFont(handle);
        rethrow;
      }
    } finally {
      calloc.free(native);
    }
  }

  /// Attaches to a font already registered in this process.
  ///
  /// Handles are plain integers and the native registry is process-wide, so a
  /// background isolate can shape with a font the main isolate registered by
  /// passing the handle across rather than the bytes.
  ///
  /// An attached font does not own the registry reference: disposing it frees
  /// only its own buffers, and the isolate that registered the font releases it.
  /// Keep that owner alive until every attached font has finished its work and
  /// has been disposed, including when a worker fails.
  factory ShaperFont.attach(int handle) =>
      ShaperFont._attach(handle, ownsHandle: false);

  factory ShaperFont._attach(int handle, {required bool ownsHandle}) {
    final bindings = ShaperBindings.instance;
    final fieldCount = bindings.metricFields();
    return using((arena) {
      final metricBuffer = arena<Int32>(fieldCount);
      final countBuffer = arena<Uint32>();
      var status = bindings.fontMetrics(
        handle,
        metricBuffer,
        fieldCount,
        countBuffer,
      );
      _check(status, 'read the font metrics');
      final metrics = FontMetrics.fromNative(
        Int32List.fromList(metricBuffer.asTypedList(fieldCount)),
      );
      final advances = arena<Uint16>(metrics.glyphCount);
      status = bindings.glyphAdvances(
        handle,
        advances,
        metrics.glyphCount,
        countBuffer,
      );
      _check(status, 'read the glyph advances');
      final glyphAdvances = Uint16List.fromList(
        advances.asTypedList(countBuffer.value),
      );
      return ShaperFont._(
        handle,
        metrics,
        glyphAdvances,
        _readPostScriptName(bindings, handle, countBuffer),
        ownsHandle: ownsHandle,
      );
    });
  }

  static String _readPostScriptName(
    ShaperBindings bindings,
    int handle,
    Pointer<Uint32> countBuffer,
  ) {
    var capacity = 128;
    for (var attempt = 0; attempt < 2; attempt++) {
      final buffer = calloc<Uint8>(capacity);
      try {
        final status = bindings.postscriptName(
          handle,
          buffer,
          capacity,
          countBuffer,
        );
        if (status == ShaperStatus.ok) {
          return utf8.decode(
            buffer.asTypedList(countBuffer.value),
            allowMalformed: true,
          );
        }
        if (status == ShaperStatus.bufferTooSmall) {
          capacity = countBuffer.value;
          continue;
        }
        // A missing name table is not worth failing a load over; the PDF
        // writer falls back to a synthesised base font name.
        return '';
      } finally {
        calloc.free(buffer);
      }
    }
    return '';
  }

  final int _handle;
  final bool _ownsHandle;

  /// Metrics of the registered font, in font units.
  final FontMetrics metrics;

  /// Advance width per glyph id, in font units. A PDF `/W` array reads this.
  final Uint16List glyphAdvances;

  /// The font's PostScript name, or empty when it declares none.
  final String postScriptName;

  /// The native registry handle. Pass this to [ShaperFont.attach] in another
  /// isolate rather than re-registering the bytes.
  int get handle => _handle;

  /// How many shaped runs to remember. Hebrew text repeats words heavily, so
  /// the cache turns most shaping calls into a map lookup.
  int cacheCapacity = 8192;

  /// Approximate byte budget of the per-font shaped-run cache. Text, shaping
  /// options and glyph records contribute; object overhead is included
  /// conservatively. Set to zero to disable caching.
  /// Native scratch buffers and encoded options are outside this budget.
  int cacheByteCapacity = 8 * 1024 * 1024;

  final LinkedHashMap<_ShapeKey, ShapedRun> _cache = LinkedHashMap();
  int _cacheBytes = 0;

  static int _retainedBytes(_ShapeKey key, ShapedRun run) =>
      (run.text.length +
              key.script.length +
              (key.language?.length ?? 0) +
              (key.features?.length ?? 0)) *
          2 +
      run.records.lengthInBytes +
      96;

  void _trimCache() {
    while (_cache.isNotEmpty &&
        (_cache.length > cacheCapacity || _cacheBytes > cacheByteCapacity)) {
      final oldest = _cache.keys.first;
      _cacheBytes -= _retainedBytes(oldest, _cache.remove(oldest)!);
    }
  }

  Pointer<Uint16>? _textBuffer;
  int _textCapacity = 0;
  Pointer<Int32>? _outBuffer;
  int _outCapacityRecords = 0;
  Pointer<Uint32>? _countBuffer;
  int? _fieldsPerGlyph;
  final Map<String, (Pointer<Uint8>, int)> _encodedStrings = {};
  bool _disposed = false;

  /// Bytes of native scratch this font keeps between [shape] calls.
  @visibleForTesting
  int get retainedScratchBytes =>
      _textCapacity * 2 + _outCapacityRecords * (_fieldsPerGlyph ?? 0) * 4;

  /// Shapes one run of text.
  ///
  /// `script` is an ISO 15924 tag such as `hebr`; leaving it empty lets the
  /// shaper guess from the characters. `features` is a comma-separated
  /// OpenType feature list such as `-liga,+dlig`.
  ///
  /// Pass runs that are uniform in direction and font. A word is the natural
  /// unit for Hebrew, which has no shaping across spaces.
  ShapedRun shape(
    String text, {
    bool rtl = false,
    String script = '',
    String? language,
    String? features,
  }) {
    if (_disposed) {
      throw const ShaperException('This font has been disposed.');
    }
    if (text.isEmpty) {
      return ShapedRun.empty;
    }

    _trimCache();
    if (cacheCapacity <= 0 || cacheByteCapacity <= 0) {
      return _shapeUncached(text, rtl, script, language, features);
    }

    final key = _ShapeKey(text, rtl, script, language, features);
    final cached = _cache.remove(key);
    if (cached != null) {
      _cache[key] = cached;
      return cached;
    }

    final run = _shapeUncached(text, rtl, script, language, features);
    final cost = _retainedBytes(key, run);
    // A single oversized run would otherwise evict every useful word and
    // still remain in the cache. It can be shaped normally without retention.
    if (cost <= cacheByteCapacity) {
      _cache[key] = run;
      _cacheBytes += cost;
      _trimCache();
    }
    return run;
  }

  ShapedRun _shapeUncached(
    String text,
    bool rtl,
    String script,
    String? language,
    String? features,
  ) {
    try {
      return _shapeIntoScratch(text, rtl, script, language, features);
    } finally {
      _releaseLargeScratch();
    }
  }

  /// Scratch for runs up to this many UTF-16 units is kept for the next call,
  /// the same length past which the native side stops reusing its buffer.
  static const int _retainedRunUnits = 4096;

  /// A longer run is rare (a whole paragraph shaped at once), and its buffers
  /// would otherwise stay allocated until [dispose]: about 100 bytes per code
  /// unit, outside the cache budget. They are freed once the run is copied out.
  void _releaseLargeScratch() {
    if (_textCapacity > _retainedRunUnits * 2) {
      final text = _textBuffer;
      _textBuffer = null;
      _textCapacity = 0;
      if (text != null) calloc.free(text);
    }
    if (_outCapacityRecords > _retainedRunUnits * 4) {
      final out = _outBuffer;
      _outBuffer = null;
      _outCapacityRecords = 0;
      if (out != null) calloc.free(out);
    }
  }

  ShapedRun _shapeIntoScratch(
    String text,
    bool rtl,
    String script,
    String? language,
    String? features,
  ) {
    final bindings = ShaperBindings.instance;
    final units = text.codeUnits;
    final textBuffer = _ensureTextCapacity(units.length);
    textBuffer.asTypedList(units.length).setAll(0, units);

    final (languagePointer, languageLength) = _encoded(language);
    final (featurePointer, featureLength) = _encoded(features);

    final countBuffer = _countBuffer ??= calloc<Uint32>();
    final fieldsPerGlyph = _fieldsPerGlyph ??= bindings.recordFields();

    // One glyph per code unit covers text without marks; a nikud word needs
    // more, and the ABI answers with the required count instead of
    // truncating, so the buffer grows once and is reused after that.
    var capacity = units.length < 16 ? 32 : units.length * 2;
    for (var attempt = 0; attempt < 2; attempt++) {
      final outBuffer = _ensureOutCapacity(capacity, fieldsPerGlyph);
      final status = bindings.shape(
        _handle,
        textBuffer,
        units.length,
        rtl ? 1 : 0,
        _scriptTag(script),
        languagePointer,
        languageLength,
        featurePointer,
        featureLength,
        outBuffer,
        _outCapacityRecords,
        countBuffer,
      );

      if (status == ShaperStatus.ok) {
        final glyphCount = countBuffer.value;
        return ShapedRun(
          text: text,
          glyphCount: glyphCount,
          records: Int32List.fromList(
            outBuffer.asTypedList(glyphCount * fieldsPerGlyph),
          ),
          fieldsPerGlyph: fieldsPerGlyph,
          unitsPerEm: metrics.unitsPerEm,
        );
      }
      if (status == ShaperStatus.bufferTooSmall) {
        capacity = countBuffer.value;
        continue;
      }
      _check(status, 'shape the text');
    }
    throw const ShaperException(
      'The shaper kept asking for more room than it then used.',
    );
  }

  /// A caller passes the same few language and feature strings on every call,
  /// so each is encoded into native memory once and kept until [dispose].
  (Pointer<Uint8>, int) _encoded(String? value) {
    if (value == null || value.isEmpty) {
      return (nullptr, 0);
    }
    final cached = _encodedStrings[value];
    if (cached != null) {
      return cached;
    }
    final bytes = utf8.encode(value);
    final pointer = calloc<Uint8>(bytes.length);
    pointer.asTypedList(bytes.length).setAll(0, bytes);
    return _encodedStrings[value] = (pointer, bytes.length);
  }

  Pointer<Uint16> _ensureTextCapacity(int units) {
    if (_textCapacity >= units && _textBuffer != null) {
      return _textBuffer!;
    }
    final existing = _textBuffer;
    _textBuffer = null;
    _textCapacity = 0;
    if (existing != null) {
      calloc.free(existing);
    }
    final capacity = units < 64 ? 64 : units * 2;
    final next = calloc<Uint16>(capacity);
    _textCapacity = capacity;
    return _textBuffer = next;
  }

  Pointer<Int32> _ensureOutCapacity(int records, int fieldsPerGlyph) {
    if (_outCapacityRecords >= records && _outBuffer != null) {
      return _outBuffer!;
    }
    final existing = _outBuffer;
    _outBuffer = null;
    _outCapacityRecords = 0;
    if (existing != null) {
      calloc.free(existing);
    }
    final capacity = records < 64 ? 64 : records * 2;
    final next = calloc<Int32>(capacity * fieldsPerGlyph);
    _outCapacityRecords = capacity;
    return _outBuffer = next;
  }

  static int _scriptTag(String script) {
    if (script.length != 4) {
      return 0;
    }
    var tag = 0;
    for (var index = 0; index < 4; index++) {
      tag = (tag << 8) | (script.codeUnitAt(index) & 0xFF);
    }
    return tag;
  }

  static void _check(int status, String action) {
    if (status != ShaperStatus.ok) {
      throw ShaperException(
        'Could not $action: ${ShaperStatus.describe(status)}.',
        code: status,
      );
    }
  }

  /// Releases this instance's scratch buffers and, for a registered font, its
  /// native reference. Calling this more than once is harmless.
  ///
  /// Only [ShaperFont.register] retains a reference. [ShaperFont.attach] borrows
  /// one, so all borrowers must finish before their owner is disposed.
  void dispose() {
    if (_disposed) {
      return;
    }
    _disposed = true;
    _cache.clear();
    _cacheBytes = 0;
    for (final (pointer, _) in _encodedStrings.values) {
      calloc.free(pointer);
    }
    _encodedStrings.clear();
    final text = _textBuffer;
    if (text != null) calloc.free(text);
    final out = _outBuffer;
    if (out != null) calloc.free(out);
    final count = _countBuffer;
    if (count != null) calloc.free(count);
    _textBuffer = null;
    _outBuffer = null;
    _countBuffer = null;
    _textCapacity = 0;
    _outCapacityRecords = 0;
    if (_ownsHandle) {
      ShaperBindings.instance.releaseFont(_handle);
    }
  }

  @override
  String toString() =>
      'ShaperFont(${postScriptName.isEmpty ? 'unnamed' : postScriptName}, '
      'handle $_handle)';
}

class _ShapeKey {
  const _ShapeKey(
    this.text,
    this.rtl,
    this.script,
    this.language,
    this.features,
  );

  final String text;
  final bool rtl;
  final String script;
  final String? language;
  final String? features;

  @override
  bool operator ==(Object other) =>
      other is _ShapeKey &&
      other.rtl == rtl &&
      other.text == text &&
      other.script == script &&
      other.language == language &&
      other.features == features;

  @override
  int get hashCode => Object.hash(text, rtl, script, language, features);
}
