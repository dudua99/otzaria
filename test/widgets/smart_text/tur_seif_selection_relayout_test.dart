import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/theme/app_fonts.dart';
import 'package:otzaria/widgets/smart_text/render_settings.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';

// #4394 / #7669 (Y-PLONI): בחירה פעילה בפסקה של הטור עוברת למילים אחרות אחרי
// שינוי רוחב, כשהטקסט של הפסקה משתנה בתוך הפריסה.

const double _fontSize = 25;
const String _font = 'FrankRuhlCLM';
const RenderSettings _settings = RenderSettings(
  fontSize: _fontSize,
  fontFamily: _font,
);

String _seif(String inner) =>
    '<b data-otzaria-tur-seif="true">[<a class="link-anchor-range" '
    'href="otzaria://anchor?ref=13_0&range=1">$inner</a>]</b>';

const String _before =
    'אחת שתים שלש ארבע חמש שש שבע שמונה תשע עשר אחת עשרה שתים עשרה ומה '
    'טוב ומה נעים ומה יפה ומה מתוק ומה נאה ובלבד שיכוין לבו בתחנוניו כי '
    'וטוב למי שמקדים שיכוין לשעות לכן';
const String _after =
    'צריך האדם להתגבר כארי לעמוד בבקר לעבודת בוראו שיהא הוא מעורר '
    'השחר ומה טוב ומה נעים';
final String _paragraph = '$_before ${_seif('סעיף א')} $_after';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    final loader = FontLoader(_font)
      ..addFont(rootBundle.load(AppFonts.fontPaths[_font]!));
    await loader.load();
  });

  String? selected;

  Widget frame(double width) => MaterialApp(
    home: Scaffold(
      body: Align(
        alignment: Alignment.topRight,
        child: SelectionArea(
          onSelectionChanged: (content) => selected = content?.plainText,
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: SizedBox(
              width: width,
              child: SmartTextWidget(
                text: _paragraph,
                settings: _settings,
                onAnchorTap: (_) {},
              ),
            ),
          ),
        ),
      ),
    ),
  );

  RenderParagraph paragraph(WidgetTester tester) => tester
      .renderObjectList<RenderParagraph>(find.byWidgetPredicate((widget) => widget is RichText))
      .firstWhere((p) => p.text.toPlainText().contains('צריך'));

  bool letterOpensLine(RenderParagraph p) {
    final text = p.text.toPlainText(includeSemanticsLabels: false);
    final letter = text.indexOf('א', text.indexOf('סעיף') + 'סעיף'.length);
    final previous = text.indexOf('לכן');
    Rect box(int start, int end) => p
        .getBoxesForSelection(TextSelection(baseOffset: start, extentOffset: end))
        .first
        .toRect();
    return box(letter, letter + 1).top > box(previous, previous + 3).top + 1;
  }

  Rect wordRect(RenderParagraph p, String word) {
    final text = p.text.toPlainText(includeSemanticsLabels: false);
    final offset = text.indexOf(word);
    final box = p
        .getBoxesForSelection(
          TextSelection(baseOffset: offset, extentOffset: offset + word.length),
        )
        .first
        .toRect();
    return Rect.fromPoints(
      p.localToGlobal(box.topLeft),
      p.localToGlobal(box.bottomRight),
    );
  }

  testWidgets('שינוי רוחב שמעביר את אות הסעיף לתחילת שורה אינו מזיז את הבחירה', (
    tester,
  ) async {
    // רוחב שבו האות באמצע שורה, ורוחב קרוב שבו היא פותחת שורה.
    double? middle;
    double? opening;
    for (var width = 340.0; width <= 700 && opening == null; width += 1) {
      await tester.pumpWidget(frame(width));
      if (letterOpensLine(paragraph(tester))) {
        opening = width;
      } else {
        middle = width;
      }
    }
    expect(middle, isNotNull);
    expect(opening, isNotNull);

    final copied = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied.add((call.arguments as Map)['text'] as String);
        }
        return null;
      },
    );
    Future<String> copy() async {
      copied.clear();
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyC);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pump();
      return copied.join('|');
    }

    for (final (a, b) in [('האדם', 'כארי'), ('שיכוין', 'צריך'), ('ובלבד', 'לבו')]) {
      await tester.pumpWidget(frame(middle!));
      await tester.pump();
      final p = paragraph(tester);
      final from = wordRect(p, a);
      final to = wordRect(p, b);
      final gesture = await tester.startGesture(
        Offset(from.right - 1, from.center.dy),
        kind: PointerDeviceKind.mouse,
      );
      await tester.pump();
      await gesture.moveTo(Offset(to.left + 1, to.center.dy));
      await tester.pump();
      await gesture.up();
      await tester.pump();
      final before = await copy();
      final beforeSel = selected;
      // הרוחב משתנה (חלון, חלונית צד) — הבחירה נשארת על אותן מילים.
      await tester.pumpWidget(frame(opening!));
      await tester.pump();
      expect(letterOpensLine(paragraph(tester)), isTrue);
      final afterSel = selected;
      final after = await copy();
      // ignore: avoid_print
      print('[$a..$b] before="$before" sel="$beforeSel" | after="$after" sel="$afterSel"');
      expect(after, before, reason: '$a..$b');
      await tester.tapAt(const Offset(5, 590));
      await tester.pump();
    }
  });
}
