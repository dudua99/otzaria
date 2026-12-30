import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> load(String family, String path) async {
  final loader = FontLoader(family)
    ..addFont(Future.value(ByteData.sublistView(File(path).readAsBytesSync())));
  await loader.load();
}

bool insidePair(String s, int o) =>
    o > 0 && o < s.length &&
    (s.codeUnitAt(o - 1) & 0xFC00) == 0xD800 &&
    (s.codeUnitAt(o) & 0xFC00) == 0xDC00;

void main() {
  setUpAll(() async {
    await load('Rubik', '/home/user/otzaria/fonts/Rubik-VariableFont_wght.ttf');
    await load('Emoji', '/usr/share/fonts/truetype/noto/NotoColorEmoji.ttf');
  });
  testWidgets('desktop tap in RTL TextField sends a selection inside a pair', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    const text = 'תודה רבה \u{1F44F}\u{1F3FB}\u{1F600}';
    final c = TextEditingController(text: text);
    await tester.pumpWidget(MaterialApp(
      home: Directionality(textDirection: TextDirection.rtl, child: Material(child: Center(child: SizedBox(width: 400,
        child: TextField(controller: c, textDirection: TextDirection.rtl,
          style: const TextStyle(fontFamily: 'Rubik', fontFamilyFallback: ['Emoji'], fontSize: 20))))))));
    final editable = tester.allRenderObjects.whereType<RenderEditable>().first;
    final hits = <int, Offset>{};
    final box = editable;
    for (double x = 0; x < box.size.width; x += 0.5) {
      final local = Offset(x, box.size.height / 2);
      final pos = box.getPositionForPoint(box.localToGlobal(local));
      if (insidePair(text, pos.offset)) hits.putIfAbsent(pos.offset, () => box.localToGlobal(local));
    }
    print('positions inside a pair: ${hits.keys}');
    for (final e in hits.entries) {
      final log = <MethodCall>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.textInput, (call) async { log.add(call); return null; });
      await tester.tapAt(e.value);
      await tester.pump(const Duration(milliseconds: 400));
      final sent = log.where((m) => m.method == 'TextInput.setEditingState').map((m) => m.arguments as Map).toList();
      print('tap -> controller.selection=${c.selection} insidePair=${insidePair(text, c.selection.baseOffset)}; setEditingState sent: ${sent.map((s) => 'base=${s['selectionBase']} extent=${s['selectionExtent']} len=${(s['text'] as String).length}').toList()}');
    }
    debugDefaultTargetPlatformOverride = null;
  });
}
