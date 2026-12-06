// Generates a reproducible set of text PDFs (and a few large scanned-with-text-layer PDFs).
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

Future<void> main(List<String> args) async {
  final dir = Directory(args[0])..createSync(recursive: true);
  final rnd = Random(6742);
  final specs = <(String, int, bool)>[];
  for (var i = 0; i < 30; i++) {
    specs.add(('text_${i.toString().padLeft(2, '0')}', 50 + rnd.nextInt(251), false));
  }
  for (var i = 0; i < 3; i++) {
    specs.add(('large_text_$i', 1500, false));
  }
  for (var i = 0; i < 3; i++) {
    specs.add(('scanned_$i', 400, true));
  }
  var pages = 0;
  for (final (name, count, scanned) in specs) {
    await writePdf(File('${dir.path}/$name.pdf'), count, scanned, rnd);
    pages += count;
  }
  stdout.writeln('books=${specs.length} pages=$pages');
}

const _words = ['alpha', 'beta', 'gamma', 'delta', 'epsilon', 'zeta', 'eta', 'theta', 'iota', 'kappa', 'lambda', 'mu', 'nu', 'xi', 'omicron', 'pi', 'rho', 'sigma', 'tau', 'upsilon', 'phi', 'chi', 'psi', 'omega'];

Future<void> writePdf(File file, int pageCount, bool scanned, Random rnd) async {
  final out = BytesBuilder(copy: false);
  final offsets = <int, int>{};
  void text(String s) => out.add(latin1.encode(s));
  void obj(int id, String body) {
    offsets[id] = out.length;
    text('$id 0 obj\n$body\nendobj\n');
  }
  void stream(int id, String dict, List<int> data) {
    offsets[id] = out.length;
    text('$id 0 obj\n<< $dict /Length ${data.length} >>\nstream\n');
    out.add(data);
    text('\nendstream\nendobj\n');
  }
  const stride = 3;
  final pageIds = List.generate(pageCount, (i) => 4 + i * stride);
  text('%PDF-1.7\n');
  obj(1, '<< /Type /Catalog /Pages 2 0 R >>');
  obj(2, '<< /Type /Pages /Count $pageCount /Kids [${pageIds.map((id) => '$id 0 R').join(' ')}] >>');
  obj(3, '<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>');
  for (var i = 0; i < pageCount; i++) {
    final id = pageIds[i];
    final img = scanned ? '/XObject << /Im0 ${id + 2} 0 R >>' : '';
    obj(id, '<< /Type /Page /Parent 2 0 R /MediaBox [0 0 595 842] /Resources << /Font << /F1 3 0 R >> $img >> /Contents ${id + 1} 0 R >>');
    final c = StringBuffer();
    if (scanned) c.write('q 560 0 0 800 18 20 cm /Im0 Do Q\n');
    // invisible text layer (render mode 3) for scanned, visible otherwise
    for (var line = 0; line < 40; line++) {
      final words = List.generate(10, (_) => _words[rnd.nextInt(_words.length)]).join(' ');
      c.write('BT ${scanned ? '3 Tr ' : ''}/F1 10 Tf 18 ${820 - line * 20} Td (p${i + 1} l${line + 1} $words) Tj ET\n');
    }
    stream(id + 1, '', zlib.encode(latin1.encode(c.toString())));
    if (scanned) {
      const w = 320, h = 480;
      final px = Uint8List(w * h);
      for (var p = 0; p < px.length; p++) {
        px[p] = rnd.nextInt(256);
      }
      stream(id + 2, '/Type /XObject /Subtype /Image /Width $w /Height $h /ColorSpace /DeviceGray /BitsPerComponent 8 /Filter /FlateDecode', zlib.encode(px));
    } else {
      obj(id + 2, 'null');
    }
  }
  final maxId = 4 + pageCount * stride;
  final xref = out.length;
  text('xref\n0 $maxId\n0000000000 65535 f \n');
  for (var id = 1; id < maxId; id++) {
    text('${(offsets[id] ?? 0).toString().padLeft(10, '0')} 00000 n \n');
  }
  text('trailer\n<< /Size $maxId /Root 1 0 R >>\nstartxref\n$xref\n%%EOF\n');
  await file.writeAsBytes(out.takeBytes());
}
