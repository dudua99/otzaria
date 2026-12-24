import 'dart:io';
void main(List<String> args) {
  final pats = File('/root/w/books/patterns.tsv').readAsLinesSync().map((l) => l.split('\t')).toList();
  final lines = File('/root/w/books/7414.clean').readAsStringSync().split('\u0000');
  int run(RegExp re) { var n = 0; for (final l in lines) { for (final m in re.allMatches(l)) { if (m.end > m.start) n++; } } return n; }
  for (final p in pats) {
    if (!['ש', 'שולחן', 'אמר', 'שולחן ערוך'].contains(p[0])) continue;
    final src = p[2];
    final variants = <String, RegExp>{
      'orig': RegExp(src, caseSensitive: false, unicode: true),
      'cs+u': RegExp(src, caseSensitive: true, unicode: true),
      'ci-noU': RegExp(src, caseSensitive: false, unicode: false),
      'cs-noU': RegExp(src, caseSensitive: true, unicode: false),
    };
    for (final e in variants.entries) {
      final sw = Stopwatch()..start();
      final n = run(e.value);
      print('${p[0]}/${p[1]} ${e.key}: ${sw.elapsedMilliseconds} ms n=$n');
    }
  }
}
