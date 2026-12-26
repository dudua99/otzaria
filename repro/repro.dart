import 'dart:io';
import 'dart:isolate';

final dir = Directory.current.path;
List<int> b(String f) => File('$dir/$f').readAsBytesSync();

Future<HttpServer> serve(String chain) async {
  final ctx = SecurityContext()
    ..useCertificateChain('$dir/$chain')
    ..usePrivateKey('$dir/leaf.key');
  final s = await HttpServer.bindSecure('127.0.0.1', 0, ctx);
  s.listen((r) => r.response..write('ok')..close());
  return s;
}

/// Same as lib/core/netfree_certificates.dart trustCertificates.
void trust(List<List<int>> certs) {
  for (final c in certs) {
    try {
      SecurityContext.defaultContext.setTrustedCertificatesBytes(c);
    } on TlsException {}
  }
}

Future<String> get(int port) async {
  final c = HttpClient();
  try {
    final rq = await c.getUrl(Uri.parse('https://localhost:$port/'));
    final rs = await rq.close();
    return 'OK ${rs.statusCode}';
  } on HandshakeException catch (e) {
    return 'FAIL ${e.osError?.message ?? e.message}';
  } finally {
    c.close(force: true);
  }
}

Future<String> caseIn(List<String> trusted, int port) => Isolate.run(() {
      trust([for (final f in trusted) b(f)]);
      return get(port);
    });

Future<void> main() async {
  final leafOnly = await serve('leaf.pem');
  final full = await serve('fullchain.pem');
  print('A root trusted, server sends leaf only : ${await caseIn(['root.pem'], leafOnly.port)}');
  print('B root trusted, server sends full chain: ${await caseIn(['root.pem'], full.port)}');
  print('C root+intermediate trusted, leaf only : ${await caseIn(['root.pem', 'int.pem'], leafOnly.port)}');
  print('D intermediate only trusted, leaf only : ${await caseIn(['int.pem'], leafOnly.port)}');
  print('F nothing trusted, server full chain   : ${await caseIn([], full.port)}');
  // E: one isolate = the app's main isolate. Certificates are read once at start.
  final lp = leafOnly.port;
  final e = await Isolate.run(() async {
    final pem = File('$dir/app_bundle.pem')..writeAsBytesSync(b('root.pem'));
    trust([pem.readAsBytesSync()]); // loadCerts() at startup
    final r1 = await get(lp);
    pem.writeAsBytesSync([...b('root.pem'), ...b('int.pem')]); // user edits the PEM
    final r2 = await get(lp); // no restart
    return 'E1 before edit: $r1\nE2 after edit, same isolate (no restart): $r2';
  });
  print(e);
  print('E3 after edit, new isolate (= restart / download isolate): ${await caseIn(['app_bundle.pem'], leafOnly.port)}');
  await leafOnly.close(force: true);
  await full.close(force: true);
}
