// LOCAL BENCHMARK ONLY — never committed.
class BenchStats {
  static int opens = 0, openUs = 0;
  static int closes = 0, disposeUs = 0, disposeMaxUs = 0;
  static int waits = 0, waitUs = 0;
  static void reset() {
    opens = openUs = closes = disposeUs = disposeMaxUs = waits = waitUs = 0;
  }
  static void dispose(int us) {
    closes++;
    disposeUs += us;
    if (us > disposeMaxUs) disposeMaxUs = us;
  }
}
