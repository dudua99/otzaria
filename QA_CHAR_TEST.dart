// QA characterization (temporary, not committed): same output on dev and branch.
import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:otzaria/android_update/models/android_update.dart';
import 'package:otzaria/android_update/repository/android_release_repository.dart';
import 'package:otzaria/text_book/utils/reading_segments.dart';

import '../test_helpers/reading_toc.dart';
import '../android_update/support.dart';

void main() {
  test('segments fuzz', () {
    final rnd = Random(40401);
    final out = StringBuffer();
    var cases = 0;
    for (var round = 0; round < 1500; round++) {
      final n = 1 + rnd.nextInt(60);
      final lines = [
        for (var i = 0; i < n; i++)
          rnd.nextInt(9) == 0
              ? '<h2>h$i</h2>'
              : List.filled(1 + rnd.nextInt(30), 'ש').join(
                  rnd.nextBool() ? ' ' : '',
                ),
      ];
      final flags = rnd.nextInt(3) == 0
          ? [for (var i = 0; i < n; i++) rnd.nextInt(4) != 0]
          : null;
      final segs = buildReadingSegments(
        lines,
        continuous: rnd.nextInt(4) != 0,
        loadedLineFlags: flags,
      );
      final mode = rnd.nextInt(3); // 0 none, 1 measure all, 2 measure partial
      final seed = rnd.nextInt(1 << 30);
      MeasuredLineExtent? measure;
      if (mode != 0) {
        measure = (item, line) {
          final seg = segs[item];
          final off = seg.sourceLineIndices.indexOf(line);
          if (off < 0) return null;
          if (mode == 2 && (line * 7 + seed) % 5 == 0) return null;
          final c = seg.sourceLineIndices.length;
          final wobble = ((line * 13 + seed) % 7) / 100;
          final top = (off / c + wobble / c).clamp(0.0, 1.0);
          final bottom = ((off + 1) / c).clamp(top, 1.0);
          return (top: top, bottom: bottom);
        };
      }
      for (var v = 0; v < 8; v++) {
        final viewports = <ReadingSegmentViewport>[];
        final count = 1 + rnd.nextInt(4);
        for (var k = 0; k < count; k++) {
          final lead = rnd.nextDouble() * 4 - 2;
          final ext = [0.0, -0.5, double.infinity, 0.01, 0.3, 1, 2.5, 12][
              rnd.nextInt(8)];
          viewports.add(ReadingSegmentViewport(
            segmentIndex: rnd.nextInt(segs.length + 2) - 1,
            leadingEdge: lead,
            trailingEdge: lead + ext,
          ));
        }
        final remnantCut = rnd.nextDouble() * 0.6;
        final useRemnant = rnd.nextBool();
        Object result;
        try {
          result = sourceLineIndicesForSegmentViewports(
            segs,
            viewports,
            measure: measure,
            isLineRemnant: useRemnant
                ? (lead, trail) => trail <= remnantCut
                : null,
          );
        } catch (e) {
          result = 'E:${e.runtimeType}';
        }
        out.writeln('$round/$v $result');
        cases++;
      }
    }
    // ignore: avoid_print
    print('SEGMENTS cases=$cases sha=${sha256.convert(utf8.encode(out.toString()))}');
  });

  test('android latest fuzz', () async {
    final rnd = Random(4040);
    final out = StringBuffer();
    final hash = 'a' * 64;
    Object? pick(List<Object?> xs) =>
        rnd.nextInt(100) < 88 ? xs.first : xs[1 + rnd.nextInt(xs.length - 1)];
    for (var round = 0; round < 3000; round++) {
      Map<String, Object?> asset(String name) => {
            'name': name,
            'size': pick([4, 4, 4, 5, -1, '4', null]),
            'digest': pick(['sha256:$hash', 'sha256:${'c' * 64}', null, 7]),
            'browser_download_url': pick([
              'https://github.com/Otzaria/otzaria/releases/download/0.9.98.4/$name',
              'https://evil.example/$name',
              null,
            ]),
          };
      final names = [
        for (final nm in [
          'otzaria-android.apk',
          'app-release.apk',
          'otzaria-android.json',
        ])
          for (var i = 0; i < (rnd.nextInt(6) == 0 ? rnd.nextInt(3) : 1); i++) nm,
      ]..shuffle(rnd);
      final manifest = <String, Object?>{
        'schemaVersion': pick([1, 1, 1, 2, '1']),
        'applicationId': pick(['org.otzaria.otzaria', 'org.otzaria.otzaria', 'x']),
        'versionCode': pick([99804, 1, 0, '99804', 3000000000, 99999]),
        'versionName': pick(['0.9.98', null, 5]),
        'minSdk': pick([24, 99, '24']),
        'abis': pick([['arm64-v8a'], ['x86'], 'arm64-v8a', null]),
        'apk': pick([
          {'name': 'otzaria-android.apk', 'size': 4, 'sha256': hash},
          {'name': 'app-release.apk', 'size': 4, 'sha256': hash},
          {'name': 'otzaria-android.apk', 'size': 4, 'sha256': 'zz'},
          'x',
        ]),
        'signingCertificateSha256': pick([['b' * 64], ['B' * 64], [1], null]),
      }..removeWhere((k, v) => rnd.nextInt(25) == 0);
      final api = {
        'tag_name': pick(['0.9.98.4', 'v0.9.98.4', '0.9.90.1', 'bad', '0.9.99.9']),
        'draft': false,
        'prerelease': false,
        'assets': [for (final nm in names) asset(nm)],
      };
      Object r;
      try {
        final rel = await AndroidReleaseRepository(
          clientFactory: () => MockClient(
            (request) async => http.Response(
              jsonEncode(request.url.host == 'api.github.com' ? api : manifest),
              200,
              headers: {'content-type': 'application/json; charset=utf-8'},
            ),
          ),
        ).latest(directEnvironment);
        r = rel == null
            ? 'null'
            : [
                rel.tag,
                rel.displayVersion,
                rel.downloadUri,
                rel.size,
                rel.sha256,
                rel.versionCode,
                rel.applicationId,
                rel.signingCertificateSha256,
              ].join('|');
      } on AndroidUpdateException catch (e) {
        r = 'AUE:${e.failure}';
      } catch (e) {
        r = 'E:${e.runtimeType}';
      }
      out.writeln('$round $r');
    }
    final s = out.toString();
    final kinds = <String, int>{};
    for (final l in s.trim().split('\n')) {
      final k = l.split(' ')[1].split('|').first;
      kinds[k.startsWith('0.9') ? 'release' : k] =
          (kinds[k.startsWith('0.9') ? 'release' : k] ?? 0) + 1;
    }
    // ignore: avoid_print
    print('ANDROID sha=${sha256.convert(utf8.encode(s))} kinds=$kinds');
  });
}
