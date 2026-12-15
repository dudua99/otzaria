DONE

# 7022dq — real-app shots

Environment: Ubuntu 24.04 native x86_64, Flutter 3.50.1, WPE 2.48.7 SDK (+lunar libicu72/libavif15/libdav1d6, libjpeg.so.62 from libjpeg-turbo 2.1.5 WITH_SIMD=OFF), Xvfb 1920x1080 + openbox, he_IL.UTF-8, RUST_BACKTRACE unset, window 1280x800, library v43-20261212161059 (no index; indexing toast present in BEFORE sending shots only).
BEFORE = upstream/dev 8e7cad385; AFTER = 986b4a09f 75fa2ffb0 9393ab2b5 48b36e867 bfe26ec2f cherry-picked onto it (local 06fd360e0).
Report endpoint: in-process HttpServer on 127.0.0.1 (AppReportService(client: redirecting client)); the request is held until the test releases it. Nothing sent to otzaria.org.

## PNGs (qa-shots/7022-real 472246dbc)
- after_closed_dark.png 1280x800 88366
- after_closed_light.png 1280x800 87207
- after_sending_dark.png 1280x800 81815
- after_sending_light.png 1280x800 81799
- after_snack_dark.png 1280x800 94832
- after_snack_light.png 1280x800 93861
- before_sending_dark.png 1280x800 90394
- before_sending_light.png 1280x800 90307
- compare_sending_dark.png 2560x800 108361
- compare_sending_light.png 2560x800 108618

