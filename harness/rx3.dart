import 'dart:io';
void main(List<String> args) {
  final lines = File('/root/w/books/7414.clean').readAsStringSync().split('\u0000');
  int run(RegExp re) { var n = 0; for (final l in lines) { for (final m in re.allMatches(l)) { if (m.end > m.start) n++; } } return n; }
  for (final s in ['שולחן', 'ש', 'ש[\u0591-\u05C7]*', 'שולחן[\u0591-\u05C7]*', '(?:שולחן|שולחנ)', 'ש[\u0591-\u05C7]*ו[\u0591-\u05C7]*ל', '(?=ש)ש', 'xyzq']) {
    final re = RegExp(s, caseSensitive: false, unicode: true);
    final sw = Stopwatch()..start();
    final n = run(re);
    print('$s: ${sw.elapsedMilliseconds} ms n=$n');
  }
  final sw = Stopwatch()..start(); var n=0; for (final l in lines) { var i = l.indexOf('שולחן'); while (i>=0) { n++; i = l.indexOf('שולחן', i+1);} } print('indexOf: ${sw.elapsedMilliseconds} $n');
}
