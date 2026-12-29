// ignore_for_file: avoid_print
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:positioned_sliver_list/positioned_sliver_list.dart' show SuperListView;
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/tools/acronyms_dictionary/acronyms_dictionary_screen.dart';
import 'package:otzaria/tools/acronyms_dictionary/widgets/acronym_result_card.dart';
import 'package:otzaria/tools/dictionary/repository/dictionary_lookup_repository.dart';
import 'package:otzaria/theme/theme_exports.dart';
import 'package:otzaria/widgets/controls/action_buttons.dart';
import 'package:otzaria/widgets/misc/app_selection_area.dart';

import '../test_helpers/stub_settings_bloc.dart';

const _letters = 'אבגדהוזחטיכלמנסעפצקרשת';

/// State שהם TickerProvider, לפי ה-TickerMode הקרוב (= מאזיני ה-notifier שלו).
/// 'outer' = ה-TickerMode של הלשונית (הראשון מלמעלה).
Map<String, int> census(WidgetTester tester, Key outerKey) {
  final perMode = <Element?, int>{};
  Element? outer;
  var elements = 0;
  void walk(Element e, Element? mode) {
    elements++;
    if (e.widget.key == outerKey) outer = e;
    final m = e.widget is TickerMode ? e : mode;
    if (e is StatefulElement && e.state is TickerProvider) {
      perMode[mode] = (perMode[mode] ?? 0) + 1;
    }
    e.visitChildren((c) => walk(c, m));
  }

  walk(tester.binding.rootElement!, null);
  final values = perMode.values.toList()..sort();
  return {
    'elements': elements,
    'providers': values.fold(0, (a, b) => a + b),
    'tabNotifier': perMode[outer] ?? 0,
    'maxPerMode': values.isEmpty ? 0 : values.last,
  };
}

void log(String s, Map<String, int> c) => print(
  'CENSUS\t$s\t${c['elements']}\t${c['providers']}\t${c['tabNotifier']}\t${c['maxPerMode']}',
);

/// כרטיס כמו AcronymResultCard: ב-dev עם TickerMode משלו, ב-0.9.98.3 בלעדיו.
class _Card extends StatelessWidget {
  const _Card(this.i, {required this.ownMode});
  final int i;
  final bool ownMode;
  @override
  Widget build(BuildContext context) {
    final card = Material(
      color: AppSurfaces.card(context),
      child: AppSelectionArea(
        child: InkWell(
          onTap: () {},
          child: Row(
            children: [
              Expanded(child: Text('ר"ת $i — פירוש')),
              SecondaryIconButton(
                icon: Icons.copy,
                tooltip: 'העתק',
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
    return ownMode ? TickerMode(enabled: true, child: card) : card;
  }
}

void main() {
  const outerKey = ValueKey('tab-ticker-mode');

  testWidgets('acronyms: listeners while scrolling a lot', (tester) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final settings = StubSettingsBloc();
    addTearDown(settings.close);
    final repository = DictionaryLookupRepository(
      loadAcronyms: () async => {
        for (var i = 0; i < 3000; i++)
          'ש${_letters[i % 22]}${_letters[i ~/ 22 % 22]}${_letters[i ~/ 484]}':
              ['פירוש ${'ארוך ' * (i % 9)}'],
      },
    );
    await tester.pumpWidget(
      MaterialApp(
        home: TickerMode(
          key: outerKey,
          enabled: true,
          child: BlocProvider<SettingsBloc>.value(
            value: settings,
            child: Scaffold(
              body: AcronymsDictionaryScreen(repository: repository),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'ש');
    await tester.pumpAndSettle();
    log('acr-base', census(tester, outerKey));
    final position = tester
        .state<ScrollableState>(find.byType(Scrollable).last)
        .position;
    for (var i = 1; i <= 200; i++) {
      if (i % 4 == 0) {
        position.jumpTo(position.maxScrollExtent * ((i * 37) % 100) / 100);
      } else {
        await tester.drag(
          find.byType(AcronymResultCard).first,
          Offset(0, i.isEven ? -700 : 500),
        );
      }
      await tester.pump(const Duration(milliseconds: 16));
      if (i % 50 == 0) {
        await tester.pumpAndSettle();
        log('acr-scroll$i', census(tester, outerKey));
      }
    }
    position.jumpTo(0);
    await tester.pumpAndSettle();
    log('acr-top', census(tester, outerKey));
  });

  for (final ownMode in [false, true]) {
    testWidgets('teardown N/2N/4N ownMode=$ownMode', (tester) async {
      for (final n in [250, 500, 1000, 2000]) {
        await tester.pumpWidget(
          MaterialApp(
            home: TickerMode(
              key: outerKey,
              enabled: true,
              child: Scaffold(
                body: SingleChildScrollView(
                  child: Column(
                    children: [for (var i = 0; i < n; i++) _Card(i, ownMode: ownMode)],
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pump();
        final c = census(tester, outerKey);
        final sw = Stopwatch()..start();
        await tester.pumpWidget(const SizedBox.shrink());
        sw.stop();
        print('TEARDOWN\townMode=$ownMode\tN=$n\ttabNotifierListeners=${c['tabNotifier']}\tproviders=${c['providers']}\tms=${sw.elapsedMilliseconds}');
      }
    });
  }

  for (final dev in [false, true]) {
    testWidgets('far jump in 3000 variable cards, dev=$dev', (tester) async {
      tester.view.physicalSize = const Size(1200, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      Widget item(BuildContext context, int i) => SizedBox(
        height: 40.0 + (i % 9) * 12,
        child: _Card(i, ownMode: dev),
      );
      await tester.pumpWidget(
        MaterialApp(
          home: TickerMode(
            key: outerKey,
            enabled: true,
            child: Scaffold(
              body: dev
                  ? SuperListView.builder(itemCount: 3000, itemBuilder: item)
                  : ListView.builder(itemCount: 3000, itemBuilder: item),
            ),
          ),
        ),
      );
      await tester.pump();
      var builds = 0;
      debugOnRebuildDirtyWidget = (element, _) {
        if (element.widget is _Card) builds++;
      };
      addTearDown(() => debugOnRebuildDirtyWidget = null);
      final position = tester.state<ScrollableState>(find.byType(Scrollable).last).position;
      // ListView.builder בונה כל כרטיס בדרך לפני שהוא מפרק אותו (#4766).
      final sw = Stopwatch()..start();
      position.jumpTo(position.maxScrollExtent * 0.98);
      await tester.pump();
      sw.stop();
      final after = census(tester, outerKey);
      print('JUMP\tdev=$dev\tcardsBuiltInJump=$builds\ttabNotifierListenersAfter=${after['tabNotifier']}\tframeMs=${sw.elapsedMilliseconds}');
    });
  }
}
