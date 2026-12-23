// #8060 facts on 0.9.98.3 (not for commit).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/l10n/settings_l10n_exports.dart';
import 'package:otzaria/text_book/view/page_shape/page_shape_settings_panel.dart';
import 'package:otzaria/text_book/view/page_shape/utils/page_shape_settings_manager.dart';
import 'package:otzaria/utils/text/text_manipulation.dart' as text_utils;
import 'package:otzaria/widgets/controls/segmented_control.dart';
import 'package:otzaria/widgets/misc/app_dropdown_field.dart';

import 'test_helpers/memory_cache_provider.dart';

const _rif = 'רי"ף שבת';
const _rifCats = 'אוצריא, תלמוד בבלי, ראשונים, רי״ף, סדר מועד';
const _turei = 'טורי אבן על ראש השנה';
const _tureiCats = 'אוצריא, תלמוד בבלי, אחרונים';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late MemoryCacheProvider cache;
  setUp(() async {
    cache = MemoryCacheProvider();
    await Settings.init(cacheProvider: cache);
    await text_utils.splitByEra(const []);
  });

  Future<void> pumpPanel(WidgetTester tester,
      {required String title, required String cats, required List<String> commentators, String? left}) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(SettingsTextScope(
      language: SettingsLanguage.hebrew,
      child: MaterialApp(
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            body: SingleChildScrollView(
              child: PageShapeSettingsPanel(
                key: ValueKey(title),
                availableCommentators: commentators,
                bookTitle: title,
                heCategories: cats,
                currentLeft: left,
              ),
            ),
          ),
        ),
      ),
    ));
    await tester.pumpAndSettle();
  }

  CommentatorSaveScope scope(WidgetTester t) => t
      .widget<AppSegmentedControl<CommentatorSaveScope>>(find.byType(AppSegmentedControl<CommentatorSaveScope>))
      .currentValue;
  String? category(WidgetTester t) {
    final f = find.ancestor(of: find.text('בחר קטגוריה:'), matching: find.byType(Column)).first;
    final d = find.descendant(of: f, matching: find.byType(AppDropdownField<String>));
    if (d.evaluate().isEmpty) return null;
    final w = t.widget<AppDropdownField<String>>(d.first);
    return '${w.value} choices=${w.entries.map((e) => e.value).toList()}';
  }
  void dump(String l) {
    final k = cache.getKeys().cast<String>().where((k) => k.startsWith('page_shape_')).toList()..sort();
    // ignore: avoid_print
    print('[$l] ${k.map((k) => '$k=${cache.getValue<Object>(k)}').join(' ; ')}');
  }
  Future<void> hide(WidgetTester t) async {
    final b = find.byTooltip('הסתר טור').first;
    await t.ensureVisible(b);
    await t.tap(b);
    await t.pumpAndSettle();
  }

  testWidgets('REL A: panel', (tester) async {
    await pumpPanel(tester, title: _rif, cats: _rifCats, commentators: const ['נמוקי יוסף'], left: 'נמוקי יוסף');
    // ignore: avoid_print
    print('REL rif default scope=${scope(tester)}');
    await tester.tap(find.text('קטגוריה'));
    await tester.pumpAndSettle();
    // ignore: avoid_print
    print('REL rif after tap scope=${scope(tester)} category=${category(tester)}');
    dump('REL after rif category');
    await pumpPanel(tester, title: _turei, cats: _tureiCats, commentators: const ['הערות'], left: 'נמוקי יוסף');
    // ignore: avoid_print
    print('REL turei default scope=${scope(tester)} category=${category(tester)}');
    await hide(tester);
    dump('REL after turei hide');
    // ignore: avoid_print
    print('REL rif visibility now=${PageShapeSettingsManager.getColumnVisibility(_rif, heCategories: _rifCats)}');
  });

  test('REL live path inputs', () async {
    // page_shape_screen._saveCommentatorConfiguration on 0.9.98.3: nothing saved ->
    // getActiveCategory ?? getParentCategory
    // ignore: avoid_print
    print('REL live: rif active=${PageShapeSettingsManager.getActiveCategory(_rifCats)} parent=${PageShapeSettingsManager.getParentCategory(_rifCats)} parse=${PageShapeSettingsManager.parseCategories(_rifCats)}');
    // ignore: avoid_print
    print('REL live: turei parent=${PageShapeSettingsManager.getParentCategory(_tureiCats)}');
  });
}
