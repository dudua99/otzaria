import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';
import 'package:otzaria/widgets/smart_text/text_renderer_service.dart';
import 'package:otzaria/widgets/smart_text/render_settings.dart';

String line(int n, int seed) {
  const words = ['בְּרֵאשִׁ֖ית', 'בָּרָ֣א', 'אֱלֹהִ֑ים', 'אֵ֥ת', 'הַשָּׁמַ֖יִם', 'וְאֵ֥ת', 'הָאָֽרֶץ׃', '<b>רש"י</b>', '<small>(א)</small>', 'אָמַר', 'רַבִּי', 'יִצְחָק'];
  final b = StringBuffer('$seed ');
  var i = seed;
  while (b.length < n) { b.write(words[i++ % words.length]); b.write(' '); }
  return b.toString();
}

void main() {
  testWidgets('cost', (tester) async {
    const settings = RenderSettings();
    for (final n in [200, 1000, 5000]) {
      const reps = 400;
      final lines = [for (var i = 0; i < reps * 2; i++) line(n, i)];
      // warm
      for (var i = 0; i < 50; i++) { TextRendererService.processText(line(n, 100000 + i), settings); }
      final sw = Stopwatch()..start();
      final processed = <String>[];
      for (var i = 0; i < reps; i++) { processed.add(TextRendererService.processText(lines[i], settings)); }
      final tProcess = sw.elapsedMicroseconds / reps;
      sw..reset()..start();
      for (var i = 0; i < reps; i++) {
        final s = TextRendererService.stripHtml(lines[i]);
        final r = TextRendererService.stripHtml(processed[i]);
        sha256.convert(utf8.encode(s)).toString();
        sha256.convert(utf8.encode(r)).toString();
      }
      final tSync = sw.elapsedMicroseconds / reps;
      sw..reset()..start();
      for (var i = 0; i < reps; i++) {
        syncReaderSectionForPlugins(bookId: 'b$n', sectionIndex: i, rawSourceHtml: lines[i], processedHtml: processed[i], renderingSignature: settings);
      }
      final tFull = sw.elapsedMicroseconds / reps;
      await tester.pump();
      // ignore: avoid_print
      print('len=$n processText=${tProcess.toStringAsFixed(1)}us strip+hash=${tSync.toStringAsFixed(1)}us syncCall(build part)=${tFull.toStringAsFixed(1)}us');
    }
  });
}
