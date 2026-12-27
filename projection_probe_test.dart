import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:otzaria/text_book/view/text_correction_editor.dart';
import 'package:otzaria/widgets/smart_text/render_settings.dart';
import 'package:otzaria/widgets/smart_text/text_renderer_service.dart';

void main() {
  test('probe', () {
    final lines = (jsonDecode(File('/tmp/w8332/rashba.json').readAsStringSync()) as List).cast<String>();
    for (final settings in const [RenderSettings(removeNikud: true), RenderSettings(removeNikud: true, removeTeamim: true), RenderSettings(removePunctuation: true), RenderSettings(removeTeamim: true)]) {
    print('settings nikud=${settings.removeNikud} teamim=${settings.removeTeamim} punct=${settings.removePunctuation}');
    var ok = 0, nul = 0, bad = 0;
    for (var li = 0; li < lines.length; li++) {
      final line = lines[li];
      final text = html_parser.parseFragment(TextRendererService.projectSource(line, settings).html).text ?? '';
      final words = RegExp(r'\S+').allMatches(text).toList();
      for (final w in words) {
        final r = projectCorrectionSelection(
          originalLine: line,
          selection: (text: text, start: w.start, end: w.end),
          settings: settings,
        );
        if (r == null) { nul++; continue; }
        final t = r.correction.target;
        if (t.trim() != w.group(0)) {
          bad++;
          if (bad < 15) print('L$li word=[${w.group(0)}] target=[$t]');
        } else ok++;
      }
      // also buildCorrectionTemplate
    }
    print('ok=$ok null=$nul bad=$bad');
    ok = 0; nul = 0; bad = 0;
    }
  });
}
