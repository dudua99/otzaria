// PROBE ONLY (load-engine), never committed.
import 'dart:io';
import 'package:otzaria_search/acronym_lexicon.dart';
import 'package:otzaria_search/translation_lexicon.dart';

int rssKb() => int.parse(RegExp(r'VmRSS:\s+(\d+)').firstMatch(File('/proc/self/status').readAsStringSync())!.group(1)!);

void main(List<String> a) {
  final root = a[0];
  final r0 = rssKb();
  final sw = Stopwatch()..start();
  final d = File('$root/assets/dictionary.json').readAsStringSync();
  final s = File('$root/assets/search_acronyms.json').readAsStringSync();
  final read = sw.elapsedMicroseconds;
  sw.reset();
  final t = TranslationLexicon.parse(d);
  final tm = sw.elapsedMicroseconds;
  sw.reset();
  final x = AcronymLexicon.parse(s);
  final am = sw.elapsedMicroseconds;
  print('read_us=$read translation_us=$tm acronyms_us=$am rss_delta_kb=${rssKb() - r0} ${t.hashCode ^ x.hashCode}');
}
