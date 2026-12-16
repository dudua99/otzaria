import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;
import 'package:otzaria/core/app_paths.dart';
import 'package:path/path.dart' as p;
import 'package:seforim_library_updater/seforim_library_updater.dart';

import 'github_rate_limit.dart';

/// לקוח ה-releases של הספרייה שחוסך בקשות ל-GitHub בין בדיקה לבדיקה.
///
/// - רשימת ה-releases נשלפת עם `If-None-Match`; תשובת 304 אינה נספרת במכסת
///   ה-API (60 לשעה לכל IP, ומאחורי NetFree משתמשים רבים חולקים IP).
/// - מניפסט דלתא אינו משתנה כל עוד הנכס שלו לא הוחלף, ולכן נקרא מהמטמון
///   כשהמזהה, מועד העדכון, הגודל וה-digest של הנכס ברשימה זהים לשמורים.
///
/// כל הבקשות נשארות ישירות מול GitHub; כשל בקריאת המטמון או בכתיבתו רק
/// מחזיר לבקשה הרגילה.
class CachedLibraryReleaseClient extends GithubLibraryReleaseClient {
  factory CachedLibraryReleaseClient({
    http.Client? httpClient,
    Future<String> Function()? cacheDirectory,
  }) => CachedLibraryReleaseClient._(
    httpClient ?? GithubRateLimitAwareClient(),
    ownsClient: httpClient == null,
    cacheDirectory: cacheDirectory ?? _defaultCacheDirectory,
  );

  CachedLibraryReleaseClient._(
    http.Client client, {
    required bool ownsClient,
    required this._cacheDirectory,
  }) : _http = client,
       _ownsHttp = ownsClient,
       super(httpClient: client);

  final http.Client _http;
  final bool _ownsHttp;
  final Future<String> Function() _cacheDirectory;

  static const int _perPage = 100;
  static const int _maxPages = 20;

  /// מפתח הנכס לפי כתובת ההורדה, מהרשימה האחרונה שנשלפה.
  final Map<String, String> _assetKeys = {};

  static Future<String> _defaultCacheDirectory() async =>
      p.join(await AppPaths.getDataRootPath(), 'library_release_cache');

  @override
  Future<List<LibraryRelease>> fetchReleases() async {
    final messages = LibraryUpdaterMessages.current;
    final pagesFile = File(p.join(await _cacheDirectory(), 'releases.json'));
    final pages = await _readJsonMap(pagesFile) ?? <String, dynamic>{};
    final all = <LibraryRelease>[];
    for (var page = 1; page <= _maxPages; page++) {
      final url = Uri.parse(
        'https://api.github.com/repos/$owner/$repository/releases'
        '?per_page=$_perPage&page=$page',
      );
      final cached = pages[url.toString()];
      final etag = cached is Map ? cached['etag'] as String? : null;
      final response = await _http
          .get(
            url,
            headers: {
              'Accept': 'application/vnd.github+json',
              'X-GitHub-Api-Version': '2022-11-28',
              'User-Agent': userAgent,
              'If-None-Match': ?etag,
            },
          )
          .timeout(timeout);
      final String body;
      if (response.statusCode == 304 && cached is Map) {
        body = cached['body'] as String;
      } else if (response.statusCode == 200) {
        body = utf8.decode(response.bodyBytes);
        final newEtag = response.headers['etag'];
        pages[url.toString()] = newEtag == null
            ? null
            : {'etag': newEtag, 'body': body};
      } else {
        throw LibraryHttpException.fromResponse(
          response,
          uri: url,
          message: messages.releasesRequestFailed(response.statusCode),
        );
      }
      final decoded = jsonDecode(body);
      if (decoded is! List) {
        throw FormatException(messages.releasesResponseNotList);
      }
      all.addAll(
        decoded.whereType<Map<String, dynamic>>().map(LibraryRelease.fromJson),
      );
      if (decoded.length < _perPage) break;
    }
    pages.removeWhere((_, value) => value == null);
    await _writeJson(pagesFile, pages);
    _assetKeys
      ..clear()
      ..addAll({
        for (final release in all)
          for (final asset in release.assets) asset.downloadUrl: ?_keyOf(asset),
      });
    return all;
  }

  @override
  Future<DeltaManifest> fetchManifest(String url) async {
    final key = _assetKeys[url];
    final file = File(
      p.join(
        await _cacheDirectory(),
        'manifests',
        '${sha1.convert(utf8.encode(url))}.json',
      ),
    );
    if (key != null) {
      final cached = await _readJsonMap(file);
      if (cached != null && cached['key'] == key) {
        try {
          return DeltaManifest.fromJson(
            cached['manifest'] as Map<String, dynamic>,
          );
        } catch (_) {}
      }
    }
    final messages = LibraryUpdaterMessages.current;
    final response = await _http
        .get(
          Uri.parse(url),
          headers: {'Accept': 'application/json', 'User-Agent': userAgent},
        )
        .timeout(timeout);
    if (response.statusCode != 200) {
      throw LibraryHttpException.fromResponse(
        response,
        uri: Uri.parse(url),
        message: messages.manifestDownloadFailed(url, response.statusCode),
      );
    }
    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! Map<String, dynamic>) {
      throw FormatException(messages.manifestNotJsonObject(url));
    }
    final manifest = DeltaManifest.fromJson(decoded);
    if (key != null) await _writeJson(file, {'key': key, 'manifest': decoded});
    return manifest;
  }

  @override
  void dispose() {
    if (_ownsHttp) _http.close();
  }

  /// נכס בלי מזהה ובלי מועד עדכון אינו נשמר: אין דרך לדעת שלא הוחלף.
  static String? _keyOf(ReleaseAsset asset) {
    if (asset.id == null && asset.updatedAt == null) return null;
    return '${asset.id}|${asset.updatedAt}|${asset.size}|${asset.digest}';
  }

  static Future<Map<String, dynamic>?> _readJsonMap(File file) async {
    try {
      final decoded = jsonDecode(await file.readAsString());
      return decoded is Map<String, dynamic> ? decoded : null;
    } catch (_) {
      return null;
    }
  }

  /// כותב לקובץ זמני ומחליף, כדי שכיבוי באמצע לא ישאיר קובץ קטוע.
  static Future<void> _writeJson(File file, Map<String, dynamic> json) async {
    try {
      await file.parent.create(recursive: true);
      final temp = File('${file.path}.tmp');
      await temp.writeAsString(jsonEncode(json), flush: true);
      await temp.rename(file.path);
    } catch (_) {}
  }
}
