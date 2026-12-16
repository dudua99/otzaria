import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:pdfrx/pdfrx.dart';

import '../../test_helpers/memory_cache_provider.dart';

const _chapter = PdfOutlineNode(title: 'פרק א', dest: null, children: []);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  final book = PdfBook(title: 'ספר', path: '/a.pdf');

  PdfBookTab open({bool openLeftPane = true, String searchText = ''}) {
    final tab = PdfBookTab(
      book: book,
      pageNumber: 1,
      openLeftPane: openLeftPane,
      searchText: searchText,
    );
    addTearDown(tab.dispose);
    return tab;
  }

  test('פתיחה חדשה של PDF בלי תוכן עניינים סוגרת את חלונית הניווט פעם אחת '
      '(issue #6155)', () {
    final tab = open();
    expect(tab.shouldCloseLeftPaneForOutline(null), isFalse);
    expect(tab.shouldCloseLeftPaneForOutline(const []), isTrue);
    expect(tab.shouldCloseLeftPaneForOutline(const []), isFalse);
  });

  test('PDF עם תוכן עניינים משאיר את החלונית פתוחה', () {
    final tab = open();
    expect(tab.shouldCloseLeftPaneForOutline(const [_chapter]), isFalse);
    expect(tab.shouldCloseLeftPaneForOutline(const []), isFalse);
  });

  test('לא סוגרים כשהחלונית סגורה, כשיש חיפוש או אחרי שהמשתמש סגר', () {
    expect(
      open(openLeftPane: false).shouldCloseLeftPaneForOutline(const []),
      isFalse,
    );
    expect(
      open(searchText: 'מילה').shouldCloseLeftPaneForOutline(const []),
      isFalse,
    );
    final closedByUser = open()..showLeftPane.value = false;
    expect(closedByUser.shouldCloseLeftPaneForOutline(const []), isFalse);
  });

  test('טאב משוחזר או משוכפל שומר את מצב החלונית השמור', () {
    final restored = PdfBookTab.fromJson(open().toJson());
    addTearDown(restored.dispose);
    expect(restored.showLeftPane.value, isTrue);
    expect(restored.shouldCloseLeftPaneForOutline(const []), isFalse);

    final clone = open().clone() as PdfBookTab;
    addTearDown(clone.dispose);
    expect(clone.shouldCloseLeftPaneForOutline(const []), isFalse);
  });
}
