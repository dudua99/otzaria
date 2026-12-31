import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pdf/pdf.dart' as pdf;
import 'package:pdfrx/pdfrx.dart';
// ignore: implementation_imports
import 'package:pdfrx/src/widgets/interactive_viewer.dart' as iv;

const words = ['רשב"א', 'על', 'בבא', 'בתרא', 'אמר', 'רבי', 'יוחנן', 'שמעון', 'גזל', 'וזה'];

Future<Uint8List> makePdf(String fontPath, {required bool separate, double gapPt = 6}) {
  final doc = pdf.PdfDocument();
  final font = pdf.PdfTtfFont(doc, ByteData.sublistView(File(fontPath).readAsBytesSync()));
  final page = pdf.PdfPage(doc, pageFormat: pdf.PdfPageFormat.a4);
  final g = page.getGraphics();
  String vis(String t) => Characters(t).toList().reversed.join();
  if (!separate) {
    final v = vis(words.join(' '));
    g.drawString(font, 20, v, 540 - font.stringMetrics(v).advanceWidth * 20, 700);
  } else {
    var right = 540.0;
    for (final w in words) {
      final v = vis(w);
      final width = font.stringMetrics(v).advanceWidth * 20;
      g.drawString(font, 20, v, right - width, 700);
      right -= width + gapPt;
    }
  }
  return doc.save();
}

void main() {
  for (final (font, sep) in [('fonts/FrankRuehlCLM-Medium.ttf', true), ('fonts/FrankRuehlCLM-Medium.ttf', false), ('fonts/Tinos-Regular.ttf', true)]) {
    for (final scale in [1.0, 1.25, 1.5]) {
    testWidgets('probe $font sep=$sep dpr=$scale', (tester) async {
      tester.view.physicalSize = Size(1000 * scale, 1300 * scale);
      tester.view.devicePixelRatio = scale;
      addTearDown(tester.view.reset);
      Pdfrx.pdfiumModulePath = File('build/native_assets/linux/libpdfium.so').absolute.path;
      final dir = Directory.systemTemp.createTempSync('p8332v');
      const channel = MethodChannel('plugins.flutter.io/path_provider');
      final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, (_) async => dir.path);
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      late PdfDocument document;
      await tester.runAsync(() async {
        await pdfrxFlutterInitialize();
        final file = File('${dir.path}/a.pdf')..writeAsBytesSync(await makePdf(font, separate: sep));
        document = await PdfDocument.openFile(file.path);
      });
      final controller = PdfViewerController();
      var ready = false;
      await tester.pumpWidget(MaterialApp(home: Directionality(textDirection: TextDirection.rtl, child: PdfViewer(
        PdfDocumentRefDirect(document, autoDispose: false),
        controller: controller,
        params: PdfViewerParams(onViewerReady: (_, _) => ready = true, textSelectionParams: const PdfTextSelectionParams(showContextMenuAutomatically: false)),
      ))));
      for (var i = 0; i < 200 && !ready; i++) {
        await tester.pump(const Duration(milliseconds: 20));
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 5)));
      }
      var loaded = false;
      controller.textSelectionDelegate.selectAllText().then((_) => loaded = true);
      for (var i = 0; i < 200 && !loaded; i++) {
        await tester.pump(const Duration(milliseconds: 20));
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 5)));
      }
      late PdfPageText text;
      await tester.runAsync(() async => text = await document.pages.first.loadStructuredText());
      await controller.textSelectionDelegate.clearTextSelection();
      await tester.pump();
      final detector = tester.widgetList<GestureDetector>(find.descendant(of: find.byType(iv.InteractiveViewer), matching: find.byType(GestureDetector))).firstWhere((w) => w.onPanStart != null);
      final page = document.pages.first;
      Offset global(PdfPoint p) => controller.documentToGlobal(p.toOffsetInDocument(page: page, pageRect: controller.layout.pageLayouts.first))!;
      Future<String> drag(PdfPoint a, PdfPoint b) async {
        final s = global(a), e = global(b);
        detector.onPanStart!(DragStartDetails(globalPosition: s, kind: PointerDeviceKind.mouse));
        detector.onPanUpdate!(DragUpdateDetails(globalPosition: e, delta: e - s));
        detector.onPanEnd!(DragEndDetails(globalPosition: e));
        await tester.pump();
        final sel = controller.textSelectionDelegate;
        String? out;
        await tester.runAsync(() async => out = sel.hasSelectedText ? await sel.getSelectedText() : '');
        return out!;
      }
      final full = text.fullText;
      var pos = 0, bad = 0, total = 0;
      final lines = <String>[];
      for (final w in words.take(words.length - 1)) {
        final start = full.indexOf(w, pos);
        pos = start + w.length;
        var nextLetter = pos;
        while (full[nextLetter] == ' ') { nextLetter++; }
        final first = text.charRects[start];
        final last = text.charRects[pos - 1];
        final next = text.charRects[nextLetter];
        final y = (last.top + last.bottom) / 2;
        final from = PdfPoint(first.right - (first.right - first.left) * .25, y);
        final pxPt = 72 / 96 / controller.currentZoom; // 1 logical px in PDF points approx
        final res = <String>[];
        for (final (label, x) in [
          ('lastEdge', last.left),
          ('gapNearLast', last.left - 1 * pxPt),
          ('gapMid', (last.left + next.right) / 2),
          ('gapNearNext', next.right + 1 * pxPt),
          ('next+1px', next.right - 1 * pxPt),
          ('next+2px', next.right - 2 * pxPt),
        ]) {
          final got = await drag(from, PdfPoint(x, y));
          total++;
          final extra = got.replaceAll(' ', '') != w;
          if (extra) bad++;
          res.add('$label="$got"${extra ? "*" : ""}');
        }
        lines.add('[$w] ${res.join(' ')}');
      }
      // double click / long press on each word
      final dbl = <String>[];
      var dblBad = 0;
      pos = 0;
      for (final w in words) {
        final start = full.indexOf(w, pos);
        pos = start + w.length;
        for (final idx in [start, pos - 1]) {
          final r = text.charRects[idx];
          await controller.textSelectionDelegate.clearTextSelection();
          await tester.pump();
          final docPos = PdfPoint((r.left + r.right) / 2, (r.top + r.bottom) / 2).toOffsetInDocument(page: page, pageRect: controller.layout.pageLayouts.first);
          await tester.runAsync(() => controller.textSelectionDelegate.selectWord(docPos));
          for (var i = 0; i < 10; i++) {
            await tester.pump(const Duration(milliseconds: 30));
            await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 5)));
          }
          String? out;
          final sel = controller.textSelectionDelegate;
          await tester.runAsync(() async => out = sel.hasSelectedText ? await sel.getSelectedText() : '');
          if (out!.trim() != w) dblBad++;
          dbl.add('"$out"');
          await tester.pump(const Duration(milliseconds: 500));
        }
      }
      lines.add('DOUBLE bad=$dblBad ${dbl.join(' ')}');
      // ignore: avoid_print
      print('RESULT $font sep=$sep dpr=$scale zoom=${controller.currentZoom.toStringAsFixed(2)} bad=$bad/$total\n${lines.join('\n')}');
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(milliseconds: 500));
      await tester.runAsync(() => document.dispose());
    });
    }
  }
}
