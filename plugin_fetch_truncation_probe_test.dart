import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/plugins/services/plugin_network_fetch_service.dart';

Future<String> run(void Function(Socket s, List<int> body) send) async {
  final server = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
  final body = utf8.encode('["${'שלום' * 2000}"]');
  server.listen((s) async {
    await s.first;
    send(s, body);
    await s.flush();
    await s.close();
  });
  final svc = PluginNetworkFetchService();
  try {
    final r = await svc.fetchStream(Uri.parse('http://127.0.0.1:${server.port}/'));
    final text = await r.body.join();
    return 'OK status=${r.status} len=${text.length} of ${utf8.decode(body).length}';
  } catch (e) {
    return 'ERR $e';
  } finally {
    svc.dispose();
    await server.close();
  }
}

void main() {
  test('truncation behaviours', () async {
    // 1. content-length larger than sent
    print('CL: ${await run((s, b) { s.add(utf8.encode('HTTP/1.1 200 OK\r\nContent-Length: ${b.length}\r\n\r\n')); s.add(b.sublist(0, 5001)); })}');
    // 2. chunked, no terminator
    print('CHUNKED: ${await run((s, b) { s.add(utf8.encode('HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\n\r\n${5001.toRadixString(16)}\r\n')); s.add(b.sublist(0, 5001)); s.add(utf8.encode('\r\n')); })}');
    // 3. close-delimited, cut mid char
    print('CLOSE-mid-char: ${await run((s, b) { s.add(utf8.encode('HTTP/1.1 200 OK\r\nConnection: close\r\n\r\n')); s.add(b.sublist(0, 5001)); })}');
    // 4. close-delimited, cut at char boundary
    print('CLOSE-boundary: ${await run((s, b) { s.add(utf8.encode('HTTP/1.1 200 OK\r\nConnection: close\r\n\r\n')); s.add(b.sublist(0, 5002)); })}');
    // 5. chunked, proper terminator after cut (proxy cut)
    print('CHUNKED-term: ${await run((s, b) { s.add(utf8.encode('HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\n\r\n${5002.toRadixString(16)}\r\n')); s.add(b.sublist(0, 5002)); s.add(utf8.encode('\r\n0\r\n\r\n')); })}');
  });
}
