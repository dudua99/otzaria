import 'dart:io';

void probeTrace(String tag, String info) {
  final path = Platform.environment['PROBE_SQL_TRACE'];
  if (path == null) return;
  final frames = StackTrace.current
      .toString()
      .split('\n')
      .where((l) => l.contains('package:otzaria/') && !l.contains('probe_trace.dart'))
      .take(14)
      .map((l) => l.replaceAll(RegExp(r'^#\d+\s+'), '').replaceAll(RegExp(r'\s+'), ' '))
      .join(' <- ');
  File(path).writeAsStringSync(
    '$tag\t${DateTime.now().microsecondsSinceEpoch}\t$info\t$frames\n',
    mode: FileMode.append,
  );
}
