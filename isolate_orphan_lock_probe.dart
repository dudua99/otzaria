// Probe: does an Isolate.run child keep a SQLite write txn after its parent isolate is killed?
import 'dart:io';
import 'dart:isolate';
import 'package:sqlite3/sqlite3.dart';

final dbPath = '${Directory.systemTemp.path}/iso_probe.db';

// Runs in the "child" (the apply isolate): opens a write txn and holds it for [secs].
void holdWrite(int secs) {
  final db = sqlite3.open(dbPath);
  db.execute('PRAGMA journal_mode=WAL');
  db.execute('BEGIN IMMEDIATE');
  db.execute('DROP TABLE IF EXISTS t');
  db.execute('CREATE TABLE t(x)');
  final end = DateTime.now().add(Duration(seconds: secs));
  while (DateTime.now().isBefore(end)) {
    db.execute('INSERT INTO t VALUES (1)');
    sleep(const Duration(milliseconds: 50));
  }
  db.execute('COMMIT');
  db.dispose();
}

// The "engine root isolate": starts the apply via Isolate.run, then waits forever.
void parentMain(SendPort ready) async {
  ready.send('spawned');
  await Isolate.run(() => holdWrite(8));
}

String tryWrite() {
  final db = sqlite3.open(dbPath);
  try {
    db.execute('PRAGMA busy_timeout=200');
    db.execute('BEGIN IMMEDIATE');
    db.execute('ROLLBACK');
    return 'free';
  } on SqliteException catch (e) {
    return 'busy(${e.resultCode})';
  } finally {
    db.dispose();
  }
}

Future<void> main() async {
  final f = File(dbPath);
  if (f.existsSync()) f.deleteSync();
  final rp = ReceivePort();
  final parent = await Isolate.spawn(parentMain, rp.sendPort);
  await rp.first;
  await Future.delayed(const Duration(seconds: 1));
  print('t=1s before kill: ${tryWrite()}');
  parent.kill(priority: Isolate.immediate);
  print('parent killed');
  for (final t in [2, 4, 6, 10]) {
    await Future.delayed(const Duration(seconds: 2));
    print('t~${t + 1}s after kill: ${tryWrite()}');
  }
  exit(0);
}
