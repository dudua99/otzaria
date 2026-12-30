import 'dart:io';
void main(List<String> a) {
  final s = File('/tmp/w/lib/mix.txt').readAsStringSync().substring(0, 1000000);
  for (final p in [r'[^\p{L}\p{N}]+', r'\s+', r'<[^>]+>']) {
    final re = RegExp(p, unicode: true);
    final sw = Stopwatch()..start();
    final n = re.allMatches(s).length;
    print('$p n=$n ${sw.elapsedMilliseconds}ms');
  }
}
