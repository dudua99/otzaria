import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/data/data_providers/book_composite_key.dart';
import 'package:otzaria/data/data_providers/library_provider_manager.dart';
import 'package:otzaria/models/book_source.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/shortcuts/shortcut_helper.dart';
import 'package:otzaria/shortcuts/shortcut_validator.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/commentary_list_base.dart';
import 'package:otzaria/text_book/view/error_report_dialog.dart';
import 'package:otzaria/utils/ui/context_menu_utils.dart';
import 'package:otzaria/text_display/models/text_display_profile.dart';
import 'package:otzaria/widgets/misc/app_menu_exports.dart';
import 'package:otzaria/widgets/misc/progressive_scrolling.dart';

import '../../test_helpers/fake_commentary_library_provider.dart';
import '../../test_helpers/memory_cache_provider.dart';
import '../../test_helpers/stub_text_book_bloc.dart';

import 'dart:convert';
import 'package:otzaria/text_book/view/text_correction_editor.dart';
import 'dart:io';
import 'package:flutter/rendering.dart';
import 'package:otzaria/data/data_providers/library_provider.dart';

class _RashbaProvider extends FakeCommentaryLibraryProvider {
  _RashbaProvider(this.text);
  final String text;
  @override
  Future<String> getLinkContent(Link link) async => text;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });
  final all = (jsonDecode(File('/tmp/w8332/rashba.json').readAsStringSync()) as List).cast<String>();
  for (final li in [const int.fromEnvironment('li', defaultValue: 3)])
  for (final dpr in const [1.0, 1.25, 1.5])
  testWidgets('commentary probe L$li dpr=$dpr', (tester) async {
    await tester.runAsync(() async {
      for (final e in {'NotoRashiHebrew': ['fonts/NotoRashiHebrew-VariableFont_wght.ttf'], 'FrankRuhlCLM': ['fonts/FrankRuehlCLM-Medium.ttf', 'fonts/FrankRuehlCLM-Bold.ttf']}.entries) {
        final f = FontLoader(e.key);
        for (final a in e.value) { f.addFont(rootBundle.load(a)); }
        await f.load();
      }
    });
    tester.view.physicalSize = Size(700 * dpr, 1000 * dpr);
    tester.view.devicePixelRatio = dpr;
    addTearDown(tester.view.reset);
    final provider = _RashbaProvider(all[li]);
    LibraryProviderManager.instance.resetForTesting();
    LibraryProviderManager.instance.seedMappingsForTesting(
      mapping: {
        BookCompositeKey.create(title: 'מפרש בדיקה', categoryId: 1, fileType: 'txt'): provider,
      },
      providers: [provider],
    );
    final textBookBloc = StubTextBookBloc(_loadedState());
    final settingsBloc = _TestSettingsBloc(SettingsState.initial());
    addTearDown(textBookBloc.close);
    addTearDown(settingsBloc.close);
    await _pump(tester, textBookBloc: textBookBloc, settingsBloc: settingsBloc);
    await tester.pumpAndSettle();
    final key = all[li].replaceAll(RegExp(r'<[^>]+>'), '').trim().substring(0, 12);
    RenderParagraph? para;
    void visit(RenderObject o) {
      if (para != null) return;
      if (o is RenderParagraph && o.text.toPlainText().contains(key)) { para = o; return; }
      o.visitChildren(visit);
    }
    visit(tester.binding.renderViews.first);
    if (para == null) { print('NO PARA L$li'); return; }
    final p = para!;
    final text = p.text.toPlainText();
    final ws = RegExp(r'\S+').allMatches(text).toList();
    final mode = const String.fromEnvironment('mode', defaultValue: 'drag');
    {
      final r = tester.hitTestOnBinding(p.localToGlobal(p.size.center(Offset.zero)));
      final el0 = find.byWidgetPredicate((w) => w is RichText && w.text.toPlainText().contains(key)).evaluate().first;
      el0.visitAncestorElements((a) {
        final w = a.widget;
        if (w is RawGestureDetector) print('GD ${w.gestures.keys.toList()} ${a.findAncestorWidgetOfExactType<SizedBox>() == null}');
        if (w is GestureDetector) print('GDW pan=${w.onPanStart != null} hdrag=${w.onHorizontalDragStart != null} tap=${w.onTap != null} long=${w.onLongPress != null}');
        return true;
      });
      print('HIT ${r.path.map((e) => e.target.runtimeType).take(25).toList()}');
      print('PARA ${p.localToGlobal(Offset.zero)} ${p.size} sel=${p.selectionColor} reg=${p.registrar?.runtimeType}');
    }
    {
      final c = p.localToGlobal(p.size.center(Offset.zero));
      final g = await tester.startGesture(c, kind: PointerDeviceKind.stylus);
      for (var i = 0; i < 4; i++) { await g.moveBy(const Offset(-15, 0)); await tester.pump(const Duration(milliseconds: 16)); }
      await g.up();
      await tester.pumpAndSettle();
      print('SANITY done');
    }
    for (var wi = 0; wi < ws.length - 1 && wi < 10; wi++) {
      final w = ws[wi];
      final nx = ws[wi + 1];
      final boxes = p.getBoxesForSelection(TextSelection(baseOffset: w.start, extentOffset: w.end));
      final nboxes = p.getBoxesForSelection(TextSelection(baseOffset: nx.start, extentOffset: nx.end));
      if (boxes.isEmpty || nboxes.isEmpty) continue;
      final rect = boxes.first.toRect();
      final nrect = nboxes.first.toRect();
      if ((nrect.center.dy - rect.center.dy).abs() > 2) continue;
      final y = rect.center.dy;
      final gap = rect.left - nrect.right;
      final targets = mode == 'dbl' ? {'dbl': rect.center.dx} : <String, double>{
        'inLast': rect.left + 1,
        'edge': rect.left,
        'space1/4': rect.left - gap * 0.25,
        'space1/2': rect.left - gap * 0.5,
        'space3/4': rect.left - gap * 0.75,
        'next+0': nrect.right,
        'next-1': nrect.right - 1,
        'next-2': nrect.right - 2,
        'next-3': nrect.right - 3,
      };
      for (final t in targets.entries) {
        final from = p.localToGlobal(Offset(rect.right - 1, y));
        final to = p.localToGlobal(Offset(t.value, y));
        if (to.dy > 990 || to.dy < 0) continue;
        final paraEl = find.byWidgetPredicate((w) => w is RichText && w.text.toPlainText().contains(key)).evaluate().first;
        // the SelectionArea of the list (outermost SelectableRegion delegate)
        SelectionHandler? handler;
        paraEl.visitAncestorElements((a) {
          if (a.widget is SelectableRegion) {
            final reg = SelectionContainer.maybeOf(a.findAncestorStateOfType<State>()!.context);
            handler = (a as StatefulElement).state is SelectableRegionState ? null : null;
            return false;
          }
          return true;
        });
        final region = paraEl.findAncestorStateOfType<SelectableRegionState>()!;
        // SelectableRegionState is itself the SelectionRegistrar host; its delegate is reachable through a child context
        final delegate = SelectionContainer.maybeOf(paraEl) as SelectionHandler?;
        Object? top = delegate;
        handler = delegate;
        // walk to the root delegate of this region
        Element? cur = paraEl;
        cur.visitAncestorElements((a) {
          if (identical((a is StatefulElement) ? a.state : null, region)) return false;
          final r = SelectionContainer.maybeOf(a);
          if (r is SelectionHandler) handler = r as SelectionHandler;
          return true;
        });
        handler!.dispatchSelectionEvent(const ClearSelectionEvent());
        handler!.dispatchSelectionEvent(SelectionEdgeUpdateEvent.forStart(globalPosition: from));
        handler!.dispatchSelectionEvent(SelectionEdgeUpdateEvent.forEnd(globalPosition: to));
        await tester.pump();
        final selText = handler!.getSelectedContent()?.plainText;
        final raw = all[li];
        final tplTarget = selText == null ? null : buildCorrectionTemplate(raw, selText).target;
        print('DPR$dpr L$li word=[${w.group(0)}] next=[${nx.group(0)}] at=${t.key} gap=${gap.toStringAsFixed(1)}');
        print('PROBE8332 sel=[$selText] rs=c rsText=[]');
        print('PROBE8332 target=[${tplTarget != null && tplTarget.length < 80 ? tplTarget : 'WHOLE'}] tpl=[x]');
        continue;
        print('DPR$dpr L$li word=[${w.group(0)}] next=[${nx.group(0)}] at=${t.key} gap=${gap.toStringAsFixed(1)}');
        Element? el;
        for (final e in find.byType(AppContextMenuRegion).evaluate()) {
          final rb = e.renderObject as RenderBox;
          final r = rb.localToGlobal(Offset.zero) & rb.size;
          if (r.contains(to)) el = e;
        }
        final menu = (el!.widget as AppContextMenuRegion).menuBuilder(el, to);
        AppContextMenuEntry? rep;
        void find2(List<AppContextMenuEntry> es) {
          for (final e in es) {
            if (e.label == 'דווח על טעות בספר' || e.label == 'על טעות בספר' || (e.label == 'דווח על שגיאה' && e.onTap != null)) rep = e;
            if (e.children != null) find2(e.children!);
            if (e.childrenBuilder != null) find2(e.childrenBuilder!());
          }
        }
        find2(menu);
        if (rep == null) { print('NO REPORT ENTRY: ${menu.map((e) => e.label).toList()}'); return; }
        rep!.onTap!();
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
        await tester.pump();
        await tester.tapAt(const Offset(2, 2));
        await tester.pumpAndSettle();
      }
    }
  });
}
Future<void> _pump(
  WidgetTester tester, {
  required TextBookBloc textBookBloc,
  required SettingsBloc settingsBloc,
  ValueChanged<KeyEvent>? onBookKey,
}) async {
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 20));
  });

  await tester.pumpWidget(
    MaterialApp(
      home: MultiBlocProvider(
        providers: [
          BlocProvider<TextBookBloc>.value(value: textBookBloc),
          BlocProvider<SettingsBloc>.value(value: settingsBloc),
        ],
        child: Scaffold(
          // כמו ה-KeyboardListener של מסך הספר שמעל חלונית המפרשים.
          body: KeyboardListener(
            focusNode: FocusNode(),
            onKeyEvent: onBookKey ?? (_) {},
            child: CommentaryListBase(
              openBookCallback: (_) {},
              fontSize: 18,
              showSearch: true,
              shrinkWrap: false,
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

TextBookLoaded _loadedState() {
  final link = Link(
    heRef: 'בראשית א',
    index1: 1,
    path2: 'מפרש בדיקה.txt',
    index2: 1,
    connectionType: 'COMMENTARY',
    targetCategoryId: 1,
    targetFileType: 'txt',
  );

  return TextBookLoaded(
    book: TextBook(title: 'ספר בדיקה'),
    showLeftPane: false,
    content: const ['שורה א'],
    fontSize: 18,
    showSplitView: false,
    activeCommentators: const ['מפרש בדיקה'],
    commentatorGroups: const [],
    availableCommentators: const ['מפרש בדיקה'],
    links: [link],
    visibleLinks: const [],
    linksByLine: {
      1: [link],
    },
    tableOfContents: const [],
    removeNikud: false,
    visibleIndices: const [0],
    selectedIndex: 0,
    searchText: '',
  );
}

class _TestSettingsBloc extends Bloc<SettingsEvent, SettingsState>
    implements SettingsBloc {
  _TestSettingsBloc(super.initialState) {
    on<SettingsEvent>((event, emit) {});
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
