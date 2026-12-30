// temporary proof for flaky30 (not committed): a slow anchors reader.
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/utils/file/page_converter.dart';

import 'helpers/find_ref_format_harness.dart';

void main() {
  setUpAll(setUpFormatTests);
  setUp(resetFormatTest);
  formatTestWidgets('slow anchors reader (1.5 s)', (tester) async {
    final pair = formatPair();
    pdfAnchorsReaderForTesting = (_) async {
      await Future<void>.delayed(const Duration(milliseconds: 1500));
      return formatAnchors;
    };
    final tabs = await showFormatResults(
      tester,
      results: [formatRef(pair)],
      library: Library(categories: [pair.category]),
    );
    await tester.tap(find.byTooltip('פתח בתצוגת PDF'));
    await pumpFormatUntil(tester, () => tabs.opens.isNotEmpty);
    expect(tabs.opens.single.tab, isA<PdfBookTab>());
  });
}
