// מדידה מקומית בלבד (pdfmem30) — לא ל-PR.
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:pdfrx_engine/pdfrx_engine.dart';

double _rss(String k) {
  final l = File('/proc/self/status').readAsLinesSync().firstWhere((l) => l.startsWith('$k:'));
  return int.parse(l.split(RegExp(r'\s+'))[1]) / 1024;
}

void main() {
  test('pdfium open/render/close cycles', () async {
    await pdfrxInitialize();
    final files = Platform.environment['PDFS']!.split(',');
    final cycles = int.parse(Platform.environment['CYCLES'] ?? '10');
    final keep = Platform.environment['KEEP'] == '1';
    final kept = <PdfDocument>[];
    print('init anon=${_rss('RssAnon').toStringAsFixed(1)}');
    for (var c = 1; c <= cycles; c++) {
      for (final f in files) {
        final doc = await PdfDocument.openFile(f);
        for (var i = 0; i < 5 && i < doc.pages.length; i++) {
          final page = doc.pages[i];
          final w = 1400, h = (1400 * page.height / page.width).round();
          final img = await page.render(fullWidth: w.toDouble(), fullHeight: h.toDouble(), width: w, height: h);
          final Uint8List px = img!.pixels;
          expect(px.length, w * h * 4);
          img.dispose();
          await page.loadText();
        }
        if (keep) { kept.add(doc); } else { await doc.dispose(); }
      }
      print('cycle_$c anon=${_rss('RssAnon').toStringAsFixed(1)} rss=${_rss('VmRSS').toStringAsFixed(1)}');
    }
  }, timeout: const Timeout(Duration(minutes: 20)));
}
