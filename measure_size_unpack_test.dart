// Local measurement for size-unpack (NOT committed to the app branch).
// MODE=setup|before|after SRC=<dir with the release parts> WORK=<work dir>
// Run each mode in its own process, under `taskset -c 0`:
//   MODE=after SRC=... WORK=... taskset -c 0 flutter test test/measure_size_unpack_test.dart
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:otzaria/utils/file/zstd_stream_extractor_io.dart';
import 'package:path/path.dart' as p;
import 'package:seforim_library_updater/seforim_library_updater.dart';

({int cpuMs, int rchar, int wchar, int readBytes, int writeBytes}) _stats() {
  final stat = File('/proc/self/stat').readAsStringSync();
  final fields = stat.substring(stat.lastIndexOf(')') + 2).split(' ');
  // utime, stime are fields 14 and 15 (1-based) → index 11, 12 after the comm.
  final ticks = int.parse(fields[11]) + int.parse(fields[12]);
  final io = {
    for (final line in File('/proc/self/io').readAsLinesSync())
      line.split(':')[0]: int.parse(line.split(':')[1].trim()),
  };
  return (
    cpuMs: ticks * 10,
    rchar: io['rchar']!,
    wchar: io['wchar']!,
    readBytes: io['read_bytes']!,
    writeBytes: io['write_bytes']!,
  );
}

void main() {
  final mode = Platform.environment['MODE'] ?? 'after';
  final src = Platform.environment['SRC']!;
  final work = Platform.environment['WORK']!;

  test('measure $mode', () async {
    final manifest = jsonDecode(
      File(p.join(src, 'manifest.json')).readAsStringSync(),
    );
    final split = SplitAsset.fromManifestJson(
      manifest,
      manifestName: 'seforim-schema7.db.zst.manifest.json',
      partUrls: {
        for (final part in manifest['parts'] as List)
          part['name'] as String: 'https://x/${part['name']}',
      },
    );
    final dest = p.join(work, 'otzaria_seforim-schema7.db.zst');
    var requests = 0;
    final downloader = PatchDownloader(
      decompress: (_) async => null,
      // stands in for the network: serves the release part from SRC.
      httpClient: MockClient.streaming((request, _) async {
        requests++;
        // ignore: avoid_print
        print('REQUEST ${request.method} ${request.url} ${request.headers['range'] ?? ''}');
        final file = File(p.join(src, request.url.pathSegments.last));
        return http.StreamedResponse(
          file.openRead(),
          200,
          contentLength: file.lengthSync(),
          headers: {'etag': '"${request.url.pathSegments.last}"'},
        );
      }),
    );
    const token = 'v44-20261218123905';
    final lib = DynamicLibrary.open('libzstd.so.1');

    if (mode == 'setup') {
      // stand-in for the network download: copies + per-part sha256 + markers.
      final paths = await downloader.downloadSplitParts(
        split: split,
        destPath: dest,
        resumeToken: token,
      );
      // as after a network download: each part carries its verified marker.
      for (var i = 0; i < split.parts.length; i++) {
        final part = split.parts[i];
        await downloader.recordVerified(
          destPath: paths[i],
          resumeToken: '$token|${part.name}|${part.sha256}',
          sha256: part.sha256,
        );
      }
      return;
    }

    if (mode == 'reinv') {
      await PatchDownloader.invalidateSplitParts(dest);
      await downloader.downloadSplitParts(
        split: split,
        destPath: dest,
        resumeToken: token,
      );
      // ignore: avoid_print
      print('RESULT reinv network_requests=$requests');
      return;
    }
    if (mode == 'corrupt') {
      final paths = await downloader.downloadSplitParts(
        split: split,
        destPath: dest,
        resumeToken: token,
      );
      // one flipped byte in the middle of part 2; its marker is re-recorded,
      // as when a coarse timestamp hides the change from the marker.
      final raf = File(paths[1]).openSync(mode: FileMode.append);
      final at = raf.lengthSync() ~/ 2;
      raf.setPositionSync(at);
      final b = raf.readByteSync();
      raf.setPositionSync(at);
      raf.writeByteSync(b ^ 0x01);
      raf.closeSync();
      final part = split.parts[1];
      await downloader.recordVerified(
        destPath: paths[1],
        resumeToken: '$token|${part.name}|${part.sha256}',
        sha256: part.sha256,
      );
      final out = p.join(work, 'out-corrupt.db');
      Object? error;
      try {
        await decompressPartsForTest(
          paths,
          out,
          lib,
          expectedSize: split.size,
          expectedSha256: split.sha256,
        );
      } catch (e) {
        error = e;
      }
      // ignore: avoid_print
      print('RESULT corrupt error=$error out_exists=${File(out).existsSync()}');
      await PatchDownloader.invalidateSplitParts(dest);
      final again = await downloader.downloadSplitParts(
        split: split,
        destPath: dest,
        resumeToken: token,
      );
      await decompressPartsForTest(
        again,
        out,
        lib,
        expectedSize: split.size,
        expectedSha256: split.sha256,
      );
      // ignore: avoid_print
      print('RESULT retry network_requests=$requests out_bytes=${File(out).lengthSync()}');
      return;
    }

    final out = p.join(work, 'out-$mode.db');
    if (File(out).existsSync()) File(out).deleteSync();
    final before = _stats();
    final sw = Stopwatch()..start();
    late int downloadMs;
    if (mode == 'before') {
      // today: parts are adopted (verified markers), joined + hashed, unpacked.
      await downloader.downloadSplitToFile(
        split: split,
        destPath: dest,
        resumeToken: token,
      );
      downloadMs = sw.elapsedMilliseconds;
      await decompressForTest(dest, out, lib);
    } else {
      final parts = await downloader.downloadSplitParts(
        split: split,
        destPath: dest,
        resumeToken: token,
      );
      downloadMs = sw.elapsedMilliseconds;
      await decompressPartsForTest(
        parts,
        out,
        lib,
        expectedSize: split.size,
        expectedSha256: split.sha256,
      );
    }
    sw.stop();
    final after = _stats();
    // ignore: avoid_print
    print(
      'RESULT mode=$mode wall_ms=${sw.elapsedMilliseconds} '
      'download_step_ms=$downloadMs '
      'cpu_ms=${after.cpuMs - before.cpuMs} '
      'rchar=${after.rchar - before.rchar} wchar=${after.wchar - before.wchar} '
      'disk_read=${after.readBytes - before.readBytes} '
      'disk_write=${after.writeBytes - before.writeBytes} '
      'out_bytes=${File(out).lengthSync()} network_requests=$requests',
    );
  }, timeout: const Timeout(Duration(hours: 1)));
}
