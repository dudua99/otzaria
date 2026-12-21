import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/text_book/utils/inline_section_markers.dart';
import 'package:otzaria/text_book/view/widgets/continuous_reading_paragraph.dart';
import 'package:otzaria/theme/app_fonts.dart';
import 'package:otzaria/widgets/smart_text/render_settings.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';
import 'package:otzaria/widgets/smart_text/text_renderer_service.dart';

// #4394, Bshlomecha על #7669 (20.12): "הבעיה היחידה היתה שכאשר זה בתחילת
// שורה — זה גורם שהיישור של השוליים נאבד ... האם יש דרך להגדיר ריווח שונה
// כשהוא בתחילת שורה [כאילו ריווח שקוף, שהוא מתייחס רק לאות שנמצאת בפועל
// מימין לו]?"
//
// באמצע שורה יש לפני אות הסעיף רווח טבעי נוסף (tur_seif_justified_gap_test).
// - בשבירת שורה התג לעולם אינו פותח שורה: "[" ו"סעיף" זעירים, ומנוע הטקסט
//   אינו שובר בינם לבין המילה שלפני התג — המילה עוברת לשורה הבאה יחד עם
//   האות. לכן הרווח הנוסף אינו מגיע לשוליים: לא בתחילת שורה ולא בסוף
//   השורה שלפניה. נבדק בכל רוחב בין 300 ל-700 פיקסלים.
// - בתג שפותח את השורה בספר (תחילת פסקה, אחרי <br>) אין דבר מימין לאות,
//   ולכן אין שם רווח נוסף: האות עומדת בשוליים כמו תחילת כל שורה אחרת.

const double _fontSize = 25;
const String _font = 'FrankRuhlCLM';
const RenderSettings _settings = RenderSettings(
  fontSize: _fontSize,
  fontFamily: _font,
);
const TextStyle _base = TextStyle(fontSize: _fontSize, fontFamily: _font);

String _seif(String inner) =>
    '<b data-otzaria-tur-seif="true">[<a class="link-anchor-range" '
    'href="otzaria://anchor?ref=13_0&range=1">$inner</a>]</b>';

const String _before =
    'אחת שתים שלש ארבע חמש שש שבע שמונה תשע עשר אחת עשרה שתים עשרה לכן';
const String _after =
    'צריך האדם להתגבר כארי לעמוד בבקר לעבודת בוראו שיהא הוא מעורר '
    'השחר ומה טוב ומה נעים ומה יפה ומה מתוק ומה נאה ומה טוב לעמוד בבקר';
final String _paragraph = '$_before ${_seif('סעיף א')} $_after';

typedef _Boxes = List<TextBox> Function(TextSelection selection);
typedef _Wrap = ({
  bool letterOpensLine,
  bool previousOpensLine,
  double previousLineEnd,
});

Rect _box(_Boxes boxesOf, int start, int end) => boxesOf(
  TextSelection(baseOffset: start, extentOffset: end),
).first.toRect();

/// מיקום אות הסעיף והמילה שלפני התג בפסקה שנפרסה.
_Wrap _wrapOf(String text, _Boxes boxesOf) {
  final previous = text.indexOf('לכן');
  final letter = text.indexOf('א', text.indexOf('סעיף') + 'סעיף'.length);
  final letterBox = _box(boxesOf, letter, letter + 1);
  final previousBox = _box(boxesOf, previous, previous + 'לכן'.length);
  // המילה שלפני "לכן": כש"לכן" פותחת שורה, היא סוף השורה הקודמת.
  final earlier = text.lastIndexOf('עשרה', previous);
  final earlierBox = _box(boxesOf, earlier, earlier + 'עשרה'.length);
  return (
    letterOpensLine: letterBox.top > previousBox.top + 1,
    previousOpensLine: previousBox.top > earlierBox.top + 1,
    previousLineEnd: earlierBox.left,
  );
}

void _expectNeverOpensLine(Map<double, _Wrap> wraps, String label) {
  var movedTogether = 0;
  wraps.forEach((width, wrap) {
    expect(
      wrap.letterOpensLine,
      isFalse,
      reason: '$label: ברוחב $width האות פותחת שורה בלי המילה שלפניה',
    );
    if (wrap.previousOpensLine) {
      movedTogether++;
      // השורה שלפני מסתיימת בשוליים השמאליים (יישור לשני הצדדים).
      expect(
        wrap.previousLineEnd,
        closeTo(0, 0.5),
        reason: '$label: ברוחב $width',
      );
    }
  });
  // הבדיקה אכן עברה על רוחבים שבהם התג עובר שורה (עם המילה שלפניו).
  expect(movedTogether, greaterThan(0), reason: label);
}

/// מרחק הקצה הימני של האות מתחילת שורה רגילה (השורה השנייה של הפסקה).
double _letterIndent(String text, _Boxes boxesOf, double width) {
  final letter = text.indexOf('א', text.indexOf('סעיף') + 'סעיף'.length);
  final letterBox = _box(boxesOf, letter, letter + 1);
  final secondLine = boxesOf(
    TextSelection(baseOffset: 0, extentOffset: text.length),
  ).where((box) => box.top > letterBox.bottom - 1);
  expect(secondLine, isNotEmpty, reason: 'יותר משורה אחת');
  final secondLineRight = secondLine
      .map((box) => box.right)
      .reduce((a, b) => a > b ? a : b);
  expect(secondLineRight, closeTo(width, 0.5));
  return secondLineRight - letterBox.right;
}

