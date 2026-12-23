// #8060: facts check only. Which save target does the page-shape panel offer
// and pick for רי"ף and for טורי אבן, and does a save in טורי אבן change רי"ף?
// Category chains as in the library DB: רי"ף = תלמוד בבלי > ראשונים > רי״ף >
// סדר מועד; טורי אבן = תלמוד בבלי > אחרונים.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/l10n/settings_l10n_exports.dart';
import 'package:otzaria/settings/widgets/settings_widgets_exports.dart';
import 'package:otzaria/text_book/view/page_shape/page_shape_settings_panel.dart';
import 'package:otzaria/text_book/view/page_shape/utils/page_shape_settings_manager.dart';
import 'package:otzaria/utils/text/text_manipulation.dart' as text_utils;
import 'package:otzaria/widgets/misc/app_menu_exports.dart';

import '../../../test_helpers/memory_cache_provider.dart';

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

  Future<void> pumpPanel(
    WidgetTester tester, {
    required String title,
    required String cats,
    required List<String> commentators,
    String? left,
  }) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      SettingsTextScope(
        language: SettingsLanguage.hebrew,
        child: MaterialApp(
          home: Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              body: SingleChildScrollView(
                child: PageShapeSettingsPanel(
                  key: ValueKey(title),
                  availableCommentators: commentators,
                  commentatorDeathYears: const {},
                  bookTitle: title,
                  heCategories: cats,
                  currentLeft: left,
                  currentRight: null,
                  currentBottom: null,
                  currentBottomRight: null,
                  superCommentatorParents: const {},
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  CommentatorSaveScope scope(WidgetTester tester) => tester
      .widget<SettingsSegmentedTile<CommentatorSaveScope>>(
        find.byType(SettingsSegmentedTile<CommentatorSaveScope>),
      )
      .currentValue;

  SettingsDropdownTile<String>? catTile(WidgetTester tester) => tester
      .widgetList<SettingsDropdownTile<String>>(
        find.byType(SettingsDropdownTile<String>),
      )
      .where((w) => w.title == 'בחר קטגוריה')
      .firstOrNull;

  String? category(WidgetTester tester) => catTile(tester)?.value;

  List<String>? categoryChoices(WidgetTester tester) => catTile(tester)
      ?.entries
      .map((AppMenuEntry<String> e) => e.value)
      .toList();

  Future<void> hideFirstColumn(WidgetTester tester) async {
    final b = find.byTooltip('הסתר טור').first;
    await tester.ensureVisible(b);
    await tester.tap(b);
    await tester.pumpAndSettle();
  }

  void dump(String label) {
    final keys = cache.getKeys().cast<String>()
        .where((k) => k.startsWith('page_shape_'))
        .toList()
      ..sort();
    // ignore: avoid_print
    print('[$label] ${keys.map((k) => '$k=${cache.getValue<Object>(k)}').join(' ; ')}');
  }

  testWidgets('A: category scope with the DEFAULT category in רי"ף -> טורי אבן overwrites it', (
    tester,
  ) async {
    await pumpPanel(tester,
        title: _rif, cats: _rifCats, commentators: const ['נמוקי יוסף'], left: 'נמוקי יוסף');
    // ignore: avoid_print
    print('rif default scope=${scope(tester)}');
    await tester.tap(find.text('קטגוריה'));
    await tester.pumpAndSettle();
    // ignore: avoid_print
    print('rif after tap: scope=${scope(tester)} category=${category(tester)} choices=${categoryChoices(tester)}');
    dump('after rif category');
    final rifBefore = PageShapeSettingsManager.loadReaderConfiguration(_rif, heCategories: _rifCats);
    // ignore: avoid_print
    print('rif config: key=${rifBefore.key} ${rifBefore.commentators} vis=${rifBefore.visibility}');

    await pumpPanel(tester,
        title: _turei, cats: _tureiCats, commentators: const ['הערות'], left: 'נמוקי יוסף');
    // ignore: avoid_print
    print('turei default scope=${scope(tester)} category=${category(tester)} choices=${categoryChoices(tester)}');
    dump('after opening turei panel (no change)');
    await hideFirstColumn(tester);
    dump('after turei hide column');
    final rifAfter = PageShapeSettingsManager.loadReaderConfiguration(_rif, heCategories: _rifCats);
    // ignore: avoid_print
    print('rif config after turei: key=${rifAfter.key} ${rifAfter.commentators} vis=${rifAfter.visibility}');
    expect(rifAfter.visibility['left'], isFalse, reason: 'overwrite reproduced');
  });

  testWidgets('B: category scope with the narrow "רי״ף" category -> טורי אבן does not touch it', (
    tester,
  ) async {
    await pumpPanel(tester,
        title: _rif, cats: _rifCats, commentators: const ['נמוקי יוסף'], left: 'נמוקי יוסף');
    await tester.tap(find.text('קטגוריה'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'תלמוד בבלי'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('רי״ף').last);
    await tester.pumpAndSettle();
    // ignore: avoid_print
    print('B rif category=${category(tester)}');
    dump('B after rif narrow');

    await pumpPanel(tester,
        title: _turei, cats: _tureiCats, commentators: const ['הערות'], left: 'נמוקי יוסף');
    // ignore: avoid_print
    print('B turei default scope=${scope(tester)} category=${category(tester)}');
    await hideFirstColumn(tester);
    dump('B after turei hide');
    final rifAfter = PageShapeSettingsManager.loadReaderConfiguration(_rif, heCategories: _rifCats);
    expect(rifAfter.visibility['left'], isTrue);
  });

  testWidgets('C: "ספר זה" in both books -> independent', (tester) async {
    await pumpPanel(tester,
        title: _rif, cats: _rifCats, commentators: const ['נמוקי יוסף'], left: 'נמוקי יוסף');
    expect(scope(tester), CommentatorSaveScope.book);
    await hideFirstColumn(tester);
    await pumpPanel(tester,
        title: _turei, cats: _tureiCats, commentators: const ['הערות'], left: 'הערות');
    // ignore: avoid_print
    print('C turei default scope=${scope(tester)}');
    expect(scope(tester), CommentatorSaveScope.book);
    dump('C');
  });
}
