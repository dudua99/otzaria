// #8537 probe: UI-thread time of ONE callHandler reply, by reply form and size.
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

late final String outPath;
final _lines = <String>[];
void log(String s) {
  // ignore: avoid_print
  print('[PROBE] $s');
  _lines.add(s);
  File(outPath).writeAsStringSync('${_lines.join('\n')}\n');
}

/// JSON of about [mb] MB: number-heavy (doubles) or text-heavy (Hebrew).
Object makeData(String shape, int mb) {
  final target = mb * 1024 * 1024;
  final rnd = Random(mb);
  if (shape == 'num') {
    // rows of 8 doubles, like coordinates/scores: [[12345.678901, ...], ...]
    final rows = <List<double>>[];
    var size = 0;
    while (size < target) {
      final row = [for (var i = 0; i < 8; i++) rnd.nextDouble() * 100000];
      rows.add(row);
      size += 8 * 19;
    }
    return {'rows': rows};
  }
  const words = ['בראשית', 'ברא', 'אלהים', 'את', 'השמים', 'ואת', 'הארץ',
    'והארץ', 'היתה', 'תהו', 'ובהו', 'וחשך', 'על', 'פני', 'תהום'];
  final items = <Map<String, Object>>[];
  var size = 0;
  var i = 0;
  while (size < target) {
    final text = [for (var k = 0; k < 40; k++) words[rnd.nextInt(words.length)]].join(' ');
    items.add({'id': i++, 'text': text});
    size += text.length * 2 + 20;
  }
  return {'items': items};
}

class Gap {
  Timer? _t;
  Stopwatch? _sw;
  double maxDart = 0;
  double maxPlatform = 0;
  bool _platformBusy = false;
  void start() {
    maxDart = 0;
    maxPlatform = 0;
    _sw = Stopwatch()..start();
    var last = 0;
    _t = Timer.periodic(const Duration(milliseconds: 4), (_) {
      final now = _sw!.elapsedMicroseconds;
      final gap = (now - last) / 1000;
      if (gap > maxDart) maxDart = gap;
      last = now;
      if (!_platformBusy) {
        _platformBusy = true;
        final s = _sw!.elapsedMicroseconds;
        // A round trip through the platform (Win32) thread.
        Clipboard.hasStrings().whenComplete(() {
          final d = (_sw!.elapsedMicroseconds - s) / 1000;
          if (d > maxPlatform) maxPlatform = d;
          _platformBusy = false;
        });
      }
    });
  }

  void stop() => _t?.cancel();
}

void main(List<String> args) {
  outPath = args.isNotEmpty ? args.first : 'probe_out.txt';
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MaterialApp(home: Probe()));
}

class Probe extends StatefulWidget {
  const Probe({super.key});
  @override
  State<Probe> createState() => _ProbeState();
}

class _ProbeState extends State<Probe> {
  InAppWebViewController? c;
  final cache = <String, Object>{};
  final cacheJson = <String, String>{};
  final cacheStr = <String, String>{};
  bool started = false;

  Future<void> run() async {
    final gap = Gap();
    log('flutter merged threads? platform=${Platform.operatingSystemVersion}');
    const sizes = [1, 5, 20, 50];
    final skip = <String>{};
    for (final shape in ['num', 'text']) {
      for (final mb in sizes) {
        final key = '$shape$mb';
        var sw = Stopwatch()..start();
        cache[key] = makeData(shape, mb);
        final gen = sw.elapsedMilliseconds;
        sw = Stopwatch()..start();
        cacheJson[key] = jsonEncode(cache[key]);
        final enc = sw.elapsedMilliseconds;
        sw = Stopwatch()..start();
        cacheStr[key] = jsonEncode(cacheJson[key]);
        final enc2 = sw.elapsedMilliseconds;
        log('data $key json=${cacheJson[key]!.length} chars gen=${gen}ms dartEncode=${enc}ms dartEncodeAsString=${enc2}ms');
        for (final kind in ['map', 'json', 'string', 'chunks']) {
          if (skip.contains('$shape$kind')) {
            log('RESULT shape=$shape mb=$mb kind=$kind SKIPPED (previous size > 25 s)');
            continue;
          }
          gap.start();
          final total = Stopwatch()..start();
          final r = await c!.callAsyncJavaScript(functionBody: r'''
            const t0 = performance.now();
            let parse = 0, len = 0, ok = false;
            if (kind === 'chunks') {
              let s = '';
              for (let i = 0; ; i++) {
                const part = await window.flutter_inappwebview.callHandler('reply', key, kind, i);
                if (part === null) break;
                s += part;
              }
              const t1 = performance.now();
              const v = JSON.parse(s); parse = performance.now() - t1;
              len = s.length; ok = !!v;
            } else {
              const v = await window.flutter_inappwebview.callHandler('reply', key, kind, 0);
              if (kind === 'string') {
                const t1 = performance.now();
                const o = JSON.parse(v); parse = performance.now() - t1;
                len = v.length; ok = !!o;
              } else { ok = !!v; }
            }
            return {ms: performance.now() - t0, parse, len, ok};
          ''', arguments: {'key': key, 'kind': kind});
          total.stop();
          gap.stop();
          final v = r?.value;
          log('RESULT shape=$shape mb=$mb kind=$kind js=${(v?['ms'] as num?)?.round()}ms '
              'jsParse=${(v?['parse'] as num?)?.round()}ms ok=${v?['ok']} '
              'maxDartGap=${gap.maxDart.round()}ms maxPlatformRoundTrip=${gap.maxPlatform.round()}ms '
              'wall=${total.elapsedMilliseconds}ms error=${r?.error}');
          if (total.elapsedMilliseconds > 25000) skip.add('$shape$kind');
          await Future<void>.delayed(const Duration(milliseconds: 500));
        }
        cache.remove(key);
        cacheJson.remove(key);
        cacheStr.remove(key);
      }
    }
    log('FINISHED');
    exit(0);
  }

  static const _chunk = 1024 * 1024;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: InAppWebView(
      initialData: InAppWebViewInitialData(
        data: '<!DOCTYPE html><html><body><h1>probe</h1></body></html>',
        baseUrl: WebUri('https://probe.test/'),
      ),
      onWebViewCreated: (controller) {
        c = controller;
        controller.addJavaScriptHandler(
          handlerName: 'reply',
          callback: (a) {
            final key = a[0] as String;
            final kind = a[1] as String;
            final i = a[2] as int;
            switch (kind) {
              case 'map':
                return cache[key];
              case 'json':
                return JavaScriptHandlerJsonResult(cacheJson[key]!);
              case 'string':
                // The JSON as ONE string value (what a fix in the plugin would send).
                return JavaScriptHandlerJsonResult(cacheStr[key]!);
              default:
                final s = cacheJson[key]!;
                if (i * _chunk >= s.length) return null;
                return s.substring(i * _chunk, min(s.length, (i + 1) * _chunk));
            }
          },
        );
      },
      onLoadStop: (controller, url) {
        if (started) return;
        started = true;
        Future<void>.delayed(const Duration(seconds: 2), run);
      },
    ),
  );
}
