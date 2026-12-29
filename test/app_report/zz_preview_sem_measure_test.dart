import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/app_report/view/widgets/app_report_preview_section.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';

import '../test_helpers/memory_cache_provider.dart';

void main() {
  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  for (final expanded in [false, true]) {
    testWidgets('MEASURE report preview semantics, expanded=$expanded', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      final errorLog = List.generate(
        2500,
        (i) => '2026-12-04T10:00:00 | ERROR | something failed at line $i '
            'with a long message and a stack frame package:otzaria/x.dart',
      ).join('\n');
      final diagnostics = {
        for (var i = 0; i < 1500; i++) 'key$i': {'a': i, 'b': 'value $i'},
      };
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: AppReportPreviewSection(
                diagnostics: diagnostics,
                errorLog: errorLog,
                includeDiagnostics: true,
                includeErrorLog: true,
                onDiagnosticsChanged: (_) {},
                onErrorLogChanged: (_) {},
              ),
            ),
          ),
        ),
      );
      if (expanded) {
        await tester.tap(
          find.byKey(const ValueKey('app-report-toggle-preview')),
        );
        await tester.pumpAndSettle();
      }
      final root = tester.binding.renderViews.first;
      var walked = 0;
      void walk(RenderObject r) {
        walked++;
        r.visitChildrenForSemantics(walk);
      }

      walk(root);
      var nodes = 0;
      var labelChars = 0;
      void count(SemanticsNode n) {
        nodes++;
        labelChars += n.label.length + n.value.length;
        n.visitChildren((c) {
          count(c);
          return true;
        });
      }

      count(root.owner!.semanticsOwner!.rootSemanticsNode!);
      // ignore: avoid_print
      print(
        'MEASURE expanded=$expanded errorLogChars=${errorLog.length} '
        'walked=$walked semanticsNodes=$nodes labelChars=$labelChars',
      );
      handle.dispose();
    });
  }
}
