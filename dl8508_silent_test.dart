import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:seforim_library_updater/seforim_library_updater.dart';
import 'package:otzaria/utils/download_eta_estimator.dart';

void main() {
  test('silent phase between parts', () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((req) async {
      final f = File('/tmp/w/big/${req.uri.pathSegments.last}');
      final len = await f.length();
      final res = req.response;
      var start = 0, end = len - 1;
      final range = req.headers.value('range');
      if (range != null) {
        final m = RegExp(r'bytes=(\d+)-(\d*)').firstMatch(range)!;
        start = int.parse(m.group(1)!);
        if (m.group(2)!.isNotEmpty) end = int.parse(m.group(2)!);
        res.statusCode = 206;
        res.headers.set('content-range', 'bytes $start-$end/$len');
      }
      res.headers.set('etag', '"e-${f.path.hashCode}"');
      res.contentLength = end - start + 1;
      if (req.method == 'HEAD') return res.close();
      // ~10 MB/s per connection
      final raf = await f.open();
      await raf.setPosition(start);
      var left = end - start + 1;
      final sw2 = Stopwatch()..start();
      var sent = 0;
      while (left > 0) {
        final n = left < 262144 ? left : 262144;
        res.add(await raf.read(n));
        left -= n;
        sent += n;
        final due = sent / 10e6 * 1e6;
        final ahead = due - sw2.elapsedMicroseconds;
        if (ahead > 0) await Future<void>.delayed(Duration(microseconds: ahead.round()));
      }
      await raf.close();
      await res.close();
    });
    final sums = File('/tmp/w/big/sums').readAsLinesSync().map((l) => l.split(' ').first).toList();
    final base = 'http://127.0.0.1:${server.port}';
    final split = SplitAsset(
      archive: 'a', size: 1992294400 + 176363353, sha256: sums[2], manifestName: 'a.manifest.json',
      parts: [
        SplitAssetPart(name: 'a.part-000', size: 1992294400, sha256: sums[0], downloadUrl: '$base/p0'),
        SplitAssetPart(name: 'a.part-001', size: 176363353, sha256: sums[1], downloadUrl: '$base/p1'),
      ],
    );
    final tmp = await Directory('/tmp/w/big/out').create();
    // same construction as EmptyLibraryBloc._createDownloader
    final d = PatchDownloader(
      decompress: (_) async => null,
      connectTimeout: const Duration(seconds: 20),
      stallTimeout: const Duration(seconds: 60),
    );
    final sw = Stopwatch()..start();
    Duration? part0Full, part1First;
    int last = 0;
    // app logic of EmptyLibraryBloc._downloadAsset (release + dev): one estimator,
    // pause() at part ends, statusText() every second by the etaTicker.
    const grand = 1992294400 + 176363353 + 470768597 + 6359212 + 81035264;
    final est = DownloadEtaEstimator(clock: () => sw.elapsed);
    est.pause();
    final texts = <String>[];
    var lastText = '';
    final ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      final t = est.statusText() ?? '-';
      final line = '${sw.elapsed.inSeconds}s ${(100 * last / grand).toStringAsFixed(1)}% $t';
      if (t != lastText) texts.add(line);
      lastText = t;
    });

    await d.downloadSplitParts(
      split: split,
      destPath: '${tmp.path}/a',
      resumeToken: 't',
      onProgress: (done, _) {
        if (done >= 1992294400 && part0Full == null) part0Full = sw.elapsed;
        if (done > 1992294400 && part1First == null) part1First = sw.elapsed;
        last = done;
        est.addProgress(done, grand);
        if (done == 1992294400) est.pause();
      },
    );
    ticker.cancel();
    texts.forEach(print);
    print('part-000 bytes all downloaded at $part0Full; first byte of part-001 at $part1First; '
        'silent gap ${part1First! - part0Full!}; total ${sw.elapsed}; last=$last');
    await server.close(force: true);
    await tmp.delete(recursive: true);
  }, timeout: const Timeout(Duration(minutes: 20)));
}
