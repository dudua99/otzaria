import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/widgets.dart' show Characters;
import 'package:pdf/pdf.dart' as pdf;
// ignore: depend_on_referenced_packages
import 'package:pdfrx_engine/pdfrx_engine.dart';
// ignore: implementation_imports
import 'package:pdfrx/src/widgets/internals/text_selection_index.dart';
import 'package:test/test.dart';

const words = ['רשב"א', 'על', 'בבא', 'בתרא', 'אמר', 'רבי', 'יוחנן', 'שמעון', 'גזל', 'וזה'];

Future<void> writePdf(File out, String fontPath, double size, {bool separate = false, double gapPt = 6}) async {
  final doc = pdf.PdfDocument();
  final font = pdf.PdfTtfFont(doc, ByteData.sublistView(File(fontPath).readAsBytesSync()));
  final page = pdf.PdfPage(doc, pageFormat: pdf.PdfPageFormat.a4);
  final g = page.getGraphics();
  if (!separate) {
    final text = words.join(' ');
    final visual = Characters(text).toList().reversed.join();
    final left = 540 - font.stringMetrics(visual).advanceWidth * size;
    g.drawString(font, size, visual, left, 700);
  } else {
    var right = 540.0;
    for (final w in words) {
      final visual = Characters(w).toList().reversed.join();
      final width = font.stringMetrics(visual).advanceWidth * size;
      g.drawString(font, size, visual, right - width, 700);
      right -= width + gapPt;
    }
  }
  File(out.path).writeAsBytesSync(await doc.save());
}

void main() {
  test('probe', () async {
    Pdfrx.pdfiumModulePath = File('build/native_assets/linux/libpdfium.so').absolute.path;
    final dir = Directory.systemTemp.createTempSync('p8332');
    await pdfrxInitialize(tmpPath: dir.path);
    for (final (f, sep, gp) in [('fonts/FrankRuehlCLM-Medium.ttf', true, 6.0), ('fonts/FrankRuehlCLM-Medium.ttf', true, 3.0), ('fonts/Tinos-Regular.ttf', true, 1.5)]) {
      final file = File('${dir.path}/a.pdf');
      await writePdf(file, f, 20, separate: sep, gapPt: gp);
      final docu = await PdfDocument.openFile(file.path);
      final pt = await docu.pages[0].loadStructuredText();
      final full = pt.fullText;
      print('== $f sep=$sep gap=$gp fullText="${full.replaceAll('\n', '⏎')}" len=${full.length} rects=${pt.charRects.length}');
      for (var i = 0; i < full.length; i++) {
        final r = pt.charRects[i];
        print('  $i "${full[i]}" L=${r.left.toStringAsFixed(2)} R=${r.right.toStringAsFixed(2)} T=${r.top.toStringAsFixed(1)} B=${r.bottom.toStringAsFixed(1)}');
      }
      final index = TextSelectionIndex(pt.charRects);
      // select each word by dragging from its first (rightmost) letter to positions after its last letter
      var pos = 0;
      for (final w in words) {
        final start = full.indexOf(w, pos);
        if (start < 0) { print('  word $w not found'); continue; }
        pos = start + w.length;
        final last = pt.charRects[start + w.length - 1];
        final nextIdx = start + w.length + 1; // after space
        if (nextIdx >= full.length) continue;
        final next = pt.charRects[nextIdx];
        final y = (last.top + last.bottom) / 2;
        final aIdx = index.nearest(pt.charRects, PdfPoint(pt.charRects[start].right - 1, y), maximumDistance: 8)!;
        final gap = last.left - next.right; // RTL: next word is to the left
        final res = <String>[];
        for (final (label, x) in [
          ('lastMid', (last.left + last.right) / 2),
          ('lastEdge', last.left),
          ('gap25', last.left - gap * .25),
          ('gap50', last.left - gap * .5),
          ('gap75', last.left - gap * .75),
          ('nextEdge', next.right),
          ('next+1', next.right - 1),
        ]) {
          final b = index.nearest(pt.charRects, PdfPoint(x, y), maximumDistance: 8);
          final sel = b == null ? '<null>' : pt.getRangeFromAB(aIdx, b).text;
          res.add('$label="$sel"');
        }
        print('  [$w] gap=${gap.toStringAsFixed(2)} ${res.join(' ')}');
      }
      await docu.dispose();
    }
  });
}
