import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:otzaria/library_update/services/cached_library_release_client.dart';
import 'package:otzaria/library_update/services/github_rate_limit.dart';
import 'package:seforim_library_updater/seforim_library_updater.dart';

/// GitHub מדומה: releases של ספרייה עם מניפסט דלתא בכל אחד, וסופר בקשות.
class _FakeGithub {
  _FakeGithub({required this.releaseCount});

  final int releaseCount;
  final requests = <http.Request>[];

  /// מועד העדכון של נכס המניפסט לפי גרסת היעד — שינוי מדמה נכס שהוחלף.
  final updatedAt = <int, String>{};

  int get apiCalls =>
      requests.where((r) => r.url.host == 'api.github.com').length;
  int get manifestCalls =>
      requests.where((r) => r.url.path.endsWith('.manifest.json')).length;

  String _manifestUrl(int to) =>
      'https://github.com/Otzaria/SeforimLibrary/releases/download/'
      'v$to/patch-v${to - 1}-v$to.db.zst.manifest.json';

  List<Map<String, Object>> get _releases => [
    for (var to = releaseCount + 1; to >= 2; to--)
      {
        'tag_name': 'v$to',
        'prerelease': false,
        'draft': false,
        'assets': [
          {
            'id': to * 10,
            'name': 'patch-v${to - 1}-v$to.db.zst.manifest.json',
            'browser_download_url': _manifestUrl(to),
            'size': 300,
            'updated_at': updatedAt[to] ?? '2026-01-01T00:00:00Z',
          },
          {
            'id': to * 10 + 1,
            'name': 'patch-v${to - 1}-v$to.db.zst',
            'browser_download_url':
                'https://github.com/Otzaria/SeforimLibrary/releases/download/'
                'v$to/patch-v${to - 1}-v$to.db.zst',
            'size': 1000,
            'updated_at': '2026-01-01T00:00:00Z',
          },
        ],
      },
  ];

  String _page(int page) =>
      jsonEncode(_releases.skip((page - 1) * 100).take(100).toList());

  String _etag(String body) => 'W/"${sha(body)}"';

  static String sha(String s) => s.hashCode.toRadixString(16);

  Map<String, dynamic> _manifest(int to) => {
    'fromVersion': to - 1,
    'toVersion': to,
    'fromSchemaVersion': 3,
    'toSchemaVersion': 3,
    'fromContentHash': 'h${to - 1}',
    'toContentHash': 'h$to',
    'patchFiles': [
      {
        'file': 'patch-v${to - 1}-v$to.db.zst',
        'compression': 'zstd',
        'sha256': 'a',
        'size': 1000,
        'uncompressedSha256': 'b',
        'uncompressedSize': 2000,
      },
    ],
  };

  http.Client client() => MockClient((request) async {
    requests.add(request);
    final url = request.url;
    if (url.host == 'api.github.com') {
      final body = _page(int.parse(url.queryParameters['page']!));
      final etag = _etag(body);
      if (request.headers['If-None-Match'] == etag) {
        return http.Response('', 304, headers: {'etag': etag});
      }
      return http.Response(
        body,
        200,
        headers: {'etag': etag, 'content-type': 'application/json'},
      );
    }
    final match = RegExp(r'patch-v\d+-v(\d+)\.db\.zst\.manifest\.json$')
        .firstMatch(url.path);
    if (match != null) {
      return http.Response(
        jsonEncode(_manifest(int.parse(match.group(1)!))),
        200,
      );
    }
    return http.Response('not found', 404);
  });
}

void main() {
  late Directory temp;

  setUp(() async {
    temp = await Directory.systemTemp.createTemp('libupd_cache_test');
  });

  tearDown(() async {
    await temp.delete(recursive: true);
  });

  /// ריצת בדיקה אחת כמו בכפתור "עדכן ספרייה": לקוח חדש, אותה תיקיית מטמון.
  Future<LibraryDiscoveryResult> check(_FakeGithub github) {
    final client = CachedLibraryReleaseClient(
      httpClient: GithubRateLimitAwareClient(github.client()),
      cacheDirectory: () async => temp.path,
    );
    return LibraryUpdateDiscovery(
      client: client,
    ).discover(allowPrerelease: false);
  }

  test(
    'בדיקה חוזרת בלי releases חדשים: בקשת API מותנית אחת ואפס מניפסטים',
    () async {
      final github = _FakeGithub(releaseCount: 40);

      final first = await check(github);
      expect(first.edges, hasLength(40));
      expect(github.apiCalls, 1);
      expect(github.manifestCalls, 40);

      github.requests.clear();
      final second = await check(github);
      expect(second.latestVersion, first.latestVersion);
      expect(
        second.edges.map((e) => e.manifest).toList(),
        first.edges.map((e) => e.manifest).toList(),
      );
      expect(github.requests, hasLength(1));
      expect(github.requests.single.headers['If-None-Match'], isNotNull);
      expect(github.manifestCalls, 0);
    },
  );

  test('יותר מעמוד אחד: כל עמוד נבדק בבקשה מותנית', () async {
    final github = _FakeGithub(releaseCount: 150);
    await check(github);
    expect(github.apiCalls, 2);
    expect(github.manifestCalls, 150);

    github.requests.clear();
    final result = await check(github);
    expect(result.edges, hasLength(150));
    expect(github.requests, hasLength(2));
    expect(
      github.requests.map((r) => r.headers['If-None-Match']),
      everyElement(isNotNull),
    );
  });

  test('release חדש: רק המניפסט החדש יורד', () async {
    await check(_FakeGithub(releaseCount: 40));

    final github = _FakeGithub(releaseCount: 41);
    final result = await check(github);
    expect(result.latestVersion, 42);
    expect(github.apiCalls, 1);
    expect(github.manifestCalls, 1);
    expect(
      github.requests.last.url.path,
      endsWith('patch-v41-v42.db.zst.manifest.json'),
    );
  });

  test('נכס מניפסט שהוחלף (updated_at אחר) יורד מחדש', () async {
    final github = _FakeGithub(releaseCount: 5);
    await check(github);

    github.updatedAt[3] = '2026-02-02T00:00:00Z';
    github.requests.clear();
    await check(github);
    expect(github.manifestCalls, 1);
    expect(
      github.requests.last.url.path,
      endsWith('patch-v2-v3.db.zst.manifest.json'),
    );
  });

  test('מטמון פגום אינו מכשיל: חוזרים לבקשות הרגילות', () async {
    final github = _FakeGithub(releaseCount: 3);
    await check(github);
    for (final file in temp.listSync(recursive: true).whereType<File>()) {
      file.writeAsStringSync('{not json');
    }

    github.requests.clear();
    final result = await check(github);
    expect(result.edges, hasLength(3));
    expect(github.requests.first.headers['If-None-Match'], isNull);
    expect(github.manifestCalls, 3);
  });

  test(
    'הגבלת קצב (403, remaining=0) מגיעה כ-GithubRateLimitException',
    () async {
      final limited = MockClient(
        (_) async => http.Response(
          '{"message":"API rate limit exceeded"}',
          403,
          headers: {
            'x-ratelimit-remaining': '0',
            'x-ratelimit-reset': '2000000000',
          },
        ),
      );
      final client = CachedLibraryReleaseClient(
        httpClient: GithubRateLimitAwareClient(limited),
        cacheDirectory: () async => temp.path,
      );
      await expectLater(
        client.fetchReleases(),
        throwsA(isA<GithubRateLimitException>()),
      );
    },
  );
}
