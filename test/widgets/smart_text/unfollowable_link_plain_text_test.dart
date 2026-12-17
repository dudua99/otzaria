import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/widgets/smart_text/render_settings.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';
import 'package:otzaria/widgets/smart_text/text_renderer_service.dart';

// issue #7617: עוגן ספריא שהועתק כמות שהוא לטקסט הספר (href יחסי "/…") צויר
// כקישור — צבע, קו תחתון ולחיצה — אבל לחיצה עליו לא עשתה דבר. קישור שהקורא
// אינו יודע לפתוח מוצג כטקסט רגיל; קישור נתמך באותה שורה נשאר קישור.
const _sefariaHref =
    '/Talmud_Eser_HaSefirot,_Section_I,_Table_of_Questions_on_the_Meaning_of_Words.1';
const _line =
    'לפני <a data-ref="Talmud Eser HaSefirot, Section I, Table of Questions on '
    'the Meaning of Words 1" href="$_sefariaHref">לשאלה</a> באמצע '
    '<a href="book://ברכות">ברכות</a> אחרי';

class _Span {
  _Span(this.span, this.style);

  final TextSpan span;
  final TextStyle style;
}

/// כל הספאנים עם טקסט, עם הסגנון האפקטיבי (מוזג מההורים).
List<_Span> _spans(WidgetTester tester) {
  final result = <_Span>[];
  void walk(InlineSpan span, TextStyle inherited) {
    if (span is! TextSpan) return;
    final style = inherited.merge(span.style);
    if ((span.text ?? '').isNotEmpty) result.add(_Span(span, style));
    for (final child in span.children ?? const <InlineSpan>[]) {
      walk(child, style);
    }
  }

  for (final widget in tester.widgetList<RichText>(find.byType(RichText))) {
    walk(widget.text, const TextStyle());
  }
  return result;
}

_Span _spanOf(WidgetTester tester, String word) =>
    _spans(tester).singleWhere((s) => s.span.text!.contains(word));

Future<List<String>> _pump(WidgetTester tester, {required bool viaHtml}) async {
  final opened = <String>[];
  SmartTextWidget.debugForceHtmlWidget = viaHtml;
  addTearDown(() => SmartTextWidget.debugForceHtmlWidget = false);
  await tester.pumpWidget(
    MaterialApp(
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          body: SmartTextWidget(
            text: _line,
            settings: const RenderSettings(fontSize: 20),
            onOpenBook: (tab) => opened.add(tab.title),
            onAnchorTap: (url) => opened.add(url),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  SmartTextWidget.debugForceHtmlWidget = false;
  return opened;
}

void main() {
  test('processText משמיט href שהקורא אינו יודע לפתוח, ושומר את השאר', () {
    final html = TextRendererService.processText(
      _line,
      const RenderSettings(fontSize: 20),
    );
    expect(html, isNot(contains(_sefariaHref)));
    expect(html, contains('לשאלה'));
    expect(html, contains('data-ref="Talmud Eser HaSefirot'));
    expect(html, contains('href="book://ברכות"'));
  });

  test('processText שומר את הקישורים שהקורא מוסיף בעצמו', () {
    const injected =
        '<a class="link-anchor" href="otzaria://anchor?ref=3_0">(א)</a> '
        '<a href="otzaria://note?line=7">הערה</a> '
        '<a href="otzaria://inline-link?path=x&amp;index=2&amp;ref=y">ג</a> '
        '<a href="#footnote-1">1</a> <a href=\'https://example.com\'>א</a> '
        // סמן מקור מוזרק עובר HtmlEscape, שמקודד גם את "/".
        '<a class="section-source" '
        'href="otzaria:&#47;&#47;anchor?sourceBook=x&amp;sourceLine=3">[א]</a>';
    expect(
      TextRendererService.processText(
        injected,
        const RenderSettings(fontSize: 20),
      ),
      injected,
    );
  });

  for (final viaHtml in [false, true]) {
    final path = viaHtml ? 'HtmlWidget' : 'מסלול הספאנים';
    testWidgets('$path: href יחסי מוצג כטקסט רגיל, book:// נשאר קישור', (
      tester,
    ) async {
      await _pump(tester, viaHtml: viaHtml);

      final plain = _spanOf(tester, 'אחרי');
      final dead = _spanOf(tester, 'לשאלה');
      final link = _spanOf(tester, 'ברכות');

      expect(dead.span.recognizer, isNull, reason: 'אין לחיצה על קישור מת');
      expect(dead.span.mouseCursor, isNot(SystemMouseCursors.click));
      expect(dead.style.decoration, plain.style.decoration);
      expect(dead.style.color, plain.style.color);

      expect(link.span.recognizer, isA<TapGestureRecognizer>());
      expect(link.style.decoration, TextDecoration.underline);
      expect(link.style.color, isNot(plain.style.color));
    });
  }
}
