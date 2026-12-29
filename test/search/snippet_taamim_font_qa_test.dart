import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/utils/snippet_builder.dart';
import 'package:otzaria/theme/app_fonts.dart';

// בדיקות QA ל-#8469: מקרי קצה של הנפילה לגופן שממפה טעמים בגזירי התוצאות.

const _withTaamim = 'בְּרֵאשִׁ֖ית בָּרָ֣א אֱלֹהִ֑ים';

Set<String?> _families(List<InlineSpan> spans) =>
    spans.whereType<TextSpan>().map((span) => span.style?.fontFamily).toSet();

void main() {
  final fallback = AppFonts.renderFontFamily(AppFonts.defaultFont);

  for (final family in [
    AppFonts.ashuritFont,
    AppFonts.ashuritNikudFont,
    'Mekorot',
    'OtzariaSystem:SomeUnscannedFont',
  ]) {
    test('גופן שאינו מסומן כחסר טעמים ($family) נשאר', () {
      final style = TextStyle(fontFamily: family);
      final spans = SnippetBuilder.fromHighlightedHtml(
        html: 'בְּרֵאשִׁ֖ית <font color="red">בָּרָ֣א</font>',
        defaultStyle: style,
        highlightStyle: style.copyWith(fontWeight: FontWeight.bold),
        markStyle: style.copyWith(backgroundColor: Colors.yellow),
      );
      expect(_families(spans), {family});
    });
  }

  test('בנפילה ההדגשה שומרת על המשקל, הצבע והגודל שלה', () {
    final spans = SnippetBuilder.highlightLiteral(
      plainText: _withTaamim,
      query: 'ברא',
      defaultStyle: const TextStyle(fontFamily: 'Rubik', fontSize: 16),
      highlightStyle: const TextStyle(
        fontFamily: 'Rubik',
        fontWeight: FontWeight.bold,
        fontSize: 18,
        color: Colors.red,
      ),
    );
    final hit = spans.whereType<TextSpan>().firstWhere(
      (span) => span.style?.fontWeight == FontWeight.bold,
    );
    expect(hit.style!.fontFamily, fallback);
    expect(hit.style!.fontSize, 18);
    expect(hit.style!.color, Colors.red);
  });

  test('סגנון בלי גופן (תמונת המשוב בחיפוש הסמנטי) לא משתנה', () {
    const plain = TextStyle();
    const mark = TextStyle(fontWeight: FontWeight.bold);
    final spans = SnippetBuilder.fromHighlightedHtml(
      html: 'בְּרֵאשִׁ֖ית <font color="red">בָּרָ֣א</font>',
      defaultStyle: plain,
      highlightStyle: mark,
    );
    expect(_families(spans), {null});
    expect(
      spans.whereType<TextSpan>().where((s) => s.style == mark).length,
      1,
    );
  });

  test('עלות: 500 גזירים עם טעמים ברוביק', () {
    const style = TextStyle(fontFamily: 'Rubik', fontSize: 16);
    final html = List.filled(
      6,
      'בְּרֵאשִׁ֖ית <font color="red">בָּרָ֣א</font> אֱלֹהִ֑ים',
    ).join(' ');
    for (var i = 0; i < 200; i++) {
      SnippetBuilder.fromHighlightedHtml(
        html: html,
        defaultStyle: style,
        highlightStyle: style,
      );
    }
    final watch = Stopwatch()..start();
    for (var i = 0; i < 500; i++) {
      SnippetBuilder.fromHighlightedHtml(
        html: html,
        defaultStyle: style,
        highlightStyle: style,
      );
    }
    watch.stop();
    // ignore: avoid_print
    print('500 snippets: ${watch.elapsedMicroseconds} µs');
  });
}
