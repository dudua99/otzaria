import 'dart:convert';
import 'dart:io';

// Empirical superlinearity probe: for every literal RegExp of lib/ run
// allMatches over pumped inputs of size n and 4n and compare times.
const generic = [' ', 'a', 'א', '\u05B0', '1', '<', '>', '"', "'", '\n', '.',
  '-', '=', '(', ')', '[', ']', '/', '*', '#', ',', ':', '&', '\u200F', 'A',
  '_', '|', '\t', '\u05F4', '\u05F3', '\\', '{', '}', '%', ';', '@', '!', '?',
  'ה', 'ו', 'י', '\u0591', '\r'];

int run(RegExp re, String s) {
  var c = 0;
  for (final _ in re.allMatches(s)) {
    c++;
  }
  return c;
}

double timeIt(RegExp re, String s) {
  final sw = Stopwatch()..start();
  run(re, s);
  return sw.elapsedMicroseconds / 1000.0;
}

void main(List<String> args) {
  final regs = jsonDecode(File(args[0]).readAsStringSync()) as List;
  final from = int.parse(args[1]); final to = int.parse(args[2]);
  for (var idx = 0; idx < regs.length; idx++) {
    if (idx < from || idx >= to) continue;
    final r = regs[idx] as Map;
    if (r['interp'] == true) continue;
    RegExp re;
    try {
      re = RegExp(r['pattern'] as String,
          multiLine: r['multiLine'] as bool,
          unicode: r['unicode'] as bool,
          dotAll: r['dotAll'] as bool,
          caseSensitive: r['caseSensitive'] as bool);
    } catch (e) {
      stdout.writeln('BAD\t$idx\t${r['file']}:${r['line']}\t$e');
      continue;
    }
    final pat = r['pattern'] as String;
    final chars = <String>{...generic};
    for (final rune in pat.runes) {
      final ch = String.fromCharCode(rune);
      if (!r'\^$()[]{}?+*|'.contains(ch)) chars.add(ch);
    }
    // prefixes: literal starts of the pattern
    final lit = pat.replaceAll(RegExp(r'^\^'), '');
    final prefixes = <String>{''};
    final m = RegExp(r'^[^\\^$()\[\]{}?+*|.]{1,4}').firstMatch(lit);
    if (m != null) prefixes.add(m[0]!);
    final unitsL = <String>[...chars];
    final units = <String>[...unitsL];
    for (final a in [' ', 'a', 'א', '\n', '1', '<', '.', '\u05B0']) {
      for (final b in unitsL) {
        if (a != b) units.add(a + b);
      }
    }
    var worst = 0.0;
    var worstDesc = '';
    double t1 = 0, t4 = 0;
    outer:
    for (final p in prefixes) {
      for (final u in units) {
        final n = 1500 ~/ u.length;
        final s1 = p + u * n;
        final a = timeIt(re, s1);
        if (a < 0.3 && u.length == 1) {
          // fast enough; still check growth
        }
        final s4 = p + u * (n * 4);
        final b = timeIt(re, s4);
        final ratio = b / (a < 0.05 ? 0.05 : a);
        if (b > 5 && ratio > worst) {
          worst = ratio;
          worstDesc = '${jsonEncode(p)}+${jsonEncode(u)}*n';
          t1 = a;
          t4 = b;
        }
        if (b > 3000) break outer;
      }
    }
    if (worst > 6) {
      stdout.writeln('SUPER\t$idx\t${r['file']}:${r['line']}\tratio=${worst.toStringAsFixed(1)}\t'
          't(1.5k)=${t1.toStringAsFixed(1)}ms t(6k)=${t4.toStringAsFixed(1)}ms\t$worstDesc\t${jsonEncode(pat)}');
    }
  }
  stdout.writeln('DONE');
}
