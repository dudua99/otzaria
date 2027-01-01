import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/text_book/view/selection/selected_text_drag.dart';
import 'package:otzaria/theme/app_seed_colors.dart';
import 'package:otzaria/theme/app_theme_data.dart';
import 'package:otzaria/tzurat_hadaf/bloc/talmud_daf_bloc.dart';
import 'package:otzaria/tzurat_hadaf/bloc/talmud_daf_event.dart';
import 'package:otzaria/tzurat_hadaf/models/daf_reader_actions.dart';
import 'package:otzaria/tzurat_hadaf/view/daf_selection_actions.dart';
import 'package:otzaria/tzurat_hadaf/view/talmud_daf_view.dart';
import 'package:otzaria/widgets/misc/app_popup_menu.dart';
import 'package:tzurat_hadaf/tzurat_hadaf.dart';

import '../helpers/memory_settings_cache.dart';
import 'talmud_daf_test_support.dart';
import '../qa_probe/menu_probe.dart';

const _text = 'אבגדה וזחטי כלמנס';

class _Host implements DafSelectionHost {
  int copies = 0;
  final targets = <DafMenuTarget>[];

  @override
  Future<void> copy(DafSelectionController selection) async => copies++;

  @override
  Future<SelectedTextDragContent?> dragContent(
    DafSelectionController selection,
  ) async => null;

  @override
  Future<bool> prepareContextMenu(DafSelectionController selection) async =>
      true;

  @override
  List<AppContextMenuEntry> contextMenu(
    BuildContext context,
    Offset position,
    DafMenuTarget target,
  ) {
    targets.add(target);
    return const [AppContextMenuEntry(label: 'פריט בדיקה')];
  }
}

class _SourceDafSource extends FakeDafSource {
  _SourceDafSource({this.marked = false, this.runs})
    : super({
        'ברכות': ['ב-א', 'ב-ב', 'ג-א'],
      });

  /// אות ציון צמודה לפני המילה הראשונה.
  final bool marked;

  /// ריצות במקום [_text].
  final List<Object?>? runs;

  @override
  Future<DafPage> load(DafPageRef ref) async {
    final json = pageJson(ref.tract, ref.page);
    json['srcs'] = [
      {'ref': 'ברכות ${ref.page}', 'title': 'ברכות', 'lineIndex': 1},
    ];
    final element = (json['els'] as List<Map<String, Object?>>).single;
    element['runs'] =
        runs ??
        [
          if (marked)
            [
              'ק',
              ['mk'],
              null,
            ],
          [
            _text,
            <String>[],
            [0, 0],
          ],
        ];
    return DafPage.fromJson(json);
  }
}

void main() {
  setUp(() async => Settings.init(cacheProvider: MemorySettingsCache()));

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 15; i++) {
      await tester.pump(const Duration(milliseconds: 20));
    }
  }

  Future<(TalmudDafPagerState, Offset Function(int))> open(
    WidgetTester t,
    _Host host, {
    String? Function(DafPageRef)? pageLabel,
    bool marked = false,
    List<Object?>? runs,
  }) async {
    t.view.physicalSize = const Size(800, 600);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    final commands = DafReaderCommands();
    addTearDown(commands.dispose);
    await t.pumpWidget(
      MaterialApp(
        theme: AppThemeData.light(
          AppThemeData.createColorScheme(
            AppSeedColors.defaultLight,
            Brightness.light,
          ),
          compactMenuMode: false,
        ),
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            body: TalmudDafView.withBloc(
              commands: commands,
              selectionHost: host,
              pageLabel: pageLabel,
              createBloc: () => TalmudDafBloc(
                tract: 'ברכות',
                initialStem: 'ב-ב',
                openSource: () async =>
                    _SourceDafSource(marked: marked, runs: runs),
                loadFonts: () async => fakeFonts,
              ),
            ),
          ),
        ),
      ),
    );
    await settle(t);
    final pager = t.state<TalmudDafPagerState>(find.byType(TalmudDafPager));
    expect(commands.selection, same(pager.selection));
    final view = find.byWidgetPredicate(
      (widget) => widget is DafPageView && widget.page.page.page == 'ב-ב',
    );
    final page = t.widget<DafPageView>(view).page;
    final box = t.renderObject<RenderDafPage>(view);
    Offset point(int offset) {
      final r = page.boxesForRange(0, offset, offset + 1).first;
      return box.localToGlobal(page.fromPage(r.center, box.size));
    }

    return (pager, point);
  }

  testWidgets('probe daf right click', (t) async {
    final host = _Host();
    final (pager, point) = await open(t, host);
    final p = MenuProbe();
    for (var r = 0; r < 3; r++) {
      p.start();
      await t.tapAt(point(8 + r), buttons: kSecondaryMouseButton, kind: PointerDeviceKind.mouse);
      await t.pump();
      p.stop('daf-frame1 r$r');
      p.start();
      await settle(t);
      p.stop('daf-settle r$r');
      await t.sendKeyEvent(LogicalKeyboardKey.escape);
      await settle(t);
    }
  });
}
