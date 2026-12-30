import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:seforim_library_updater/seforim_library_updater.dart';

enum Mode { ok, stallMidBody, resetMidBody, ignoreRange, stallForever }

void main() {
  late HttpServer server;
  late Directory tmp;
  final data = Uint8List.fromList(List.generate(400000, (i) => (i * 7) % 251));
  var mode = Mode.ok;
  var requests = 0;
  setUp(() async {
    tmp = await Directory.systemTemp.createTemp('dl8508');
    requests = 0;
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((req) async {
      requests++;
      final res = req.response;
      var start = 0;
      var end = data.length - 1;
      final range = req.headers.value('range');
      final honour = mode != Mode.ignoreRange && range != null;
      if (honour) {
        final m = RegExp(r'bytes=(\d+)-(\d*)').firstMatch(range)!;
        start = int.parse(m.group(1)!);
        if (m.group(2)!.isNotEmpty) end = int.parse(m.group(2)!);
        res.statusCode = 206;
        res.headers.set('content-range', 'bytes $start-$end/${data.length}');
      }
      res.headers.set('etag', '"abc"');
      res.headers.set('accept-ranges', 'bytes');
      res.contentLength = end - start + 1;
      final slice = data.sublist(start, end + 1);
      if (req.method == 'HEAD') return res.close();
      final half = slice.length ~/ 2;
      if (mode == Mode.stallForever ||
          ((mode == Mode.stallMidBody || mode == Mode.resetMidBody) &&
              requests <= 2)) {
        if (mode == Mode.resetMidBody) {
          final s = await res.detachSocket(writeHeaders: true);
          s.add(slice.sublist(0, half));
          await s.flush();
          s.destroy();
          return;
        }
        res.add(slice.sublist(0, half));
        await res.flush();
        return; // never close: stall
      }
      res.add(slice);
      await res.close();
    });
  });
  tearDown(() async {
    await server.close(force: true);
    await tmp.delete(recursive: true);
  });

  Future<Object?> run(Mode m) async {
    mode = m;
    final d = PatchDownloader(
      decompress: (_) async => null,
      connectTimeout: const Duration(seconds: 2),
      stallTimeout: const Duration(seconds: 2),
      networkRetryDelays: const [Duration(milliseconds: 100), Duration(milliseconds: 100), Duration(milliseconds: 100)],
      segmentThresholdBytes: 100000,
    );
    final url = 'http://127.0.0.1:${server.port}/f';
    final h = sha256.convert(data).toString();
    final split = SplitAsset(
      archive: 'f', size: data.length, sha256: h, manifestName: 'f.manifest.json',
      parts: [SplitAssetPart(name: 'f.part-000', size: data.length, sha256: h, downloadUrl: url)],
    );
    final sw = Stopwatch()..start();
    try {
      await d.downloadSplitParts(split: split, destPath: '${tmp.path}/x', resumeToken: 't')
          .timeout(const Duration(seconds: 60));
      print('$m: OK in ${sw.elapsed} requests=$requests');
      return null;
    } catch (e) {
      print('$m: ERROR ${e.runtimeType} $e in ${sw.elapsed} requests=$requests');
      return e;
    }
  }

  for (final m in Mode.values) {
    test('$m', () async {
      await run(m);
    }, timeout: const Timeout(Duration(seconds: 90)));
  }
}
