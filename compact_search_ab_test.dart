// A/B: PdfTextSearchSession(useCompactText: false/true) on real PDFium. Not for commit.
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdfrx/pdfrx.dart';

const pages = int.fromEnvironment('PAGES', defaultValue: 400);
const repeats = int.fromEnvironment('REPEATS', defaultValue: 5);

Future<File> makePdf(Directory dir) async {
  final doc = pw.Document();
  const filler = 'lorem ipsum dolor sit amet consectetur adipiscing elit sed do eiusmod tempor ';
  for (var p = 0; p < pages; p++) {
    final rare = p % 100 == 37 ? ' zebracorn ' : ' ';
    doc.addPage(pw.Page(build: (_) => pw.Column(children: [
      for (var l = 0; l < 40; l++) pw.Text('${l == 20 ? rare : ''}$filler page $p line $l common', style: const pw.TextStyle(fontSize: 8)),
    ])));
  }
  final f = File('${dir.path}/ab.pdf');
  await f.writeAsBytes(await doc.save());
  return f;
}

var runCounter = 0;
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory dir;
  late File pdf;
  final orig = Pdfrx.pdfiumModulePath;
  setUpAll(() async {
    Pdfrx.pdfiumModulePath = File('build/native_assets/linux/libpdfium.so').absolute.path;
    dir = await Directory.systemTemp.createTemp('ab');
    pdf = await makePdf(dir);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'), (_) async => dir.path);
  });
  tearDownAll(() => Pdfrx.pdfiumModulePath = orig);

  Future<(int, int, List<String>)> run(WidgetTester tester, bool compact, String word, {bool twice = false}) async {
    final controller = PdfViewerController();
    final copy = (await tester.runAsync(() => pdf.copy('${dir.path}/run_${runCounter++}.pdf')))!;
    final ref = PdfDocumentRefFile(copy.path, useProgressiveLoading: false);
    final listenable = ref.resolveListenable();
    final release = listenable.addListener(() {});
    await tester.runAsync(listenable.load);
    await tester.pumpWidget(MaterialApp(home: SizedBox(width: 800, height: 600,
        child: PdfViewer(ref, key: UniqueKey(), controller: controller))));
    for (var i = 0; i < 300 && !controller.isReady; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
      await tester.pump();
    }
    // ignore: avoid_print
    print('ready=${controller.isReady} compact=$compact');
    expect(controller.isReady, isTrue);
    final session = PdfTextSearchSession(controller, useCompactText: compact);
    Future<int> search(String w) async {
      final sw = Stopwatch()..start();
      await tester.runAsync(() async {
        session.startTextSearch(w, goToFirstMatch: false, searchImmediately: true);
        for (var i = 0; i < 60000 && !session.isSearchComplete; i++) {
          await Future<void>.delayed(const Duration(milliseconds: 1));
        }
      });
      // ignore: avoid_print
      print('search $w complete=${session.isSearchComplete} matches=${session.matches.length} us=${sw.elapsedMicroseconds}');
      expect(session.isSearchComplete, isTrue);
      return sw.elapsedMicroseconds;
    }
    final t1 = await search(word);
    final m = [for (final r in session.matches) '${r.pageNumber}:${r.bounds}'];
    var t2 = 0;
    if (twice) t2 = await search('consectetur page 1 line 3 ');
    session.dispose();
    await tester.pumpWidget(const SizedBox());
    final loaded = listenable.document;
    release();
    if (loaded != null) await tester.runAsync(loaded.dispose);
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    return (t1, t2, m);
  }

  for (final word in ['zebracorn', 'common']) {
    testWidgets('A/B $word', (tester) async {
      await tester.runAsync(pdfrxFlutterInitialize);
      final res = <bool, List<int>>{false: [], true: []};
      final res2 = <bool, List<int>>{false: [], true: []};
      List<String>? base;
      for (var r = 0; r < repeats; r++) {
        for (final compact in r.isEven ? [false, true] : [true, false]) {
          final (t, t2, m) = await run(tester, compact, word, twice: true);
          base ??= m;
          expect(m, base, reason: 'results must be identical');
          res[compact]!.add(t);
          res2[compact]!.add(t2);
        }
      }
      String med(List<int> l) { final s = [...l]..sort(); return (s[s.length ~/ 2] / 1000).toStringAsFixed(1); }
      // ignore: avoid_print
      print('RESULT pages=$pages word=$word matches=${base!.length} first-search ms median: full=${med(res[false]!)} compact=${med(res[true]!)} | second-search: full=${med(res2[false]!)} compact=${med(res2[true]!)} raw=$res $res2');
    }, timeout: const Timeout(Duration(minutes: 20)));
  }
}