// רוחב "[" ו"סעיף" הזעירים (0.01em כל אחד); רווח טבעי — כ-7px.
const double _hiddenGlyphs = 2.5;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    final loader = FontLoader(_font)
      ..addFont(rootBundle.load(AppFonts.fontPaths[_font]!));
    await loader.load();
  });

  List<double> widths(double step) => [
    for (var width = 300.0; width <= 700; width += step) width,
  ];

  List<InlineSpan> continuousSpans(String html) => buildInlineHtmlSpans(
    TextRendererService.processText(html, _settings),
    _base,
    onTapUrl: (_) async => true,
    linkStyle: const TextStyle(color: Color(0xFF805610)),
  );

  TextPainter layOut(List<InlineSpan> spans, double width) => TextPainter(
    text: TextSpan(style: _base, children: spans),
    textDirection: TextDirection.rtl,
    textAlign: TextAlign.justify,
  )..layout(maxWidth: width);

  test('קריאה רציפה: האות אינה פותחת שורה בלי המילה שלפניה', () {
    final spans = continuousSpans(_paragraph);
    final wraps = <double, _Wrap>{};
    for (final width in widths(0.5)) {
      final painter = layOut(spans, width);
      wraps[width] = _wrapOf(
        painter.text!.toPlainText(),
        painter.getBoxesForSelection,
      );
      painter.dispose();
    }
    _expectNeverOpensLine(wraps, 'קריאה רציפה');
  });

  test('קריאה רציפה: בתחילת פסקה האות עומדת בשוליים', () {
    final painter = layOut(continuousSpans('${_seif('סעיף א')} $_after'), 520);
    addTearDown(painter.dispose);
    final indent = _letterIndent(
      painter.text!.toPlainText(),
      painter.getBoxesForSelection,
      520,
    );
    expect(indent, inInclusiveRange(-0.5, _hiddenGlyphs));
  });

  Widget frame(double width, String html) => MaterialApp(
    home: Scaffold(
      body: Align(
        alignment: Alignment.topRight,
        // הקורא בכיוון ימין-לשמאל.
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: SizedBox(
            width: width,
            child: SmartTextWidget(
              text: html,
              settings: _settings,
              onAnchorTap: (_) {},
            ),
          ),
        ),
      ),
    ),
  );

  RenderParagraph paragraphWith(WidgetTester tester, String word) => tester
      .renderObjectList<RenderParagraph>(
        find.byWidgetPredicate((widget) => widget is RichText),
      )
      .firstWhere((p) => p.text.toPlainText().contains(word));

  testWidgets('תצוגה רגילה (HTML): האות אינה פותחת שורה בלי המילה שלפניה', (
    tester,
  ) async {
    final wraps = <double, _Wrap>{};
    for (final width in widths(1)) {
      await tester.pumpWidget(frame(width, _paragraph));
      final paragraph = paragraphWith(tester, 'לכן');
      expect(paragraph.textAlign, TextAlign.justify);
      wraps[width] = _wrapOf(
        paragraph.text.toPlainText(),
        paragraph.getBoxesForSelection,
      );
    }
    _expectNeverOpensLine(wraps, 'תצוגה רגילה');
  });

  testWidgets('תצוגה רגילה (HTML): בתחילת פסקה האות עומדת בשוליים', (
    tester,
  ) async {
    for (final html in [
      '${_seif('סעיף א')} $_after',
      '<span> ${_seif('סעיף א')}</span> $_after',
    ]) {
      await tester.pumpWidget(frame(520, html));
      final paragraph = paragraphWith(tester, 'צריך');
      final indent = _letterIndent(
        paragraph.text.toPlainText(),
        paragraph.getBoxesForSelection,
        520,
      );
      expect(indent, inInclusiveRange(-0.5, _hiddenGlyphs), reason: html);
    }
  });

  group('markTurSeifTags: רווח נוסף רק כשיש טקסט מימין לאות', () {
    int gaps(String html) =>
        kTurSeifGapClass.allMatches(markTurSeifTags(html)).length;

    test('באמצע שורה — רווח נוסף', () {
      expect(gaps('לכן ${_seif('סעיף א')} צריך'), 1);
      expect(gaps('לכן <i>x</i> ${_seif('סעיפים ט, י')}'), 1);
    });

    test('בתחילת שורה, אחרי תגים או רווחים בלבד, ואחרי <br> — בלי', () {
      expect(gaps('${_seif('סעיף א')} צריך'), 0);
      expect(gaps(' &nbsp;<span> </span>${_seif('סעיף א')} צריך'), 0);
      expect(gaps('לכן<br>${_seif('סעיף א')} צריך'), 0);
      expect(gaps('לכן<BR/> ${_seif('סעיף א')} צריך'), 0);
      // שני תגים: הראשון פותח את השורה, השני באמצע.
      expect(gaps('${_seif('סעיף א')} צריך ${_seif('סעיף ב')} האדם'), 1);
    });

    test('הטקסט הגלוי זהה; לכל היותר הרווח שאחרי "סעיף" הוא U+00A0', () {
      String visible(String html) => html.replaceAll(RegExp(r'<[^>]*>'), '');
      for (final html in [
        'לכן ${_seif('סעיף א')} צריך',
        '${_seif('סעיפים ט, י')} צריך',
      ]) {
        final shown = visible(markTurSeifTags(html));
        expect(shown.replaceAll('\u00A0', ' '), visible(html));
      }
    });
  });
}
