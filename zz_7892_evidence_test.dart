import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/library/view/library_rows.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';

import '../../test_helpers/memory_cache_provider.dart';

void main() {
  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });
  for (final width in [300.0, 440.0]) {
    for (final scale in [1.0, 1.3]) {
      for (final title in ['מחשבת ישראל', 'ספרות עזר ומילונים לחקר הלשון העברית']) {
        testWidgets('row $title w=$width scale=$scale', (tester) async {
          final category = Category(
            title: title,
            description: 'תיאור',
            shortDescription: '',
            order: 1,
            subCategories: [],
            books: [],
            parent: null,
          );
          final root = Library(categories: [category]);
          category.parent = root;
          await tester.pumpWidget(
            MaterialApp(
              home: MediaQuery(
                data: MediaQueryData(textScaler: TextScaler.linear(scale)),
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: Material(
                    child: Center(
                      child: SizedBox(
                        width: width,
                        child: LibraryCategoryRow(
                          category: category,
                          isExpanded: false,
                          onTap: () {},
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();
          final p = tester.renderObject<RenderParagraph>(
            find.descendant(of: find.byType(LibraryCategoryRow), matching: find.text(title)).first,
          );
          final lines = p.getBoxesForSelection(TextSelection(baseOffset: 0, extentOffset: title.length)).map((b) => b.top.round()).toSet().length;
          // ignore: avoid_print
          print('EVID $title w=$width scale=$scale lines=$lines exceeded=${p.didExceedMaxLines} textW=${p.size.width.toStringAsFixed(1)}');
          expect(tester.takeException(), isNull);
        });
      }
    }
  }
}
