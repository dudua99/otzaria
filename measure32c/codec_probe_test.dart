// Local measurement only: the app codec on real frames, current vs. no output copy.
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:typed_data';

import 'package:ffi/ffi.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/sqlite/sqlite3_api.dart' as sqlite3;
import 'package:otzaria/migration/database/line_content_codec.dart';
import 'package:otzaria/migration/database/untrusted_database.dart';
import 'package:zstandard_native/zstandard_native_bindings.dart';

import '../support/zstd_test_lib.dart';

final dbPath = Platform.environment['PROBE_DB']!;

void main() {
  test('codec', () {
    final lib = openZstdForTests()!;
    LineContentCodec.openLibrary = () => lib;
    final db = openReadOnlyTarget(trustedDbTarget(dbPath));
    final frames = <Uint8List>[
      for (final r in db.select('SELECT content FROM line_content WHERE id < 400000'))
        r.values.first! as Uint8List,
    ];
    final codec = LineContentCodec.of(db);
    final zstd = ZstandardNativeBindings(lib);
    final ddicts = <int, Pointer<ZSTD_DDict>>{};
    for (final r in db.select('SELECT dict FROM zstd_dict')) {
      final d = r.values.first! as Uint8List;
      final p = malloc<Uint8>(d.length)..asTypedList(d.length).setAll(0, d);
      final dd = zstd.ZSTD_createDDict(p.cast(), d.length);
      ddicts[zstd.ZSTD_getDictID_fromDDict(dd)] = dd;
    }
    final dctx = zstd.ZSTD_createDCtx();
    final inBuf = malloc<Uint8>(1 << 24), outBuf = malloc<Uint8>(1 << 25);
    Uint8List view(Uint8List f) {
      inBuf.asTypedList(f.length).setAll(0, f);
      final size = zstd.ZSTD_getFrameContentSize(inBuf.cast(), f.length);
      final id = zstd.ZSTD_getDictID_fromFrame(inBuf.cast(), f.length);
      final w = zstd.ZSTD_decompress_usingDDict(dctx, outBuf.cast(), size, inBuf.cast(), f.length, ddicts[id]!);
      return outBuf.asTypedList(w);
    }

    for (var run = 0; run < 5; run++) {
      final sw = Stopwatch()..start();
      var n = 0;
      for (final f in frames) {
        n += utf8.decode(codec.bytes(f)).length;
      }
      final a = sw.elapsedMilliseconds;
      sw.reset();
      var m = 0;
      for (final f in frames) {
        m += utf8.decode(view(f)).length;
      }
      final b = sw.elapsedMilliseconds;
      sw.reset();
      for (final f in frames) {
        view(f);
      }
      final c = sw.elapsedMilliseconds;
      // ignore: avoid_print
      print('CODEC run $run frames ${frames.length}: bytes()+utf8 $a ms; view+utf8 $b ms; decompress only $c ms ($n/$m chars)');
    }
  }, timeout: Timeout.none);
}
