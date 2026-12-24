// usage: dart run bin/vmprof.dart <ws-uri> <out.txt>
// Collects all CPU samples of every isolate since start and aggregates inclusive time
// per package:otzaria function (each function counted once per sample).
import 'dart:io';
import 'package:vm_service/vm_service.dart';
import 'package:vm_service/vm_service_io.dart';

Future<void> main(List<String> a) async {
  final svc = await vmServiceConnectUri(a[0]);
  final vm = await svc.getVM();
  final out = StringBuffer();
  for (final iso in vm.isolates!) {
    final s = await svc.getCpuSamples(iso.id!, 0, 1 << 62);
    final fns = s.functions!;
    String name(int i) {
      final f = fns[i].function;
      if (f is FuncRef) {
        final owner = f.owner;
        final lib = owner is ClassRef ? owner.library?.uri : (owner is LibraryRef ? owner.uri : null);
        final cls = owner is ClassRef ? '${owner.name}.' : '';
        return '${lib ?? fns[i].resolvedUrl}::$cls${f.name}';
      }
      if (f is NativeFunction) return 'native::${f.name}';
      return '${fns[i].kind}::${fns[i].resolvedUrl}';
    }
    final incl = <String, int>{};
    final excl = <String, int>{};
    final samples = s.samples!;
    for (final smp in samples) {
      final stack = smp.stack!;
      if (stack.isEmpty) continue;
      excl.update(name(stack.first), (v) => v + 1, ifAbsent: () => 1);
      final seen = <String>{};
      for (final i in stack) {
        final n = name(i);
        if (n.contains('package:otzaria/') && seen.add(n)) {
          incl.update(n, (v) => v + 1, ifAbsent: () => 1);
        }
      }
    }
    final period = s.samplePeriod ?? 1000;
    out.writeln('== isolate ${iso.name} samples=${samples.length} period=${period}us timeExtent=${s.timeExtentMicros}');
    out.writeln('-- inclusive ms by package:otzaria function (top 60)');
    for (final e in (incl.entries.toList()..sort((x, y) => y.value - x.value)).take(60)) {
      out.writeln('${(e.value * period / 1000).toStringAsFixed(1)}\t${e.key}');
    }
    out.writeln('-- exclusive ms top 25');
    for (final e in (excl.entries.toList()..sort((x, y) => y.value - x.value)).take(25)) {
      out.writeln('${(e.value * period / 1000).toStringAsFixed(1)}\t${e.key}');
    }
  }
  File(a[1]).writeAsStringSync(out.toString());
  await svc.dispose();
}
