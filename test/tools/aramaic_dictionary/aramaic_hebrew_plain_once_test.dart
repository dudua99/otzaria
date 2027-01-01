// חיפוש עברית→ארמית צריך את הפירושים העבריים של כל הערכים בלי ניקוד. הם
// מחושבים פעם אחת לכל טעינה של המילון, ולא מחדש בכל פתיחה של הכלי.
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/tools/aramaic_dictionary/aramaic_dictionary_screen.dart';
import 'package:otzaria/tools/aramaic_dictionary/widgets/aramaic_result_card.dart';
import 'package:otzaria/tools/dictionary/repository/dictionary_lookup_repository.dart';

import '../../test_helpers/stub_settings_bloc.dart';

void main() {
  testWidgets('פתיחה שנייה: האות העברית הראשונה אינה מפרקת את כל המילון', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final repository = DictionaryLookupRepository();
    await tester.runAsync(repository.ensureAramaicLoaded);
    final entryCount = repository.getAllAramaicEntries().length;
    final bloc = StubSettingsBloc();
    addTearDown(bloc.close);
    var parses = 0;
    addTearDown(
      () => AramaicDictionaryEntryPresentation.debugOnParse = null,
    );

    Future<List<String>> openAndType(Key key) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<SettingsBloc>.value(
            value: bloc,
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Scaffold(
                body: AramaicDictionaryScreen(key: key, repository: repository),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('עברית לארמית'));
      await tester.pumpAndSettle();
      parses = 0;
      AramaicDictionaryEntryPresentation.debugOnParse = () => parses++;
      await tester.enterText(find.byType(TextField), 'עץ');
      await tester.pumpAndSettle();
      AramaicDictionaryEntryPresentation.debugOnParse = null;
      return [
        for (final card in tester.widgetList<AramaicResultCard>(
          find.byType(AramaicResultCard),
        ))
          card.aramaic,
      ];
    }

    final first = await openAndType(const ValueKey('first'));
    expect(first, isNotEmpty);
    final second = await openAndType(const ValueKey('second'));

    // אותן תוצאות; בפתיחה השנייה מפורקים רק הכרטיסים שעל המסך.
    // dev: 11,363 פירוקים — כל 11,356 הערכים שוב, בכל פתיחה.
    expect(second, first);
    expect(parses, lessThan(entryCount ~/ 10));
  });
}
