import 'package:flutter/material.dart';
import 'package:positioned_sliver_list/positioned_sliver_list.dart' show SuperListView;
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/widgets/dialogs/input_dialog.dart';
import 'package:otzaria/search/search_scope_preferences.dart';

import '../test_helpers/memory_cache_provider.dart';
import '../search/scope_menu_harness.dart';

final _lib = () => scopeLibrary([
  scopeCategory('תנ״ך', children: [
    scopeCategory('תורה', books: [TextBook(title: 'בראשית', categoryPath: '/תנ״ך/תורה'), TextBook(title: 'שמות', categoryPath: '/תנ״ך/תורה')]),
    scopeCategory('נביאים', books: [TextBook(title: 'יהושע', categoryPath: '/תנ״ך/נביאים')]),
    scopeCategory('כתובים', books: [TextBook(title: 'תהלים', categoryPath: '/תנ״ך/כתובים')]),
  ]),
  scopeCategory('תלמוד בבלי', books: [TextBook(title: 'ברכות', categoryPath: '/תלמוד בבלי'), TextBook(title: 'שבת', categoryPath: '/תלמוד בבלי')]),
]);

final saveButton = find.byKey(const ValueKey('search-scope-save'));
const saveLabel = 'שמור את הבחירה הנוכחית…';

void main() {
  setUp(() async => Settings.init(cacheProvider: MemoryCacheProvider()));

  testWidgets('8706: one folder in one tap from default', (tester) async {
    final page = await ScopeMenuHarness.pump(tester, library: _lib());
    // ignore: avoid_print
    print('PROBE root "כל הספרים" check=${scopeCheck(tester, 'כל הספרים')}');
    await openScope(tester, 'כל הספרים');
    // ignore: avoid_print
    print('PROBE inside: בבלי=${scopeCheck(tester, 'תלמוד בבלי')} תנ"ך=${scopeCheck(tester, 'תנ״ך')}');
    await tapScope(tester, 'תלמוד בבלי');
    // ignore: avoid_print
    print('PROBE after one tap selection=${page.selection} summary=${scopeSummary(tester)}');
    expect(page.selection, {'/תלמוד בבלי'});
  });

  testWidgets('8705: Nach without Torah and save, real menu size', (tester) async {
    final page = await ScopeMenuHarness.pump(tester, library: _lib(), size: const Size(360, 440));
    // ignore: avoid_print
    print('PROBE 360x440 default: save row hitTestable=${scopeText(saveLabel).hitTestable().evaluate().length} exists=${scopeText(saveLabel).evaluate().length} footerSave=${saveButton.evaluate().length}');
    await openScope(tester, 'כל הספרים');
    await tapScope(tester, 'תנ״ך');
    await openScope(tester, 'תנ״ך');
    await tapScope(tester, 'תורה');
    // ignore: avoid_print
    print('PROBE taps=4 selection=${page.selection} footerSave=${saveButton.hitTestable().evaluate().length}');
    await tester.tap(saveButton);
    await tester.pumpAndSettle();
    await tester.enterText(find.descendant(of: find.byType(InputDialog), matching: find.byType(TextField)), 'נך');
    await tester.tap(find.text('שמור'));
    await tester.pumpAndSettle();
    // ignore: avoid_print
    print('PROBE saved=${SearchScopePreferences.loadSavedScopes().map((s) => '${s.name}:${s.facets}').toList()}');
  });

  testWidgets('8705: saved row on the root at real size', (tester) async {
    await SearchScopePreferences.addSavedScope('נך', {'/תנ״ך/נביאים', '/תנ״ך/כתובים'});
    await ScopeMenuHarness.pump(tester, library: _lib(), size: const Size(360, 440));
    // ignore: avoid_print
    final texts = find.descendant(of: find.byType(SuperListView), matching: find.byType(Text)).hitTestable().evaluate().map((e) => (e.widget as Text).data).toList();
    // ignore: avoid_print
    print('PROBE visible rows at 360x440: $texts');
    await tester.scrollUntilVisible(scopeText('נך'), 50, scrollable: find.descendant(of: find.byType(SuperListView), matching: find.byType(Scrollable)).first);
    await tester.pumpAndSettle();
    final pos = tester.state<ScrollableState>(find.descendant(of: find.byType(SuperListView), matching: find.byType(Scrollable)).first).position;
    // ignore: avoid_print
    print('PROBE scrolled to saved row: pixels=${pos.pixels} max=${pos.maxScrollExtent} viewport=${pos.viewportDimension}');
    print('PROBE saved row visible at root=${scopeText('נך').hitTestable().evaluate().length} exists=${scopeText('נך').evaluate().length}');
  });
}
