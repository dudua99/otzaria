import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/plugins/declarative/compiler/declarative_toolbar_template_compiler.dart';
import 'package:otzaria/plugins/declarative/models/declarative_program.dart';
import 'package:otzaria/plugins/models/plugin_search_dialog_item.dart';
import 'package:otzaria/plugins/services/plugin_file_server.dart';

final _out = <String>[];
void _log(String s) => _out.add('OUT|$s');

String _describeError(Object e) =>
    e is DeclarativeProgramException ? 'DPE(${e.code}):${e.message}'
    : e is PluginSearchDialogItemException ? 'PSDIE:${e.message}'
    : '${e.runtimeType}:$e';

void main() {
  tearDownAll(() {
    File(Platform.environment['PROBE_OUT']!).writeAsStringSync(_out.join('\n'));
  });

  test('search dialog item matrix', () {
    Map<String, dynamic> base() => {
      'id': 'x', 'type': 'checkbox', 'title': 'כותרת',
    };
    final variants = <String, Map<String, dynamic>>{
      'plain': base(),
      'unknown': base()..['zzz'] = 1,
      'unknown+badBool': base()..['zzz'] = 1..['persist'] = 'no',
      for (final f in ['defaultValue', 'persist', 'openPluginOnSubmit']) ...{
        '$f=str': base()..[f] = 'true',
        '$f=int': base()..[f] = 1,
        '$f=true': base()..[f] = true,
        '$f=false': base()..[f] = false,
        '$f=null': base()..[f] = null,
      },
      'two bad bools': base()..['defaultValue'] = 1..['persist'] = 2,
      'provider': base()..['resultsProvider'] = 'p',
      'provider+title': base()..['resultsProvider'] = 'p'..['resultsTitle'] = 'ת',
      'title no provider': base()..['resultsTitle'] = 'ת',
      'title empty': base()..['resultsProvider'] = 'p'..['resultsTitle'] = '',
      'title long': base()..['resultsProvider'] = 'p'..['resultsTitle'] = 'א' * 121,
      'title 120': base()..['resultsProvider'] = 'p'..['resultsTitle'] = 'א' * 120,
      'title int': base()..['resultsProvider'] = 'p'..['resultsTitle'] = 5,
      'title null': base()..['resultsProvider'] = 'p'..['resultsTitle'] = null,
      'action': base()..['openPluginOnSubmit'] = true..['resultsAction'] = 'פתח',
      'action no open': base()..['resultsAction'] = 'פתח',
      'action long': base()..['openPluginOnSubmit'] = true..['resultsAction'] = 'א' * 121,
      'icon': base()..['openPluginOnSubmit'] = true..['resultsAction'] = 'פתח'..['resultsActionIcon'] = 'search_24_regular',
      'icon no action': base()..['resultsActionIcon'] = 'i',
      'icon long': base()..['openPluginOnSubmit'] = true..['resultsAction'] = 'a'..['resultsActionIcon'] = 'i' * 129,
      'icon 128': base()..['openPluginOnSubmit'] = true..['resultsAction'] = 'a'..['resultsActionIcon'] = 'i' * 128,
      'icon ws': base()..['openPluginOnSubmit'] = true..['resultsAction'] = 'a'..['resultsActionIcon'] = '  ',
      'provider+open': base()..['resultsProvider'] = 'p'..['openPluginOnSubmit'] = true,
      'when ok': base()..['when'] = {'setting': {'key': 'darkMode', 'equals': true}},
      'when bad': base()..['when'] = 'x',
      'when badmap': base()..['when'] = {'nope': 1},
      'when null': base()..['when'] = null,
      'bad id': base()..['id'] = 'a b',
    };
    for (final e in variants.entries) {
      try {
        final p = PluginSearchDialogItem.fromPayload(e.value);
        _log('sdi ${e.key} => ok dv=${p.defaultValue} persist=${p.persist} open=${p.openPluginOnSubmit} prov=${p.resultsProvider} rt=${p.resultsTitle} ra=${p.resultsAction} rai=${p.resultsActionIcon} when=${p.when != null}');
      } catch (err) {
        _log('sdi ${e.key} => ${_describeError(err)}');
      }
    }
  });

  test('toolbar compiler matrix', () {
    const program = CompiledDeclarativeProgram(
      id: 'prog', version: 1, triggers: ['reader.activeBookChanged'],
      when: null, commands: [], outputs: {'out': null, 'list': null},
      requiredPermissions: {},
    );
    final compiler = DeclarativeToolbarTemplateCompiler(
      declaredPermissions: const {'reader.toolbar', 'reader.open'},
      programs: const {'prog': program},
    );
    Map<String, dynamic> button() => {
      'id': 'b', 'type': 'button', 'title': 'כפתור', 'icon': 'book_24_regular',
      'binding': {'program': 'prog', 'visibleOutput': 'out'},
      'action': {'type': 'reader.openBook', 'args': {'identity': {r'$output': 'out.identity'}}},
    };
    Map<String, dynamic> children() => {
      'itemsOutput': 'list', 'maxItems': 3,
      'itemTemplate': {'id': {r'$item': 'id'}, 'title': {r'$item': 'title'},
        'action': {'type': 'reader.openBook', 'args': {'identity': {r'$item': 'identity'}}}},
    };
    final variants = <String, Map<String, dynamic>>{
      'button': button(),
      'no type': button()..remove('type'),
      'bad type': button()..['type'] = 'x',
      'bad base title': button()..['title'] = 5,
      'bad base + bad binding': button()..['title'] = 5..['binding'] = 3,
      'binding missing': button()..remove('binding'),
      'binding not map': button()..['binding'] = 'x',
      'binding extra key': button()..['binding'] = {'program': 'prog', 'visibleOutput': 'out', 'z': 1},
      'binding unknown program': button()..['binding'] = {'program': 'nope', 'visibleOutput': 'out'},
      'binding program int': button()..['binding'] = {'program': 1, 'visibleOutput': 'out'},
      'binding bad output': button()..['binding'] = {'program': 'prog', 'visibleOutput': 'zz'},
      'binding bad + bad openPlugin': button()..['binding'] = {'program': 'nope', 'visibleOutput': 'out'}..['openPlugin'] = 'y',
      'openPlugin str': button()..['openPlugin'] = 'true',
      'openPlugin true +action': button()..['openPlugin'] = true,
      'openPlugin true': button()..remove('action')..['openPlugin'] = true,
      'openPlugin false': button()..['openPlugin'] = false,
      'openPlugin null': button()..['openPlugin'] = null,
      'openPlugin menu': button()..['type'] = 'menu'..remove('action')..['openPlugin'] = true..['childrenBinding'] = children(),
      'openPlugin false menu': button()..['type'] = 'menu'..remove('action')..['openPlugin'] = false..['childrenBinding'] = children(),
      'openPlugin split': button()..['type'] = 'split'..['openPlugin'] = true..['childrenBinding'] = children(),
      'openPlugin button childrenBinding': button()..remove('action')..['openPlugin'] = true..['childrenBinding'] = children(),
      'menu': button()..['type'] = 'menu'..remove('action')..['childrenBinding'] = children(),
      'menu with action': button()..['type'] = 'menu'..['childrenBinding'] = children(),
      'split': button()..['type'] = 'split'..['childrenBinding'] = children(),
      'when': button()..['when'] = {'setting': {'key': 'darkMode', 'equals': true}},
    };
    for (final e in variants.entries) {
      try {
        final c = compiler.compileAll('test.plugin', [e.value]).single;
        _log('tb ${e.key} => ok type=${c.baseItem.type} id=${c.baseItem.id} prog=${c.programId} vis=${c.visibleOutput} open=${c.openPlugin} action=${c.actionTemplate != null} children=${c.childrenBinding != null} when=${c.baseItem.when != null}');
      } catch (err) {
        _log('tb ${e.key} => ${_describeError(err)}');
      }
    }
  });

  test('file server matrix', () async {
    final dir = await Directory.systemTemp.createTemp('func41probe');
    final server = PluginFileServer();
    final client = HttpClient();
    try {
      final files = <String, String>{
        'a.txt': '0123456789', 'a.html': '<p>hi</p>', 'a.svg': '<svg/>',
        'a.pdf': '%PDF-1.4', 'a.bin': 'xyz', 'empty.txt': '',
      };
      final urls = <String, String>{};
      for (final f in files.entries) {
        final file = File('${dir.path}/${f.key}')..writeAsStringSync(f.value);
        urls[f.key] = (await server.register(pluginId: 'p1', canonicalPath: file.path)).url;
      }
      final gone = File('${dir.path}/gone.txt')..writeAsStringSync('x');
      urls['gone.txt'] = (await server.register(pluginId: 'p1', canonicalPath: gone.path)).url;
      gone.deleteSync();
      final base = Uri.parse(urls['a.txt']!);
      urls['badtoken'] = base.replace(path: '/f/nonexistenttoken/a.txt').toString();

      for (final name in urls.keys) {
        for (final method in ['GET', 'HEAD', 'OPTIONS', 'DELETE']) {
          for (final origin in [null, 'null', 'http://localhost:5173', 'https://evil.example']) {
            for (final range in [null, 'bytes=2-5', 'bytes=-3', 'bytes=50-60', 'garbage', 'bytes=0-']) {
              final req = await client.openUrl(method, Uri.parse(urls[name]!));
              if (origin != null) req.headers.set('origin', origin);
              if (range != null) req.headers.set('range', range);
              final res = await req.close();
              final body = await res.transform(const Utf8Decoder(allowMalformed: true)).join();
              final headers = <String>[];
              res.headers.forEach((k, v) {
                if (k == 'date') return;
                headers.add('$k=${v.join(",")}');
              });
              headers.sort();
              _log('fs $name $method o=$origin r=$range => ${res.statusCode} body=${jsonEncode(body)} h=${headers.join(";")}');
            }
          }
        }
      }
    } finally {
      client.close(force: true);
      await server.close();
      await dir.delete(recursive: true);
    }
  });
}
