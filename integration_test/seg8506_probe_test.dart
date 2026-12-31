// בדיקה זמנית (לא ל-PR): הבורר של המקומות ב-VERDICT בגופן האמיתי של Windows
// (Segoe UI, ערכת האפליקציה), לפני (dev) ואחרי (הענף). אותו קובץ רץ על שניהם.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/theme/app_theme_data.dart';
import 'package:otzaria/widgets/controls/segmented_control.dart';
import 'package:path/path.dart' as p;

const _out = String.fromEnvironment('SEG_OUT');
const _label = String.fromEnvironment('SEG_LABEL', defaultValue: 'x');

typedef Site = ({
  String name,
  List<String> labels,
  bool tile,
  bool expand,
  int ml,
  bool two,
});

const List<Site> sites = [
  (
    name: 'crash_prompt_dialog',
    labels: ['שאל אותי', 'תמיד לשלוח אוטומטית', 'אל תשאל שוב'],
    tile: false,
    expand: true,
    ml: 1,
    two: false,
  ),
  (
    name: 'personal_note_link_dialog',
    labels: ['הדבקת קישור', 'קישור להערה', 'קישור לספר'],
    tile: false,
    expand: true,
    ml: 1,
    two: false,
  ),
  (
    name: 'tikkun_export_layout',
    labels: ['עמודים מקוריים', 'זרימה רציפה'],
    tile: false,
    expand: true,
    ml: 1,
    two: false,
  ),
  (
    name: 'tikkun_export_columns',
    labels: ['שני הטורים', 'סת"ם בלבד', 'מנוקד בלבד'],
    tile: false,
    expand: true,
    ml: 1,
    two: false,
  ),
  (
    name: 'books_list_dialog',
    labels: ['ספרייה 8372', 'אישיים 12'],
    tile: false,
    expand: true,
    ml: 1,
    two: false,
  ),
  (
    name: 'text_display_target',
    labels: ['גוף הספר', 'מפרשים'],
    tile: true,
    expand: true,
    ml: 2,
    two: true,
  ),
  (
    name: 'text_display_view',
    labels: ['רגילה', 'תצוגת טורים'],
    tile: true,
    expand: true,
    ml: 2,
    two: true,
  ),
  (
    name: 'text_correction_editor',
    labels: ['טקסט מוצע', 'מחיקת הקטע'],
    tile: false,
    expand: true,
    ml: 1,
    two: false,
  ),
  (
    name: 'page_shape_scope',
    labels: ['ספר זה', 'שולחן עבודה זה', 'גלובלי'],
    tile: true,
    expand: true,
    ml: 2,
    two: true,
  ),
];

const widths = [200.0, 240.0, 280.0, 318.0, 360.0, 480.0];

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('seg8506 real font', timeout: Timeout.none, (tester) async {
    Directory(_out).createSync(recursive: true);
    final theme = AppThemeData.light(
      ColorScheme.fromSeed(seedColor: const Color(0xFF805610)),
      compactMenuMode: false,
    );
    final tsv = StringBuffer();
    final keys = [for (final _ in widths) GlobalKey()];
    final shotKey = GlobalKey();
    for (final site in sites) {
      for (final scale in [1.0, 1.3]) {
        await tester.pumpWidget(
          MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: theme,
            home: MediaQuery(
              data:
                  MediaQueryData.fromView(
                    binding.platformDispatcher.views.first,
                  ).copyWith(
                    textScaler: TextScaler.linear(scale),
                  ),
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Scaffold(
                  body: SingleChildScrollView(
                    child: SingleChildScrollView(
                      // רוחב לא חסום: חלון הבדיקה צר, וכל רוחב נמדד כמו שהוא.
                      scrollDirection: Axis.horizontal,
                      child: RepaintBoundary(
                        key: shotKey,
                        child: ColoredBox(
                          color: theme.colorScheme.surface,
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('${site.name} ×$scale ($_label)'),
                                for (var i = 0; i < widths.length; i++) ...[
                                  const SizedBox(height: 10),
                                  Text('${widths[i].toInt()}'),
                                  SizedBox(
                                    key: keys[i],
                                    width: widths[i],
                                    child: AppSegmentedControl<int>(
                                      expandToFillWidth: site.expand,
                                      maxLabelLines: site.ml,
                                      twoRowsWhenClipped: site.two,
                                      height: site.tile ? 40 : null,
                                      options: [
                                        for (
                                          var j = 0;
                                          j < site.labels.length;
                                          j++
                                        )
                                          SegmentOption(
                                            value: j,
                                            label: site.labels[j],
                                          ),
                                      ],
                                      currentValue: 0,
                                      onChanged: (_) {},
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        tester.takeException();
        for (var i = 0; i < widths.length; i++) {
          final inside = find.descendant(
            of: find.byKey(keys[i]),
            matching: find.byType(RichText),
          );
          final rows = find
              .descendant(
                of: find.byKey(keys[i]),
                matching: find.byType(SegmentedButton<int>),
              )
              .evaluate()
              .length;
          var cut = false, broken = false;
          for (final para in tester.renderObjectList<RenderParagraph>(inside)) {
            if (para.didExceedMaxLines) cut = true;
            if (para.size.width <
                para.getMinIntrinsicWidth(double.infinity) - 0.01)
              broken = true;
          }
          final state = broken ? 'broken' : (cut ? 'cut' : 'fine');
          final real = tester.getSize(find.byKey(keys[i])).width.round();
          tsv.writeln(
            '${site.name}\t$scale\t${widths[i].toInt()}\t$_label\t$state\t$rows\t$real',
          );
        }
        final boundary = tester.renderObject<RenderRepaintBoundary>(
          find.byKey(shotKey),
        );
        final image = await boundary.toImage(pixelRatio: 1.5);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File(p.join(_out, '$_label-${site.name}-x$scale.png'))
            .writeAsBytesSync(bytes!.buffer.asUint8List());
      }
    }
    File(p.join(_out, 'table-$_label.tsv')).writeAsStringSync(tsv.toString());
    // ignore: avoid_print
    print('SEG done ${tsv.length}');
  });
}
