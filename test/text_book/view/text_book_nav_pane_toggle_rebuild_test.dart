// פתיחה וסגירה של חלונית הניווט בספר אינן בונות מחדש את הסרגל העליון ואת
// אזור הקריאה: רק הכפתור והחלונית תלויים בה.
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/text_book_scaffold.dart';
import 'package:otzaria/text_book/view/text_book_screen.dart';
import 'package:otzaria/utils/text/text_manipulation.dart' as text_utils;
import 'package:otzaria/widgets/navigation/app_top_bar.dart';
import 'package:otzaria/widgets/navigation/nav_side_panel.dart';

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

  Future<ReaderRig> pumpReader(WidgetTester tester, double width) async {
    tester.view.physicalSize = Size(width, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final rig = ReaderRig.create(
      content: [for (var i = 0; i < 60; i++) 'שורה $i'],
    );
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
    await tester.pumpAndSettle();
    return rig;
  }

  /// בניות של הסרגל העליון ושל אזור הקריאה מכאן ואילך.
  ({int topBar, int reader}) Function() countBuilds() {
    var topBar = 0;
    var reader = 0;
    debugOnRebuildDirtyWidget = (element, _) {
      if (element.widget is AppTopBar) topBar++;
      if (element.widget is TextBookScaffold) reader++;
    };
    addTearDown(() => debugOnRebuildDirtyWidget = null);
    return () => (topBar: topBar, reader: reader);
  }

  Future<void> setPane(WidgetTester tester, ReaderRig rig, bool open) async {
    final state = rig.bloc.state as TextBookLoaded;
    rig.bloc.emitState(state.copyWith(showLeftPane: open));
    await tester.pumpAndSettle();
  }

  bool buttonIsOpen(WidgetTester tester) => tester
      .widget<NavPanelToggleButton>(find.byType(NavPanelToggleButton))
      .isOpen;

  bool panelIsOpen(WidgetTester tester) =>
      tester.widget<NavSidePanel>(find.byType(NavSidePanel)).isOpen;

  for (final (width, mode) in [(800.0, 'overlay'), (1400.0, 'push')]) {
    testWidgets('פתיחה וסגירה ($mode): הסרגל העליון אינו נבנה מחדש', (
      tester,
    ) async {
      final rig = await pumpReader(tester, width);
      final builds = countBuilds();

      await setPane(tester, rig, true);
      expect(buttonIsOpen(tester), isTrue);
      expect(panelIsOpen(tester), isTrue);
      await setPane(tester, rig, false);
      expect(buttonIsOpen(tester), isFalse);
      expect(panelIsOpen(tester), isFalse);

      expect(builds().topBar, 0);
    });
  }

  testWidgets('פתיחה וסגירה בחלונית צפה: אזור הקריאה אינו נבנה מחדש', (
    tester,
  ) async {
    final rig = await pumpReader(tester, 800);
    final builds = countBuilds();

    await setPane(tester, rig, true);
    await setPane(tester, rig, false);

    expect(builds().reader, 0);
  });
}
