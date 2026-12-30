import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> load(String family, String path) async {
  final l = FontLoader(family)..addFont(Future.value(ByteData.sublistView(File(path).readAsBytesSync())));
  await l.load();
}

bool inside(String s, int o) => o > 0 && o < s.length && (s.codeUnitAt(o - 1) & 0xFC00) == 0xD800 && (s.codeUnitAt(o) & 0xFC00) == 0xDC00;

void main() {
  testWidgets('a tap in an RTL TextField sends a caret inside a pair', (tester) async {
    await tester.runAsync(() async {
      await load('Heb', '/home/user/otzaria/fonts/NotoSerifHebrew-VariableFont_wdth,wght.ttf');
      await load('Emoji', '/usr/share/fonts/truetype/noto/NotoColorEmoji.ttf');
    });
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    const text = 'מעולה\u{1F44D}\u{1F3FF}\u{1F44D}';
    final controller = TextEditingController(text: text);
    final sent = <Map>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.textInput, (call) async {
      if (call.method == 'TextInput.setEditingState') sent.add(call.arguments as Map);
      return null;
    });
    await tester.pumpWidget(MaterialApp(home: Directionality(textDirection: TextDirection.rtl, child: Scaffold(body: Center(child: SizedBox(width: 400,
        child: TextField(controller: controller, style: const TextStyle(fontFamily: 'Heb', fontFamilyFallback: ['Emoji'], fontSize: 18))))))));
    final box = tester.state<EditableTextState>(find.byType(EditableText)).renderEditable;
    final found = <int>{};
    final r = tester.getRect(find.byType(EditableText));
    for (double x = r.left; x < r.right; x += 1) {
      final p = box.getPositionForPoint(Offset(x, r.center.dy));
      if (inside(text, p.offset)) {
        await tester.tapAt(Offset(x, r.center.dy));
        await tester.pump(const Duration(milliseconds: 400));
        found.add(controller.selection.baseOffset);
        break;
      }
    }
    final last = sent.isEmpty ? null : sent.last;
    // ignore: avoid_print
    print('RESULT tapped -> controller caret ${controller.selection} ; last setEditingState base=${last?['selectionBase']} extent=${last?['selectionExtent']} len=${text.length} inside=${last == null ? null : inside(text, last['selectionBase'] as int)}');
    debugDefaultTargetPlatformOverride = null;
  });
}
