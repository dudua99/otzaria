import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/view/advanced_search_controls.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/widgets/text/rtl_text_field.dart';

import '../support/search_engine_test_init.dart';
import '../test_helpers/memory_cache_provider.dart';

/// #6351: חלופה של כמה מילים ("אחד עשר" כחלופה ל-'י"א') היא ביטוי צמוד
/// במקום המילה — המנוע (otzaria_search_engine, חלופות-ביטוי) מחפש אותה כך,
/// ולכן השדה מקבל אותה כמו מילה אחת.
Future<void> main() async {
  final engineReady = await tryInitSearchEngine();

  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  Future<SearchingTab> pumpControls(WidgetTester tester) async {
    final tab = SearchingTab('חיפוש', 'י"א');
    tab.useGlobalSearchOptions.value = false;
    tab.queryController.selection = const TextSelection.collapsed(offset: 1);
    addTearDown(tab.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(width: 900, child: AdvancedSearchControls(tab: tab)),
        ),
      ),
    );
    await tester.pump();
    return tab;
  }

  testWidgets('חלופה של כמה מילים נוספת כמו מילה אחת', (tester) async {
    final tab = await pumpControls(tester);

    await tester.enterText(_alternativeField, 'אחד עשר');
    await tester.tap(find.byTooltip('הוסף מילה חלופית'));
    await tester.pump();

    expect(tab.alternativeWords, {
      0: ['אחד עשר'],
    });
    expect(
      tester.widget<RtlTextField>(_alternativeField).controller!.text,
      isEmpty,
    );
  }, skip: !engineReady);
}

final _alternativeField = find.byWidgetPredicate(
  (widget) =>
      widget is RtlTextField && widget.decoration?.labelText == 'מילה חילופית',
);
