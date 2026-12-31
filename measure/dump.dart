// LOCAL ONLY (idle32): dumps the widget tree / render tree / transient callbacks via the VM service.
import 'dart:io';
import 'package:vm_service/vm_service_io.dart';

Future<void> main(List<String> a) async {
  final uri = a[0].replaceFirst('http://', 'ws://');
  final ws = uri.endsWith('/') ? '${uri}ws' : '$uri/ws';
  final s = await vmServiceConnectUri(ws);
  final vm = await s.getVM();
  for (final iso in vm.isolates!) {
    final i = await s.getIsolate(iso.id!);
    final exts = i.extensionRPCs ?? [];
    stderr.writeln('isolate ${iso.name} exts=${exts.length}');
    for (final ext in a.skip(2)) {
      if (!exts.contains(ext)) { stderr.writeln('missing $ext'); continue; }
      final r = await s.callServiceExtension(ext, isolateId: iso.id);
      File('${a[1]}.${ext.split('.').last}.txt').writeAsStringSync('${r.json?['data'] ?? r.json}');
    }
    if (a.length == 2) stderr.writeln(exts.join('\n'));
  }
  await s.dispose();
}
