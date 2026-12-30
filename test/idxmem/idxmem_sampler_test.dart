// #8521 harness: the report's machine (16108 MB, 1003 MB free) through the
// policy the sampler feeds. Not part of any fix.
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/indexing/models/indexing_resource_policy.dart';

void main() {
  IndexingResourcePolicy machine(int cores, int? free) => IndexingResourcePolicy(
    cpuCount: cores,
    mobile: false,
    totalRamMb: 16108,
    availableRamMb: free,
  );

  test('the report machine at the start of the run picks economy', () {
    expect(machine(8, 1003).reason(IndexingResourceMode.automatic),
        IndexingResourceReason.lowAvailableRam);
    expect(machine(8, 1003).useEconomy(IndexingResourceMode.automatic), isTrue);
  });
  test('with 1 GB free or more at the start, normal for the whole run', () {
    expect(machine(8, 1024).useEconomy(IndexingResourceMode.automatic), isFalse);
    expect(machine(8, null).useEconomy(IndexingResourceMode.automatic), isFalse);
  });
  test('4 cores or less: economy whatever the memory', () {
    expect(machine(4, 8000).useEconomy(IndexingResourceMode.automatic), isTrue);
  });
}
