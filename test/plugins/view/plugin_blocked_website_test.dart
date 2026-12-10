import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/messages/plugin_messages.dart';
import 'package:otzaria/plugins/models/installed_plugin.dart';
import 'package:otzaria/plugins/models/plugin_manifest.dart';
import 'package:otzaria/plugins/repository/plugin_registry_repository.dart';
import 'package:otzaria/plugins/view/plugin_webview_host.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';

import '../../helpers/memory_settings_cache.dart';

/// כל ההרשאות מוענקות: מה שמכריע הוא המניפסט.
class _GrantAllRegistry extends Fake implements PluginRegistryRepository {
  @override
  Future<bool?> getPermission(String pluginId, String permission) async => true;
}

class _HostWidget extends StatefulWidget {
  const _HostWidget({this.allowlist = const []});

  final List<String> allowlist;

  @override
  State<_HostWidget> createState() => _Host();
}

class _Host extends State<_HostWidget> with PluginWebViewHost {
  @override
  late final plugin = InstalledPlugin(
    pluginId: 'test.plugin',
    name: 'Test',
    version: '1.0.0',
    installPath: '/',
    entrypointPath: '/index.html',
    enabled: true,
    pinned: false,
    manifest: PluginManifest(
      schemaVersion: 1,
      id: 'test.plugin',
      name: 'Test',
      version: '1.0.0',
      description: '',
      author: '',
      homepage: '',
      entrypoint: 'index.html',
      minAppVersion: '0.9.98',
      sdkVersion: '1.x',
      permissions: const [],
      networkEnabled: widget.allowlist.isNotEmpty,
      networkAllowlist: widget.allowlist,
      toolTabTitle: 'Test',
      toolTabOrder: 1,
      defaultPinned: false,
      publishedDataTypes: const [],
    ),
    installedAt: DateTime(2026),
    updatedAt: DateTime(2026),
  );

  @override
  String get instanceId => 'test';

  @override
  String get logTag => 'Plugin';

  @override
  BuildContext? get dialogContext => null;

  @override
  Widget build(BuildContext context) => const SizedBox();
}

final _github = WebUri('https://github.com/Otzaria/otzaria');

Future<_Host> _pumpHost(
  WidgetTester tester, {
  List<String> allowlist = const [],
}) async {
  await tester.pumpWidget(_HostWidget(allowlist: allowlist));
  return tester.state<_Host>(find.byType(_HostWidget))
    ..pluginRegistryRepository = _GrantAllRegistry();
}

NavigationAction _navigation(WebUri url, {required bool mainFrame}) =>
    NavigationAction(
      request: URLRequest(url: url),
      isForMainFrame: mainFrame,
    );

void main() {
  setUpAll(() => Settings.init(cacheProvider: MemorySettingsCache()));

  group('בקשה לאתר שהתוסף לא רשאי לפתוח', () {
    testWidgets('מסמך ראשי: 403 עם הודעה של אוצריא ולא 403 ריק', (
      tester,
    ) async {
      final host = await _pumpHost(tester);
      final response = await tester.runAsync(
        () => host.interceptPluginRequest(
          WebResourceRequest(url: _github, isForMainFrame: true),
        ),
      );
      expect(response?.statusCode, 403);
      final html = utf8.decode(response!.data!);
      expect(html, contains(PluginMessages.websiteBlocked('github.com')));
      expect(html, contains('dir="rtl"'));
    });

    testWidgets('בלי מידע על המסגרת (Windows): גם אז ההודעה', (tester) async {
      final host = await _pumpHost(tester);
      final response = await tester.runAsync(
        () => host.interceptPluginRequest(WebResourceRequest(url: _github)),
      );
      expect(response?.statusCode, 403);
      expect(response!.data, isNotEmpty);
    });

    testWidgets('בקשת משנה: 403 ריק כמו קודם', (tester) async {
      final host = await _pumpHost(tester);
      final response = await tester.runAsync(
        () => host.interceptPluginRequest(
          WebResourceRequest(url: _github, isForMainFrame: false),
        ),
      );
      expect(response?.statusCode, 403);
      expect(response!.data, isNull);
    });

    testWidgets('ניווט ראשי (גם target=_blank, שנטען באותו WebView) מבוטל '
        'ומודיע', (tester) async {
      final host = await _pumpHost(tester);
      final blocked = <Uri>[];
      final policy = await tester.runAsync(
        () => host.pluginNavigationPolicy(
          _navigation(_github, mainFrame: true),
          onBlockedWebsite: blocked.add,
        ),
      );
      expect(policy, NavigationActionPolicy.CANCEL);
      expect(blocked, [_github]);
    });

    testWidgets('ניווט של iframe מבוטל בשקט', (tester) async {
      final host = await _pumpHost(tester);
      final blocked = <Uri>[];
      final policy = await tester.runAsync(
        () => host.pluginNavigationPolicy(
          _navigation(_github, mainFrame: false),
          onBlockedWebsite: blocked.add,
        ),
      );
      expect(policy, NavigationActionPolicy.CANCEL);
      expect(blocked, isEmpty);
    });
  });

  testWidgets('אתר מותר לתוסף: הבקשה והניווט כמו קודם', (tester) async {
    const local = 'http://127.0.0.1:11434';
    final host = await _pumpHost(tester, allowlist: const [local]);
    final uri = WebUri('$local/api');
    final blocked = <Uri>[];
    final (response, policy) = (await tester.runAsync(
      () async => (
        await host.interceptPluginRequest(
          WebResourceRequest(url: uri, isForMainFrame: true),
        ),
        await host.pluginNavigationPolicy(
          _navigation(uri, mainFrame: true),
          onBlockedWebsite: blocked.add,
        ),
      ),
    ))!;
    expect(response, isNull);
    expect(policy, NavigationActionPolicy.ALLOW);
    expect(blocked, isEmpty);
  });

  test('לשונית התוסף מציגה את ההודעה בניווט חסום', () {
    final source = File(
      'lib/plugins/view/plugin_tab_page.dart',
    ).readAsStringSync();
    expect(
      source,
      contains('UiSnack.show(PluginMessages.websiteBlocked(uri.host))'),
    );
  });
}
