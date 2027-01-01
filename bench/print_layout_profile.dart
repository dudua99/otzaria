import 'dart:developer' as dev;
import 'dart:io';
import 'package:vm_service/vm_service.dart' as vm;
import 'package:vm_service/vm_service_io.dart';
import 'dart:isolate';
import 'dart:math';

import 'package:opentype_shaper/opentype_shaper.dart';
import 'package:otzaria/printing/shaped_text/pdf_shaped_font.dart';
import 'package:otzaria/printing/shaped_text/shaped_text_layout.dart';
import 'package:otzaria/printing/shaped_text/shaped_text_widget.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

const _words = ['שָׁלוֹם','בָּרוּךְ','גָּדוֹל','חָכְמָה','מְלָאכָה','תִּפְאֶרֶת','אֱמוּנָה','יְשׁוּעָה','וַיֹּאמֶר','אֱלֹהִים'];

Future<void> main() async {
  {
    final primaryBytes = File('fonts/TaameyDavidCLM-Medium.ttf').readAsBytesSync();
    final fallbackBytes = File('fonts/NotoSerifHebrew-VariableFont_wdth,wght.ttf').readAsBytesSync();
    final rnd = Random(1);
    final n = int.parse(Platform.environment['N'] ?? '2000');
    final blocks = [for (var i = 0; i < n; i++) List.generate(20 + rnd.nextInt(80), (j) => _words[rnd.nextInt(_words.length)]).join(' ')];
    final primary = ShaperFont.register(primaryBytes);
    final fallback = ShaperFont.register(fallbackBytes);
    final info = await dev.Service.getInfo();
    final uri = info.serverWebSocketUri!;
    final svc = await vmServiceConnectUri(uri.toString());
    final iso = dev.Service.getIsolateId(Isolate.current)!;
    print(await svc.setFlag('profiler','true')); await svc.setFlag('profile_period','500');
    await svc.clearCpuSamples(iso);
    final sw = Stopwatch()..start();
    final font = pw.Font.ttf(primaryBytes.buffer.asByteData());
    final fb = pw.Font.ttf(fallbackBytes.buffer.asByteData());
    final tFont = sw.elapsedMilliseconds;
    final doc = pw.Document(pageMode: PdfPageMode.outlines, compress: Platform.environment['NOC'] == null);
    final shaped = [
      PdfShapedFont(doc.document, shaper: primary, fontBytes: primaryBytes),
      PdfShapedFont(doc.document, shaper: fallback, fontBytes: fallbackBytes),
    ];
    var builds = 0;
    doc.addPage(pw.MultiPage(
      theme: pw.ThemeData.withFont(base: font, fontFallback: [fb]),
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      textDirection: pw.TextDirection.rtl,
      maxPages: 1000000,
      margin: const pw.EdgeInsets.all(40),
      pageFormat: PdfPageFormat.a4,
      header: (c) => pw.Text('ספר', style: pw.Theme.of(c).defaultTextStyle.copyWith(color: PdfColors.grey)),
      build: (c) { builds++; return [for (final t in blocks) pw.Padding(padding: const pw.EdgeInsets.all(8), child: ShapedText(t, fonts: shaped, fontSize: 14, align: ShapedTextAlign.justify, heightFactor: 1.35))]; },
    ));
    final tBuild = sw.elapsedMilliseconds;
    final bytes = await doc.save();
    final tSave = sw.elapsedMilliseconds;
    if (Platform.environment['OUTPDF'] != null) File(Platform.environment['OUTPDF']!).writeAsBytesSync(bytes);
    final samples = await svc.getCpuSamples(iso, 0, 1<<62);
    final excl = <String,int>{}; final incl = <String,int>{};
    String nm(int i){ final f = samples.functions![i].function; final r = f is vm.FuncRef ? '${f.owner is vm.ClassRef ? (f.owner as vm.ClassRef).name : ''}.${f.name}' : (f is vm.NativeFunction ? 'native:${f.name}' : '$f'); return r; }
    for (final smp in samples.samples!) { final st = smp.stack!; if (st.isEmpty) continue; excl.update(nm(st.first), (v)=>v+1, ifAbsent: ()=>1); for (final k in st.map(nm).toSet()) { incl.update(k, (v)=>v+1, ifAbsent: ()=>1);} }
    final tot = samples.samples!.length;
    print('samples=$tot');
    for (final e in (excl.entries.toList()..sort((a,b)=>b.value-a.value)).take(25)) print('EXCL ${(100*e.value/tot).toStringAsFixed(1)}% ${e.key}');
    for (final e in (incl.entries.toList()..sort((a,b)=>b.value-a.value)).take(60)) print('INCL ${(100*e.value/tot).toStringAsFixed(1)}% ${e.key}');
    // pure shaping cost
    final sw2 = Stopwatch()..start();
    final lay = ShapedTextLayout(fonts: [primary, fallback], fontSize: 14, align: ShapedTextAlign.justify, heightFactor: 1.35);
    for (final t in blocks) { lay.layout(t, maxWidth: 499); }
    print('fontParse=${tFont}ms N=$n builds=$builds addPage=${tBuild}ms save(total)=${tSave}ms bytes=${bytes.length} pages=${doc.document.pdfPageList.pages.length} pureLayout=${sw2.elapsedMilliseconds}ms');
  }
  exit(0);
}