## [SHOTS] BEFORE
```
[SHOTS] fake endpoint port=43433 phase=before
[SHOTS] paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
[SHOTS] nav labels: [ספרייה, חיפוש, הגדרות]
[SHOTS] fake endpoint got POST /api/app-reports #1
[SHOTS] light sending: dialogs=1 isSending=true neutral button text=[שמור טיוטה וצא זמנית] enabled=false enabled IconButtons in dialog=0
[SHOTS] sending_light indexing texts: [אינדוקס ספרים, התוכנה בתהליך אינדוקס]
[SHOTS] ready sending_light window=1280x800
[SHOTS] light before: dialog closed only after send; snack=[הדיווח נקלט ונפתח עבורו דיווח מספר 9001. תודה!]
[SHOTS] fake endpoint got POST /api/app-reports #2
[SHOTS] dark sending: dialogs=1 isSending=true neutral button text=[שמור טיוטה וצא זמנית] enabled=false enabled IconButtons in dialog=0
[SHOTS] sending_dark indexing texts: [אינדוקס ספרים, התוכנה בתהליך אינדוקס]
[SHOTS] ready sending_dark window=1280x800
[SHOTS] dark before: dialog closed only after send; snack=[הדיווח נקלט ונפתח עבורו דיווח מספר 9002. תודה!]
[SHOTS] requests received=2
[SHOTS] finished
12:54:46 watching /tmp/shots_before
12:57:23 captured sending_light wid=8388611 size=1280x800
12:57:33 captured sending_dark wid=8388611 size=1280x800
12:57:36 finished
```
## [SHOTS] AFTER
```
[SHOTS] fake endpoint port=38869 phase=after
[SHOTS] paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
[SHOTS] nav labels: [ספרייה, חיפוש, הגדרות]
[SHOTS] fake endpoint got POST /api/app-reports #1
[SHOTS] light sending: dialogs=1 isSending=true neutral button text=[סגור] enabled=true enabled IconButtons in dialog=1
[SHOTS] sending_light indexing texts: []
[SHOTS] ready sending_light window=1280x800
[SHOTS] light closed while sending: dialogs=0 bloc isSending=true snack=0
[SHOTS] closed_light indexing texts: []
[SHOTS] ready closed_light window=1280x800
[SHOTS] light after background send: dialogs=0 snack texts=[הדיווח נקלט ונפתח עבורו דיווח מספר 9001. תודה!] bloc closed=true
[SHOTS] snack_light indexing texts: []
[SHOTS] ready snack_light window=1280x800
[SHOTS] fake endpoint got POST /api/app-reports #2
[SHOTS] dark sending: dialogs=1 isSending=true neutral button text=[סגור] enabled=true enabled IconButtons in dialog=1
[SHOTS] sending_dark indexing texts: []
[SHOTS] ready sending_dark window=1280x800
[SHOTS] dark closed while sending: dialogs=0 bloc isSending=true snack=0
[SHOTS] closed_dark indexing texts: []
[SHOTS] ready closed_dark window=1280x800
[SHOTS] dark after background send: dialogs=0 snack texts=[הדיווח נקלט ונפתח עבורו דיווח מספר 9002. תודה!] bloc closed=true
[SHOTS] snack_dark indexing texts: []
[SHOTS] ready snack_dark window=1280x800
[SHOTS] requests received=2
[SHOTS] finished
12:57:46 watching /tmp/shots_after
12:59:27 captured sending_light wid=8388611 size=1280x800
12:59:29 captured closed_light wid=8388611 size=1280x800
12:59:30 captured snack_light wid=8388611 size=1280x800
12:59:39 captured sending_dark wid=8388611 size=1280x800
12:59:40 captured closed_dark wid=8388611 size=1280x800
12:59:42 captured snack_dark wid=8388611 size=1280x800
12:59:45 finished
```
## Test file (local only, integration_test/shots_7022_test.dart)
```dart
// Local-only helper for the #7022 screenshots (never committed).
// The report goes to a LOCAL fake endpoint (HttpServer on 127.0.0.1 inside this
// process); nothing is sent to otzaria.org.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/app_report/bloc/app_report_bloc.dart';
import 'package:otzaria/app_report/bloc/app_report_event.dart';
import 'package:otzaria/app_report/bloc/app_report_state.dart';
import 'package:otzaria/app_report/services/app_report_service.dart';
import 'package:otzaria/app_report/view/app_report_dialog.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/ui_snack.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria_report_contract/otzaria_report_contract.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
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

List<String> _texts(bool Function(String) f) => [
  for (final e in find.byType(Text).evaluate())
    if (f((e.widget as Text).data ?? '')) (e.widget as Text).data!,
];

Future<void> _shot(WidgetTester tester, String name, {bool settle = true}) async {
  if (settle) await _pumpFor(tester, const Duration(seconds: 2));
  final size = await windowManager.getSize();
  _note('$name indexing texts: ${_texts((t) => t.contains('אינדוקס'))}');
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

/// Sends every request of the service to the local fake endpoint.
class _LocalClient extends http.BaseClient {
  _LocalClient(this.port);
  final int port;
  final _inner = http.Client();
  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    final r = request as http.Request;
    final local = http.Request(
      r.method,
      Uri.parse('http://127.0.0.1:$port${r.url.path}'),
    )
      ..headers.addAll(r.headers)
      ..bodyBytes = r.bodyBytes;
    return _inner.send(local);
  }
}

// 1x1 PNG.
final _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8/x8AAwMCAO+ip1sAAAAASUVORK5CYII=',
);

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('report send in background (#7022)', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;

    // Local fake endpoint: holds every request until the test releases it.
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    var release = Completer<void>();
    var received = 0;
    var issue = 9000;
    server.listen((req) async {
      await req.drain<void>();
      received++;
      _note('fake endpoint got ${req.method} ${req.uri.path} #$received');
      await release.future;
      issue++;
      req.response
        ..statusCode = 200
        ..headers.contentType = ContentType.json
        ..write(jsonEncode({
          'issueNumber': issue,
          'issueUrl': 'http://127.0.0.1/fake/$issue',
        }));
      await req.response.close();
    });
    _note('fake endpoint port=${server.port} phase=$_phase');

    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<bool>(SettingsRepository.keyOfflineMode, false);
    final libPath = await AppPaths.getLibraryPath();
    _note('paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath !=
        '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    ctx.read<TabsBloc>().add(CloseAllTabs());
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('nav labels: ${[
      for (final l in ['ספרייה', 'Library', 'חיפוש', 'הגדרות', 'Settings'])
        if (find.text(l).evaluate().isNotEmpty) l,
    ]}');

    final service = AppReportService(client: _LocalClient(server.port));

    for (final dark in [false, true]) {
      final theme = dark ? 'dark' : 'light';
      ctx.read<SettingsBloc>().add(
        UpdateThemeMode(dark ? ThemeMode.dark : ThemeMode.light),
      );
      await _pumpFor(tester, const Duration(seconds: 2));
      release = Completer<void>();
      final before = received;
      AppReportBloc? bloc;
      final navCtx = navigatorKey.currentContext!;
      unawaited(
        showAppReportDialog(
          navCtx,
          createBloc: () => bloc = AppReportBloc(
            trigger: AppReportTrigger.manual,
            service: service,
          ),
        ),
      );
      final title = find.byKey(const ValueKey('app-report-title'));
      await _waitUntil(tester, () => title.evaluate().isNotEmpty);
      await _pumpFor(tester, const Duration(seconds: 1));
      await tester.enterText(title, 'החלון נתקע בזמן השליחה');
      await tester.enterText(
        find.byKey(const ValueKey('app-report-description')),
        'דיווח לדוגמה לצילום מסך (נקודת קצה מקומית).',
      );
      await tester.enterText(
        find.byKey(const ValueKey('app-report-email')),
        'shots@example.com',
      );
      bloc!.add(
        AppReportImagesChanged([
          AppReportImage(bytes: _png, fileName: 'shot.png', mimeType: 'image/png'),
        ]),
      );
      await _pumpFor(tester, const Duration(seconds: 1));
      final send = find.byKey(const ValueKey('app-report-send'));
      await tester.ensureVisible(send);
      await tester.tap(send);
      await _waitUntil(tester, () => received > before);
      await _pumpFor(tester, const Duration(milliseconds: 500));

      final closeBtn = find.byKey(const ValueKey('app-report-save-draft'));
      final closeTexts = [
        for (final e in find
            .descendant(of: closeBtn, matching: find.byType(Text))
            .evaluate())
          (e.widget as Text).data,
      ];
      final enabledIcons = find
          .descendant(
            of: find.byType(AppReportDialog),
            matching: find.byWidgetPredicate(
              (w) => w is IconButton && w.onPressed != null,
            ),
          )
          .evaluate()
          .length;
      final st = bloc!.state;
      _note(
        '$theme sending: dialogs=${find.byType(AppReportDialog).evaluate().length} '
        'isSending=${st is AppReportEditing && st.isSending} '
        'neutral button text=$closeTexts enabled=${(tester.widget(closeBtn) as dynamic).onPressed != null} '
        'enabled IconButtons in dialog=$enabledIcons',
      );
      await _shot(tester, 'sending_$theme', settle: false);

      if (_phase == 'after') {
        await tester.tap(closeBtn);
        await _pumpFor(tester, const Duration(seconds: 1));
        final s2 = bloc!.state;
        _note(
          '$theme closed while sending: dialogs=${find.byType(AppReportDialog).evaluate().length} '
          'bloc isSending=${s2 is AppReportEditing && s2.isSending} '
          'snack=${find.byType(SnackBar).evaluate().length}',
        );
        await _shot(tester, 'closed_$theme', settle: false);
        release.complete();
        await _waitUntil(
          tester,
          () => _texts((t) => t.contains('תודה')).isNotEmpty,
        );
        await _pumpFor(tester, const Duration(milliseconds: 600));
        _note(
          '$theme after background send: dialogs=${find.byType(AppReportDialog).evaluate().length} '
          'snack texts=${_texts((t) => t.contains('תודה'))} '
          'bloc closed=${bloc!.isClosed}',
        );
        await _shot(tester, 'snack_$theme', settle: false);
      } else {
        release.complete();
        await _waitUntil(
          tester,
          () => find.byType(AppReportDialog).evaluate().isEmpty,
        );
        _note(
          '$theme before: dialog closed only after send; snack=${_texts((t) => t.contains('תודה'))}',
        );
      }
      UiSnack.hide();
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    _note('requests received=$received');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await server.close(force: true);
    _note('finished');
  });
}
```
