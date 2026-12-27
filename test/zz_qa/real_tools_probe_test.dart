import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/plugins/services/plugin_protocol_registration_service.dart';
import 'package:path/path.dart' as p;

void main() {
  test('real tools', () async {
    final home = Platform.environment['HOME']!;
    expect(home, contains('qahome'));
    final log = <String>[];
    final s = PluginProtocolRegistrationService(
      runCommand: (e, a) async {
        log.add([e, ...a].join(' '));
        return Process.run(e, a, runInShell: true);
      },
    );
    Future<Duration> run(String label) async {
      log.clear();
      final sw = Stopwatch()..start();
      await s.ensureRegistered();
      sw.stop();
      // ignore: avoid_print
      print('$label ${sw.elapsedMilliseconds} ms: ${log.length} procs ${log.where((c) => !c.startsWith('which')).toList()}');
      return sw.elapsed;
    }
    final list = File(p.join(home, '.config', 'mimeapps.list'));
    final cache = File(p.join(home, '.local/share/applications/mimeinfo.cache'));
    await run('first');
    // ignore: avoid_print
    print('mimeapps.list:\n${list.readAsStringSync()}');
    // ignore: avoid_print
    print('cache has otzaria: ${cache.readAsStringSync().contains('otzaria.desktop')}');
    expect(PluginProtocolRegistrationService.isDefaultLinuxHandlerIn(list.readAsStringSync()), isTrue);
    await run('second');
    expect(log, isEmpty);
    await run('third');
    expect(log, isEmpty);
    final r = Process.runSync('xdg-mime', ['default', 'other.desktop', 'x-scheme-handler/otzaria']);
    // ignore: avoid_print
    print('other: ${r.exitCode} ${list.readAsStringSync()}');
    await run('after other default');
    // ignore: avoid_print
    print('query: ${Process.runSync('xdg-mime', ['query', 'default', 'x-scheme-handler/otzaria']).stdout}');
    expect(PluginProtocolRegistrationService.isDefaultLinuxHandlerIn(list.readAsStringSync()), isTrue);
    await run('again');
    expect(log, isEmpty);
    cache.deleteSync();
    await run('cache deleted');
    expect(cache.existsSync(), isTrue);
    list.deleteSync();
    await run('mimeapps deleted');
    await run('again2');
    expect(log, isEmpty);
  });
}
