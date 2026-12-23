// Temporary render for the PR pictures of #414 — not committed.
import 'dart:io';

import 'package:custom_apps_manager/custom_apps_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:launcher_app/src/controllers/custom_apps_controller.dart';
import 'package:launcher_app/src/screens/custom_apps/custom_app_detail_view.dart';
import 'package:launcher_app/src/screens/custom_apps/custom_apps_screen.dart';
import 'package:otzaria_downloads/otzaria_downloads.dart'
    show GithubRateLimitException;
import 'package:otzaria_l10n/otzaria_l10n.dart';
import 'package:path/path.dart' as p;

import 'package:launcher_app/src/widgets/ui_snack.dart' show navigatorKey;

import 'test_harness.dart';

class _RateLimited extends CustomAppsManager {
  _RateLimited(String root)
      : super(resolveMirrorDir: () async => root, readVersion: (_) => null);
  @override
  Future<GithubRelease?> peekLatestOnline(AppDescriptor descriptor,
      {bool Function()? isCancelled}) async {
    throw GithubRateLimitException(
      uri: Uri.parse('https://api.github.com/repos/x/y/releases'),
      statusCode: 403,
      retryAfter: const Duration(minutes: 29),
    );
  }
}

Future<void> _fonts() async {
  Future<ByteData> f(String path) async =>
      ByteData.sublistView(await File(path).readAsBytes());
  final ui = FontLoader('Segoe UI')
    ..addFont(f('/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf'))
    ..addFont(f('/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf'));
  await ui.load();
  for (final name in ['Regular', 'Filled']) {
    await (FontLoader('packages/fluentui_system_icons/FluentSystemIcons-$name')
          ..addFont(rootBundle.load(
              'packages/fluentui_system_icons/fonts/FluentSystemIcons-$name.ttf')))
        .load();
  }
}

void main() {
  final tag = Platform.environment['SHOT_TAG'] ?? 'x';
  testWidgets('render', (tester) async {
    late CustomAppsController c;
    await tester.runAsync(() async {
      await _fonts();
      final dir = await Directory.systemTemp.createTemp('shots414');
      final root = p.join(dir.path, 'mirror');
      final src = File(p.join(dir.path, 'App-Setup.exe'))..writeAsStringSync('x');
      c = CustomAppsController(mirrorRootDir: root, manager: _RateLimited(root));
      for (final (id, name) in [('a', 'תוכנה לדוגמה'), ('b', 'עוד תוכנה')]) {
        await c.add(AppDescriptor(
          id: id,
          name: name,
          sourceKind: AppSourceKind.github,
          github: const GithubSource(
              owner: 'someone', repo: 'their-app', assetPattern: r'^App.*$'),
          detect: const AppDetectRules(),
        ));
        await c.attachInstaller(id, sourcePath: src.path, version: '1.4.2');
      }
      await c.load();
    });
    addTearDown(c.dispose);
    final nav = navigatorKey;
    final t = AppL10n.strings.customApps;

    useViewSize(tester, const Size(1100, 700));
    await tester.pumpWidget(wrap(CustomAppsScreen(controller: c), navigatorKey: nav));
    await tester.pump();
    await tester.tap(find.text(t.checkAllOnlineButton));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    // ignore: avoid_print
    print('SNACK gh=${find.textContaining('גיטהאב').evaluate().length} '
        'net=${find.textContaining('כנראה').evaluate().length} '
        'checking=${c.isCheckingAll} unavailable=${c.onlineUnavailable}');
    await expectLater(find.byType(MaterialApp),
        matchesGoldenFile('shots/414-$tag-check-all.png'));
    await tester.pump(const Duration(seconds: 6));

    await tester.pumpWidget(wrap(
        CustomAppDetailView(
          controller: c,
          app: c.apps.first,
          readOnly: false,
          onInstall: () {},
          onLaunch: () {},
          onDownload: () {},
          onPickLocation: () {},
          onCategorySelected: (_) {},
        ),
        navigatorKey: nav));
    await tester.pump();
    await tester.tap(find.text(t.checkOnlineButton));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await expectLater(find.byType(MaterialApp),
        matchesGoldenFile('shots/414-$tag-detail.png'));
    await tester.pump(const Duration(seconds: 6));
  });
}
