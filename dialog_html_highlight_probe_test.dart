import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/text_book/view/text_correction_editor.dart';

import '../../test_helpers/memory_cache_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });
  final all = (jsonDecode(File('/tmp/w8332/rashba.json').readAsStringSync()) as List).cast<String>();
  testWidgets('dialog html highlight', (tester) async {
    await tester.runAsync(() async {
      final f = FontLoader('FrankRuhlCLM')
        ..addFont(rootBundle.load('fonts/FrankRuehlCLM-Medium.ttf'))
        ..addFont(rootBundle.load('fonts/FrankRuehlCLM-Bold.ttf'));
      await f.load();
    });
    var n = 0, bad = 0;
    final lines = [for (var i = 0; i < all.length; i++) if (all[i].contains('<')) i].take(60).toList();
    for (final li in lines) {
      final raw = all[li];
      // plain-text runs outside tags
      final words = <(int, int)>[];
      final tag = RegExp(r'<[^>]*>');
      var pos = 0;
      for (final m in [...tag.allMatches(raw), null]) {
        final end = m?.start ?? raw.length;
        for (final w in RegExp(r'[^\s&]+').allMatches(raw.substring(pos, end))) {
          words.add((pos + w.start, pos + w.end));
        }
        if (m != null) pos = m.end;
      }
      for (final (s, e) in words.take(12)) {
        await tester.pumpWidget(MaterialApp(
          home: Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              body: SizedBox(
                width: 600,
                child: SingleChildScrollView(
                  child: CorrectionHtml(
                    html: markTargetInHtml(raw, s, e),
                    style: const TextStyle(fontFamily: 'FrankRuhlCLM', fontSize: 20),
                    direction: TextDirection.rtl,
                  ),
                ),
              ),
            ),
          ),
        ));
        await tester.pump();
        final marked = StringBuffer();
        for (final el in find.byType(RichText).evaluate()) {
          (el.widget as RichText).text.visitChildren((span) {
            if (span is TextSpan && span.style?.background != null || span is TextSpan && span.style?.backgroundColor != null) {
              marked.write((span as TextSpan).text ?? '');
            }
            return true;
          });
        }
        n++;
        final want = raw.substring(s, e);
        if (marked.toString() != want) {
          bad++;
          print('BADHL L$li want=[$want] got=[${marked.toString()}]');
        }
      }
    }
    print('HL cases=$n bad=$bad');
  });
}
