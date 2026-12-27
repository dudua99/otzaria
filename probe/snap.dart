// Retained size of chosen objects from a heap snapshot of the main isolate.
// retained(X) = shallow sizes reachable from X that the root no longer reaches when X is cut.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:vm_service/vm_service.dart';
import 'package:vm_service/vm_service_io.dart';

Future<void> main(List<String> args) async {
  final http = args[0];
  final ws = '${http.replaceFirst('http://', 'ws://')}${http.endsWith('/') ? '' : '/'}ws';
  final service = await vmServiceConnectUri(ws);
  final vm = await service.getVM();
  final iso = vm.isolates!.firstWhere((i) => i.name == 'main');
  await service.getAllocationProfile(iso.id!, gc: true);
  final g = await HeapSnapshotGraph.getSnapshot(service, iso);
  final objs = g.objects;
  final n = objs.length;
  int reach(Set<int> cut, Uint8List seen) {
    var total = 0;
    final stack = <int>[1];
    seen[1] = 1;
    while (stack.isNotEmpty) {
      final i = stack.removeLast();
      total += objs[i].shallowSize;
      for (final r in objs[i].references) {
        if (r <= 0 || r >= n || seen[r] == 1 || cut.contains(r)) continue;
        seen[r] = 1;
        stack.add(r);
      }
    }
    return total;
  }
  final all = Uint8List(n);
  final heapTotal = reach({}, all);
  final result = <String, Object>{'reachable_total_mb': heapTotal / 1048576};
  final targets = args.skip(2).toList();
  for (final cls in targets) {
    final ids = [for (var i = 1; i < n; i++) if (g.classes[objs[i].classId].name == cls) i];
    if (ids.isEmpty) { result[cls] = 'none'; continue; }
    final seen = Uint8List(n);
    final without = reach(ids.toSet(), seen);
    result[cls] = <String, Object>{'count': ids.length, 'retained_mb': (heapTotal - without) / 1048576};
    // per field of the first instance
    final o = objs[ids.first];
    final klass = g.classes[o.classId];
    final names = {for (final f in klass.fields) f.index: f.name};
    final per = <String, double>{};
    var k = 0;
    for (final r in o.references) {
      final name = names[k] ?? 'ref$k';
      k++;
      if (r <= 1 || r >= n) continue;
      final s2 = Uint8List(n);
      final w2 = reach({r}, s2);
      final mb = (heapTotal - w2) / 1048576;
      if (mb > 0.05) per[name] = double.parse(mb.toStringAsFixed(2));
    }
    (result[cls] as Map)['fields'] = per;
  }
  File(args[1]).writeAsStringSync(const JsonEncoder.withIndent(' ').convert(result));
  stdout.writeln(jsonEncode(result));
  await service.dispose();
}
