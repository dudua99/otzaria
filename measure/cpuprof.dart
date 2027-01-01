// LOCAL ONLY (speed82): CPU samples of every isolate, top functions (exclusive + inclusive).
import 'package:vm_service/vm_service.dart';
import 'package:vm_service/vm_service_io.dart';

Future<void> main(List<String> a) async {
  var uri = a[0].replaceFirst('http', 'ws');
  if (!uri.endsWith('/')) uri += '/';
  final s = await vmServiceConnectUri('${uri}ws');
  print(await s.setFlag('profiler', 'true'));
  print(await s.setFlag('profile_period', '500'));
  await Future<void>.delayed(Duration(seconds: int.parse(a[2])));
  final vm = await s.getVM();
  for (final ref in [...?vm.isolates, ...?vm.systemIsolates]) {
    CpuSamples cs;
    try {
      cs = await s.getCpuSamples(ref.id!, 0, 1 << 62);
    } catch (e) {
      print('## ${ref.name}: $e');
      continue;
    }
    final fns = cs.functions ?? [];
    final excl = <String, int>{}, incl = <String, int>{};
    String name(int i) {
      final f = fns[i].function;
      if (f is FuncRef) {
        final o = f.owner;
        final on = o is ClassRef ? o.name : (o is LibraryRef ? o.uri?.split('/').last : '');
        final lib = f.location?.script?.uri ?? '';
        return '$on.${f.name} [$lib]';
      }
      if (f is NativeFunction) return 'native ${f.name}';
      return '$f';
    }
    for (final smp in cs.samples ?? <CpuSample>[]) {
      final st = smp.stack ?? [];
      if (st.isEmpty) continue;
      final top = name(st.first);
      excl[top] = (excl[top] ?? 0) + 1;
      for (final i in st.toSet()) {
        final n = name(i);
        if (!n.contains('package:otzaria')) continue;
        incl[n] = (incl[n] ?? 0) + 1;
      }
    }
    print('## isolate ${ref.name} samples=${cs.sampleCount} period=${cs.samplePeriod}us');
    final ie = incl.entries.toList()..sort((x, y) => y.value - x.value);
    for (final e in ie.take(int.parse(a.length > 1 ? a[1] : '40'))) {
      print('  incl ${e.value}\t${e.key}');
    }
    final ee = excl.entries.toList()..sort((x, y) => y.value - x.value);
    for (final e in ee.take(12)) {
      print('  excl ${e.value}\t${e.key}');
    }
  }
  await s.dispose();
}
