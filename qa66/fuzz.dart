import 'dart:math';
import 'package:html/dom.dart' as html_dom;
import 'package:html/parser.dart' as html_parser;

String norm(String t) => t.replaceAll(RegExp(r'\s+'), ' ').trim();
// new (branch, copied verbatim)
String visibleText(html_dom.Node node) => switch (node) {
  html_dom.Text(:final data) => data,
  html_dom.Element(localName: 'br', attributes: Map(isEmpty: true)) => ' ',
  _ => node.nodes.map(visibleText).join(),
};
// old (base, copied verbatim)
String oldVisible(String htmlText) {
  if (htmlText.isEmpty) return '';
  final withBreaks = htmlText.replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), ' ');
  return html_parser.parseFragment(withBreaks).text ?? '';
}

final pieces = [
  'א', 'בג', ' ', '\n', '\t', '&amp;', '&nbsp;', '&lt;br&gt;', '<br>', '<BR>', '<br/>', '<br />', '<br class="x">', '<br  >',
  '</br>', '<b>', '</b>', '<i>', '</i>', '<span title="<br>">', '</span>', '<!-- <br> -->', '<!--x-->', '<pre>', '</pre>', '<pre>\n', '<textarea>', '</textarea>', '<textarea>\n',
  '<listing>\n', '</listing>', '<table>', '</table>', '<tr>', '<td>', '</td>', '<p>', '</p>', '<div>', '</div>', '<script>', '</script>', '<style>', '</style>',
  '<template>', '</template>', '<svg>', '</svg>', '<math>', '</math>', '<noscript>', '</noscript>', '<xmp>', '</xmp>', '<a href="x">', '</a>', '<a>', '<sup>', '</sup>',
  '<![CDATA[q]]>', '<font color=red>', '</font>', '<wbr>', '<img alt="אב">', '<ul><li>', '</li>', '<select><option>', '</option></select>', '<plaintext>', '\r\n', '&#1488;', '<iframe>', '</iframe>', '<title>', '</title>', '<br/ >', '<br\n>',
];

void main() {
  final r = Random(66);
  var diffs = 0, n = 0;
  for (var i = 0; i < 300000; i++) {
    final len = 1 + r.nextInt(12);
    final s = List.generate(len, (_) => pieces[r.nextInt(pieces.length)]).join();
    final frag = html_parser.parseFragment(s);
    final container = html_dom.Element.tag('div')..nodes.addAll(frag.nodes);
    final html = container.innerHtml;
    final a = norm(oldVisible(html));
    final b = norm(visibleText(container));
    n++;
    if (a != b) {
      diffs++;
      if (diffs <= 15) print('DIFF input=${s.replaceAll('\n', r'\n')}\n  old=[$a]\n  new=[$b]');
    }
  }
  print('cases=$n diffs=$diffs');
}
