import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/widgets/personal_note_editor.dart';

/// מדידה ל-#5131 חלק 2: פריסה של פסקה אחת ענקית בעורך ההערה, מול אותו
/// אורך בפסקאות של 200 תווים. גופן הבדיקות מהיר מגופן אמיתי: היחס חשוב.
void main() {
  setUpAll(() async {
    final bytes = File(
      'fonts/NotoSerifHebrew-VariableFont_wdth,wght.ttf',
    ).readAsBytesSync();
    await (FontLoader('NotoHeb')
          ..addFont(Future.value(ByteData.sublistView(bytes))))
        .load();
  });
  String text(int chars, {required bool paragraphs}) {
    const word = 'והיה כי תבואו אל הארץ ';
    final b = StringBuffer();
    var sinceBreak = 0;
    while (b.length < chars) {
      if (paragraphs && sinceBreak >= 200) {
        b.write('\n');
        sinceBreak = 0;
      }
      b.write(word);
      sinceBreak += word.length;
    }
    return b.toString().substring(0, chars);
  }

  for (final size in [10000, 50000]) {
    for (final paragraphs in [false, true]) {
      testWidgets('layout $size chars, paragraphs=$paragraphs', (
        tester,
      ) async {
        tester.view.physicalSize = const Size(900, 700);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final controller = buildPersonalNoteEditorController(
          initialContent: text(size, paragraphs: paragraphs),
          initialFormat: PersonalNoteContentFormat.plain,
        );
        final open = Stopwatch()..start();
        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData(fontFamily: 'NotoHeb'),
            home: Scaffold(
              body: PersonalNoteEditorBody(
                controller: controller,
                focusNode: FocusNode(),
                scrollController: ScrollController(),
                autofocus: false,
                linkableNotes: const [],
              ),
            ),
          ),
        );
        open.stop();
        final quillController = controller.quillController;
        final typing = <int>[];
        for (var i = 0; i < 5; i++) {
          final sw = Stopwatch()..start();
          quillController.replaceText(
            quillController.document.length - 1,
            0,
            'א',
            null,
          );
          await tester.pump();
          sw.stop();
          typing.add(sw.elapsedMicroseconds);
        }
        typing.sort();
        final lines = find
            .byWidgetPredicate(
              (w) => w.runtimeType.toString() == 'EditableTextLine',
              skipOffstage: false,
            )
            .evaluate()
            .length;
        // ignore: avoid_print
        print(
          'HL\tchars=$size\tparagraphs=$paragraphs\topen_us=${open.elapsedMicroseconds}\t'
          'keystroke_median_us=${typing[2]}\tline_widgets=$lines',
        );
        quill.QuillController; // keep import used
      });
    }
  }
}
