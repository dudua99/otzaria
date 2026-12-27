// פתיחה וסגירה של דיאלוג (היסטוריה, סימניות, שולחנות) אינן בונות מחדש את
// הקורא שמתחתיו (Refs #1692).
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/view/text_book_scaffold.dart';
import 'package:otzaria/text_book/view/text_book_screen.dart';
import 'package:otzaria/utils/text/text_manipulation.dart' as text_utils;

import '../../test_helpers/memory_cache_provider.dart';
import '../../test_helpers/reader_screen_rig.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    DataRepository.instance.library = Future.value(
      Library(categories: const []),
    );
    await text_utils.splitByEra(const []);
  });

  testWidgets('דיאלוג מעל הקורא אינו בונה אותו מחדש', (tester) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final rig = ReaderRig.create();
    addTearDown(rig.dispose);
    await tester.pumpWidget(
      rig.wrap(
        MaterialApp(
          home: Builder(
            builder: (context) => TextBookViewerBloc(
              tab: context.read<TabsBloc>().state.tabs.single as TextBookTab,
              isInCombinedView: false,
              openBookCallback: (_) {},
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    var readerBuilds = 0;
    debugOnRebuildDirtyWidget = (element, _) {
      final widget = element.widget;
      if (widget is TextBookViewerBloc || widget is TextBookScaffold) {
        readerBuilds++;
      }
    };
    addTearDown(() => debugOnRebuildDirtyWidget = null);

    final focusedBefore = FocusManager.instance.primaryFocus;
    expect(focusedBefore, isNotNull);
    final context = tester.element(find.byType(TextBookViewerBloc));
    showDialog<void>(
      context: context,
      builder: (_) => const AlertDialog(content: Text('דיאלוג')),
    );
    await tester.pumpAndSettle();
    expect(find.text('דיאלוג'), findsOneWidget);
    expect(readerBuilds, 0, reason: 'פתיחת הדיאלוג');

    Navigator.of(context).pop();
    await tester.pumpAndSettle();
    expect(find.text('דיאלוג'), findsNothing);
    expect(readerBuilds, 0, reason: 'סגירת הדיאלוג');
    // הפוקוס חוזר לקורא גם בלי בנייה מחדש שלו.
    expect(FocusManager.instance.primaryFocus, same(focusedBefore));
  });
}
