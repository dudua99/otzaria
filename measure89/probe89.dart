// Local-only probe for speed89 (never part of a branch).
import 'dart:convert';
import 'dart:io';

final Map<String, int> p89Counts = {};
final List<String> p89Log = [];
final Stopwatch _clock = Stopwatch()..start();
bool p89On = false;

void p89(String key) {
  p89Counts[key] = (p89Counts[key] ?? 0) + 1;
  if (p89On) p89Log.add('${_clock.elapsedMilliseconds}\t$key');
}

void p89Start() {
  p89Counts.clear();
  p89Log.clear();
  _clock.reset();
  p89On = true;
}

void p89Dump(String path, Map<String, Object?> extra) {
  File(path).writeAsStringSync(
    const JsonEncoder.withIndent(' ').convert({
      'counts': (p89Counts.entries.toList()..sort((a, b) => a.key.compareTo(b.key)))
          .map((e) => '${e.key}\t${e.value}')
          .toList(),
      'log': p89Log,
      ...extra,
    }),
  );
}
