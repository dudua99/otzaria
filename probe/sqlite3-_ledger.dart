// LOCAL LEDGER PROBE (lib8166/load-launch worker) - never published.
import 'dart:io';
import 'dart:isolate';

final String? _dir = Platform.environment['LEDGER_DIR'];
RandomAccessFile? _f;

String _frames() {
  final lines = StackTrace.current.toString().split('\n');
  final out = <String>[];
  for (final l in lines) {
    if (l.contains('package:sqlite3/') || l.contains('dart:') || l.trim().isEmpty) continue;
    out.add(l.replaceFirst(RegExp(r'^#\d+\s+'), '').trim());
    if (out.length >= 4) break;
  }
  return out.join(' <- ');
}

void ledgerSql(String kind, String sql, int us, int rows) {
  final dir = _dir;
  if (dir == null) return;
  try {
    _f ??= File('$dir/sql-$pid-${Isolate.current.debugName ?? 'iso'}-${identityHashCode(Isolate.current)}.tsv')
        .openSync(mode: FileMode.append);
    final s = sql.replaceAll(RegExp(r'\s+'), ' ').trim();
    _f!.writeStringSync('${DateTime.now().microsecondsSinceEpoch}\t$kind\t$us\t$rows\t${s.length > 400 ? s.substring(0, 400) : s}\t${_frames()}\n');
  } catch (_) {}
}
