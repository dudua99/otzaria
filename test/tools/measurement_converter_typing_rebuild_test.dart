// הקלדת ספרה במדות ושיעורים משנה רק את שורת התוצאה ואת כפתור הניקוי; כרטיסי
// היחידות, הקטגוריות והסרגל העליון אינם נבנים מחדש בכל ספרה.
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/tools/measurement_converter/measurement_converter_screen.dart';

import '../helpers/memory_settings_cache.dart';
import '../test_helpers/stub_settings_bloc.dart';

void main() {
  setUp(() async {
    await Settings.init(cacheProvider: MemorySettingsCache());
  });

  Future<void> pumpScreen(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final bloc = StubSettingsBloc();
    addTearDown(bloc.close);
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<SettingsBloc>.value(
          value: bloc,
          child: const Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(body: MeasurementConverterScreen()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('ספרה שמוקלדת אינה בונה מחדש את שבבי היחידות', (tester) async {
    await pumpScreen(tester);
    final field = find.byType(TextField).first;
    await tester.enterText(field, '');
    await tester.pumpAndSettle();

    var chips = 0;
    var total = 0;
    debugOnRebuildDirtyWidget = (element, _) {
      total++;
      if (element.widget is ChoiceChip) chips++;
    };
    addTearDown(() => debugOnRebuildDirtyWidget = null);
    for (final text in ['1', '12', '123', '1234']) {
      await tester.enterText(field, text);
      await tester.pumpAndSettle();
    }
    debugOnRebuildDirtyWidget = null;

    // dev: 120 שבבים ו-5,049 רכיבים בארבע ספרות.
    expect(chips, 0);
    expect(total, lessThan(1000));
  });

  testWidgets('התוצאה וכפתור הניקוי מתעדכנים בכל ספרה', (tester) async {
    await pumpScreen(tester);
    final field = find.byType(TextField).first;
    // ברירת המחדל: 1 באותה יחידה משני הצדדים.
    await tester.enterText(field, '');
    await tester.pumpAndSettle();
    expect(find.byTooltip('נקה'), findsNothing);
    expect(find.text('—'), findsOneWidget);

    await tester.enterText(field, '2');
    await tester.pumpAndSettle();
    expect(find.byTooltip('נקה'), findsOneWidget);
    expect(find.textContaining('2 '), findsWidgets);
    expect(find.text('—'), findsNothing);

    await tester.enterText(field, '25');
    await tester.pumpAndSettle();
    expect(find.textContaining('25 '), findsWidgets);

    await tester.tap(find.byTooltip('נקה'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('נקה'), findsNothing);
    expect(find.text('—'), findsOneWidget);
  });
}
