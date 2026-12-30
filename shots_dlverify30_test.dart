// Local-only helper for the dlverify30 screenshots (never committed).
// Run: flutter test integration_test/shots_dlverify30_test.dart -d linux
//   --dart-define=SHOTS_DIR=<dir> --dart-define=SRV_PORT=<port>
// Every https request to the GitHub hosts is sent to a local HTTP server
// (/tmp/w/server.py) that serves a release with a split DB (part-000 =
// 1,992,294,400 bytes, the real size); other hosts are untouched.
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _port = int.fromEnvironment('SRV_PORT');
const _hosts = {
  'api.github.com',
  'github.com',
  'objects.githubusercontent.com',
  'release-assets.githubusercontent.com',
  'raw.githubusercontent.com',
};
final _redirected = <String>[];

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Uri _rewrite(Uri u) {
  if (!_hosts.contains(u.host)) return u;
  final r = Uri(
    scheme: 'http',
    host: '127.0.0.1',
    port: _port,
    path: '/${u.host}${u.path}',
    query: u.hasQuery ? u.query : null,
  );
  if (_redirected.length < 200) _redirected.add('${u.host}${u.path}');
  return r;
}

class _Client implements HttpClient {
  _Client(this._in);
  final HttpClient _in;
  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) =>
      _in.openUrl(method, _rewrite(url));
  @override
  Future<HttpClientRequest> getUrl(Uri url) => openUrl('GET', url);
  @override
  Future<HttpClientRequest> headUrl(Uri url) => openUrl('HEAD', url);
  @override
  Future<HttpClientRequest> postUrl(Uri url) => openUrl('POST', url);
  @override
  void close({bool force = false}) => _in.close(force: force);
  @override
  bool get autoUncompress => _in.autoUncompress;
  @override
  set autoUncompress(bool v) => _in.autoUncompress = v;
  @override
  Duration? get connectionTimeout => _in.connectionTimeout;
  @override
  set connectionTimeout(Duration? v) => _in.connectionTimeout = v;
  @override
  Duration get idleTimeout => _in.idleTimeout;
  @override
  set idleTimeout(Duration v) => _in.idleTimeout = v;
  @override
  int? get maxConnectionsPerHost => _in.maxConnectionsPerHost;
  @override
  set maxConnectionsPerHost(int? v) => _in.maxConnectionsPerHost = v;
  @override
  String? get userAgent => _in.userAgent;
  @override
  set userAgent(String? v) => _in.userAgent = v;
  @override
  set findProxy(String Function(Uri url)? f) => _in.findProxy = f;
  @override
  set badCertificateCallback(
    bool Function(X509Certificate cert, String host, int port)? cb,
  ) => _in.badCertificateCallback = cb;
  @override
  set connectionFactory(
    Future<ConnectionTask<Socket>> Function(
      Uri url,
      String? proxyHost,
      int? proxyPort,
    )? f,
  ) => _in.connectionFactory = f;
  @override
  dynamic noSuchMethod(Invocation i) {
    _note('UNHANDLED HttpClient member ${i.memberName}');
    return super.noSuchMethod(i);
  }
}

class _Overrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) =>
      _Client(super.createHttpClient(context));
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 200));
  }
}

String _texts(Finder scope) {
  final out = <String>[];
  for (final e in find
      .descendant(of: scope, matching: find.byType(Text))
      .evaluate()) {
    final t = (e.widget as Text).data ??
        (e.widget as Text).textSpan?.toPlainText() ??
        '';
    if (t.trim().isNotEmpty) out.add(t.replaceAll('\n', ' / '));
  }
  return out.join(' | ');
}

double? _bar() {
  final bars = find.byType(LinearProgressIndicator).evaluate().toList();
  if (bars.isEmpty) return -1;
  return (bars.first.widget as LinearProgressIndicator).value;
}

String _status() {
  final dialog = find.byType(Dialog);
  final scope = dialog.evaluate().isNotEmpty ? dialog.first : find.byType(App);
  return 'bar=${_bar()?.toStringAsFixed(4)} texts=[${_texts(scope)}]';
}

Future<void> _shot(WidgetTester tester, String name) async {
  final size = await windowManager.getSize();
  _note('pre-shot $name ${_status()}');
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 30),
  );
  await tester.pump();
  _note('post-shot $name ${_status()}');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  testWidgets('library download: verification of part-000', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    HttpOverrides.global = _Overrides();
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 6));
    for (final l in ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות']) {
      _note('rail "$l" = ${find.text(l).evaluate().length}');
    }
    _note('start ${_texts(find.byType(App))}');
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('tour skipped; skip left=${skip.evaluate().length}');
    }
    final open = find.text('בחר מיקום או הורד ספרייה');
    await _waitUntil(tester, () => open.evaluate().isNotEmpty);
    await tester.tap(open.first);
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('dialog ${_status()}');
    await _shot(tester, 'setup');
    final ok = find.text('אישור');
    await _waitUntil(tester, () => ok.evaluate().isNotEmpty);
    await tester.tap(ok.last);
    await tester.pump();

    // Timeline: one line per second, and one per change of the texts.
    const p0 = 1992294400;
    final grand = p0 + 60000000 + 6000000 + 3000000;
    final boundary = p0 / grand;
    final sw = Stopwatch()..start();
    var last = '';
    var lastLog = -1;
    Duration? t0, t1;
    var shotDownloading = false;
    final verifyShots = <int>[3, 10, 18];
    var nextVerify = 0;
    while (sw.elapsed < const Duration(minutes: 8)) {
      await tester.pump(const Duration(milliseconds: 100));
      final s = _status();
      final sec = sw.elapsed.inSeconds;
      if (s != last || sec != lastLog) {
        if (s != last || sec % 2 == 0) {
          _note('t=${(sw.elapsedMilliseconds / 1000).toStringAsFixed(1)} $s');
        }
        last = s;
        lastLog = sec;
      }
      final v = _bar() ?? 0;
      if (!shotDownloading && v > 0.45 && v < boundary - 0.05) {
        shotDownloading = true;
        await _shot(tester, 'downloading');
      }
      if (t0 == null && v >= boundary - 0.0002) {
        t0 = sw.elapsed;
        _note('part-000 all bytes at t=${t0.inMilliseconds / 1000}');
      }
      if (t0 != null && t1 == null && v > boundary + 0.0002) {
        t1 = sw.elapsed;
        _note('first part-001 progress at t=${t1.inMilliseconds / 1000} '
            '(gap ${(t1 - t0).inMilliseconds / 1000} s)');
      }
      if (t0 != null &&
          t1 == null &&
          nextVerify < verifyShots.length &&
          sw.elapsed - t0 >= Duration(seconds: verifyShots[nextVerify])) {
        await _shot(tester, 'verify_${verifyShots[nextVerify]}s');
        nextVerify++;
      }
      if (t1 != null && sw.elapsed - t1 > const Duration(seconds: 20)) break;
      if (find.textContaining('שגיאה').evaluate().isNotEmpty &&
          t1 != null) {
        break;
      }
    }
    _note('end ${_status()}');
    _note('redirected (first ${_redirected.length}): ${_redirected.toSet()}');
    File('$_dir/finished.txt').writeAsStringSync('x');
    _note('finished');
    exit(0);
  });
}
