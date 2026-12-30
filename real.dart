import 'dart:convert';
import 'dart:io';

double t(RegExp re, String s) {
  final sw = Stopwatch()..start();
  var c = 0;
  for (final _ in re.allMatches(s)) {
    c++;
  }
  return sw.elapsedMicroseconds / 1000.0;
}

void main(List<String> a) {
  final regs = jsonDecode(File(a[0]).readAsStringSync()) as List;
  final from = int.parse(a[1]), to = int.parse(a[2]);
  final mix = File('/tmp/w/lib/mix.txt').readAsStringSync();
  final notes = File('/tmp/w/lib/notes.txt').readAsStringSync();
  final long = File('/tmp/w/lib/long.txt').readAsStringSync().split('\n\u0000\n');
  final s1 = mix.substring(0, 250000), s4 = mix.substring(0, 1000000);
  final n4 = notes.length > 1000000 ? notes.substring(0, 1000000) : notes;
  for (var i = from; i < to && i < regs.length; i++) {
    final r = regs[i] as Map;
    if (r['interp'] == true) continue;
    RegExp re;
    try {
      re = RegExp(r['pattern'] as String,
          multiLine: r['multiLine'] as bool, unicode: r['unicode'] as bool,
          dotAll: r['dotAll'] as bool, caseSensitive: r['caseSensitive'] as bool);
    } catch (e) { continue; }
    final a1 = t(re, s1);
    final a4 = t(re, s4);
    final nt = t(re, n4);
    var lmax = 0.0, lsum = 0.0;
    for (final l in long) { final x = t(re, l); lsum += x; if (x > lmax) lmax = x; }
    final ratio = a4 / (a1 < 0.5 ? 0.5 : a1);
    final flag = (a4 > 300 || ratio > 6 || lmax > 100 || nt > 300) ? 'FLAG' : 'ok';
    stdout.writeln('$flag\t$i\t${r['file']}:${r['line']}\tmix250k=${a1.toStringAsFixed(1)}\tmix1M=${a4.toStringAsFixed(1)}\tratio=${ratio.toStringAsFixed(1)}\tnotes=${nt.toStringAsFixed(1)}\tlongMax=${lmax.toStringAsFixed(1)}\tlongSum=${lsum.toStringAsFixed(1)}\t${jsonEncode(r['pattern'])}');
  }
  stdout.writeln('DONE');
}
