import 'dart:convert';
import 'dart:io';

/// bytes on disk, segment count, orphan files (in neither meta.json nor .managed.json)
String state(String dir) {
  final files = Directory(dir).listSync().whereType<File>().toList();
  final bytes = files.fold<int>(0, (s, f) => s + f.lengthSync());
  final meta = jsonDecode(File('$dir/meta.json').readAsStringSync()) as Map;
  final live = {for (final s in meta['segments'] as List) (s['segment_id'] as String).replaceAll('-', '')};
  final managed = (jsonDecode(File('$dir/.managed.json').readAsStringSync()) as List).cast<String>().toSet();
  final hex = RegExp(r'^([0-9a-f]{32})');
  var ob = 0, of = 0;
  final osegs = <String>{};
  for (final f in files) {
    final name = f.uri.pathSegments.last;
    final m = hex.firstMatch(name);
    if (m != null && !live.contains(m.group(1)) && !managed.contains(name)) {
      of++;
      ob += f.lengthSync();
      osegs.add(m.group(1)!);
    }
  }
  return 'bytes=$bytes files=${files.length} live_segments=${live.length} orphan_files=$of orphan_segments=${osegs.length} orphan_bytes=$ob';
}
