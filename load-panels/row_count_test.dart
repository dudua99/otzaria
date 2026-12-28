import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/library/view/library_rows.dart';
import 'package:otzaria/library/models/library.dart';

int count(Element root) {
  var n = 0;
  void visit(Element e) {
    n++;
    e.visitChildren(visit);
  }
  visit(root);
  return n;
}

void main() {
  testWidgets('row composition', (tester) async {
    final lib = Library(categories: []);
    final cat = Category(
      title: 'תנ"ך',
      description: 'תיאור ארוך של התיקייה',
      shortDescription: '',
      order: 1,
      subCategories: [],
      books: [],
      parent: lib,
    );
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: 400,
          child: LibraryCategoryRow(
            category: cat,
            onTap: () {},
            isExpanded: false,
          ),
        ),
      ),
    ));
    final row = tester.element(find.byType(LibraryCategoryRow));
    // ignore: avoid_print
    print('category row elements: ${count(row)}');
    final parts = <String, Finder>{
      'info button': find.byType(InkWell),
    };
    void dump(Element e, int depth) {
      final n = count(e);
      if (n < 8 || depth > 40) return;
      // ignore: avoid_print
      print('${'  ' * (depth ~/ 3)}${e.widget.runtimeType} $n');
      e.visitChildren((c) => dump(c, depth + 1));
    }
    dump(row, 0);
    parts.clear();
  });
}
