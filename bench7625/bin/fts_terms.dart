// Test support: FtsLib-style query text turned into the engine's words +
// flags (the library reads no syntax; each app parses its own). Words cut on
// whitespace; a bare `|` makes the next word an alternative of the previous;
// `*` / `?` wildcard; `word~N` fuzzy; `%word` / `word%` FtsLib grammar;
// `-word` negative; `"a b"` one phrase. [words] sets a word's own options by
// its typed index (the old per-word overrides).
import 'package:otzaria_search/otzaria_search.dart';

List<WordSpec> ftsTerms(String q, {Map<int, WordOptions> words = const {}}) {
  final out = <WordSpec>[];
  var inPhrase = false, phrase = -1, nextPhrase = 0, pipe = false, index = 0;
  for (var raw in q.split(RegExp(r'\s+')).where((w) => w.isNotEmpty)) {
    if (raw == '|') {
      pipe = true;
      continue;
    }
    if (raw.startsWith('"') && !inPhrase) {
      inPhrase = true;
      phrase = nextPhrase++;
      raw = raw.substring(1);
    }
    final ph = inPhrase ? phrase : null;
    if (inPhrase && raw.endsWith('"')) {
      inPhrase = false;
      raw = raw.substring(0, raw.length - 1);
    }
    var exclude = false;
    if (raw.length > 1 && raw.startsWith('-')) {
      exclude = true;
      raw = raw.substring(1);
    }
    final w = _word(raw, words[index++] ?? WordOptions());
    if (exclude) {
      w.exclude = true;
    } else {
      w.phrase = ph;
    }
    if (pipe && out.isNotEmpty && !exclude) {
      out.last.alternatives.add(w);
      pipe = false;
      continue;
    }
    pipe = false;
    out.add(w);
  }
  return out;
}

/// The words of [q] as negative words.
List<WordSpec> ftsNegative(String q, {Map<int, WordOptions> words = const {}}) => [
      for (final w in ftsTerms(q, words: words))
        w
          ..exclude = true
          ..phrase = null
    ];

WordSpec _word(String raw, WordOptions o) {
  final prefixes = raw.startsWith('%'), suffixes = raw.endsWith('%');
  var text = raw.replaceAll(RegExp(r'^%|%$'), '');
  final m = RegExp(r'~([1-9]?)$').firstMatch(text);
  int? fuzzy;
  if (m != null) {
    final d = m.group(1)!.isEmpty ? 1 : int.parse(m.group(1)!);
    fuzzy = d > 2 ? 2 : d;
    text = text.substring(0, m.start);
  }
  if (text.contains('*') || text.contains('?')) return WordSpec(text, options: o, wildcard: text);
  if (fuzzy != null) {
    o.fuzzyDistance = fuzzy;
    return WordSpec(text, options: o);
  }
  if (prefixes || suffixes) {
    return WordSpec(text, options: o, ftslibGrammar: FtsLibGrammar(prefixes: prefixes, suffixes: suffixes));
  }
  return WordSpec(text, options: o);
}
