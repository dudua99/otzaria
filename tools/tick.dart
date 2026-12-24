import 'dart:io';
void main() {
  final a = File('/proc/thread-self/schedstat').openSync();
  final b = File('/sys/fs/cgroup/cpu/cpu.stat').openSync();
  String r(RandomAccessFile f) { f.setPositionSync(0); return String.fromCharCodes(f.readSync(512)); }
  for (var i = 0; i < 1000; i++) { r(a); r(b); }
  final sw = Stopwatch()..start();
  for (var i = 0; i < 20000; i++) { r(a); r(b); }
  print('one tick (2 reads): ${(sw.elapsedMicroseconds / 20000).toStringAsFixed(1)} us');
}
