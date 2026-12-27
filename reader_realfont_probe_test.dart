import 'dart:convert';
import 'dart:io';
import 'package:html/parser.dart' as html_parser;
import 'package:flutter/gestures.dart';
import 'package:otzaria/text_book/models/book_notes.dart';
import 'package:otzaria/book_common/utils/commentators_menu.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/rendering.dart'
    show RenderCustomPaint, RenderParagraph, SelectedContent;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/book_source.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/link_types.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/data/sqlite/sqlite3_api.dart' show sqlite3;
import 'package:otzaria/plugins/repository/plugin_correction_draft_repository.dart';
import 'package:otzaria/plugins/services/plugin_correction_session_service.dart';
import 'package:otzaria/plugins/view/plugin_correction_paragraph.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_bloc.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_state.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/widgets/personal_note_content_view.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/book_common/models/commentator_group.dart';
import 'package:otzaria/text_book/utils/commentators_context_menu.dart'
    show kParagraphCommentatorsMenuLabel;
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';
import 'package:otzaria/text_book/view/selection/selected_text_copy.dart';
import 'package:otzaria/text_book/view/selection/enhanced_gesture_detector.dart';
import 'package:otzaria/text_book/view/selection/selection_sync_controller.dart';
import 'package:otzaria/text_book/view/widgets/continuous_reading_paragraph.dart';
import 'package:otzaria/text_display/text_display_exports.dart';
import 'package:otzaria/theme/app_tokens.dart';
import 'package:otzaria/widgets/feedback/edge_scrollbar_behavior.dart';
import 'package:otzaria/widgets/misc/app_context_menu.dart';
import 'package:otzaria/widgets/misc/link_context_menu_entry.dart';
import 'package:otzaria/widgets/misc/link_preview_overlay.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';
import 'package:otzaria/widgets/text/selection_copy_shortcuts.dart';

import '../../../support/search_engine_test_init.dart';
import '../../../fixtures/chavruta_note_markers.dart';

import 'package:otzaria/widgets/text/rtl_text_field.dart';

import '../../../test_helpers/memory_cache_provider.dart';
import '../../../test_helpers/activate_correction_paragraph.dart';
import '../../../test_helpers/stub_personal_notes_bloc.dart';
import '../../../test_helpers/stub_settings_bloc.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  for (final dpr in const [1.0, 1.25, 1.5])
  testWidgets('probe 8332b dpr=$dpr', (tester) async {
    await tester.runAsync(() async {
      final f = FontLoader('FrankRuhlCLM')
        ..addFont(rootBundle.load('fonts/FrankRuehlCLM-Medium.ttf'))
        ..addFont(rootBundle.load('fonts/FrankRuehlCLM-Bold.ttf'));
      await f.load();
    });
    tester.view.physicalSize = Size(1400 * dpr, 6000 * dpr);
    tester.view.devicePixelRatio = dpr;
    addTearDown(tester.view.reset);
    final all = (jsonDecode(File('/tmp/w8332/rashba.json').readAsStringSync()) as List).cast<String>();
    final content = all.sublist(0, 12);
    final loaded = _loadedState().copyWith(
      book: TextBook(title: 'רשב״א על בבא בתרא', id: 2478),
      content: content,
      visibleIndices: const [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11],
    );
    final textBloc = _RecordingTextBookBloc(loaded);
    final tab = TextBookTab(book: loaded.book, index: 0, blocOverride: textBloc);
    addTearDown(tab.dispose);
    final notesBloc = StubPersonalNotesBloc(const PersonalNotesState.initial());
    final settingsBloc = StubSettingsBloc(SettingsState.initial());
    addTearDown(notesBloc.close);
    addTearDown(settingsBloc.close);
    String? lastSelected;
    await tester.pumpWidget(
      MaterialApp(
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: MultiBlocProvider(
          providers: [
            BlocProvider<TextBookBloc>.value(value: textBloc),
            BlocProvider<PersonalNotesBloc>.value(value: notesBloc),
            BlocProvider<SettingsBloc>.value(value: settingsBloc),
          ],
          child: Scaffold(
            body: CombinedView(
              data: loaded.content,
              tab: tab,
              openBookCallback: (_) {},
              openLeftPaneTab: (_, {searchText}) {},
              textSize: 25,
              showCommentaryAsExpansionTiles: false,
            ),
          ),
        ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    String? clip;
    debugSelectedTextCopyHandler = (c) => clip = c.plainText;
    addTearDown(() => debugSelectedTextCopyHandler = null);
    for (final li in const [4, 6, 11]) {
    final plainLine = html_parser.parseFragment(content[li]).text!.trim();
    final key = plainLine.substring(0, 25);
    RenderParagraph? para;
    void visit(RenderObject o) {
      if (para != null) return;
      if (o is RenderParagraph && o.text.toPlainText().contains(key)) { para = o; return; }
      o.visitChildren(visit);
    }
    visit(tester.binding.renderViews.first);
    if (para == null) { print('NO PARA for $li'); continue; }
    final p = para!;
    final text = p.text.toPlainText();
    final all = RegExp(r'\S+').allMatches(text).toList();
    final words = [...all.take(6), ...all.skip(all.length - 3)];
    final ws = all;
    final pick = <int>{};
    if (const bool.fromEnvironment('br')) {
      for (var i = text.indexOf('\n'); i >= 0; i = text.indexOf('\n', i + 1)) {
        final before = ws.lastIndexWhere((m) => m.end <= i);
        for (var k = before - 6; k <= before + 2; k++) { if (k >= 0 && k < ws.length - 1) pick.add(k); }
      }
      print('BR count=${'\n'.allMatches(text).length} picks=${pick.length}');
    } else {
      for (var k = 0; k < 8 && k < ws.length - 1; k++) { pick.add(k); }
    }
    for (final wi in pick) {
      final w = ws[wi];
      final nx = ws[wi + 1];
      final boxes = p.getBoxesForSelection(TextSelection(baseOffset: w.start, extentOffset: w.end));
      final nboxes = p.getBoxesForSelection(TextSelection(baseOffset: nx.start, extentOffset: nx.end));
      if (boxes.isEmpty || nboxes.isEmpty) continue;
      final rect = boxes.first.toRect();
      final nrect = nboxes.first.toRect();
      if ((nrect.center.dy - rect.center.dy).abs() > 2) continue;
      final y = rect.center.dy;
      final from = p.localToGlobal(Offset(rect.right - 1, y));
      final gap = rect.left - nrect.right;
      final targets = <String, double>{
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
      final mode = const String.fromEnvironment('mode', defaultValue: 'drag');
      if (mode == 'dbl' || mode == 'dbldrag' || mode == 'shift') {
        final c = p.localToGlobal(rect.center);
        if (c.dy > 5990 || c.dy < 0) continue;
        if (mode == 'shift') {
          // click before the first letter, then shift+left arrow (RTL: forward) word length times
          final g0 = await tester.startGesture(p.localToGlobal(Offset(rect.right - 0.5, y)), kind: PointerDeviceKind.mouse);
          await g0.up();
          await tester.pump(const Duration(milliseconds: 400));
          await tester.pumpAndSettle();
          await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
          for (var k = 0; k < w.group(0)!.length; k++) {
            await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
            await tester.pump();
          }
          await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
          await tester.pumpAndSettle();
        } else {
          final g1 = await tester.startGesture(c, kind: PointerDeviceKind.mouse);
          await g1.up();
          await tester.pump(const Duration(milliseconds: 60));
          final g2 = await tester.startGesture(c, kind: PointerDeviceKind.mouse);
          if (mode == 'dbldrag') {
            await tester.pump(const Duration(milliseconds: 50));
            final to2 = p.localToGlobal(Offset(nrect.right - 2, y));
            await g2.moveTo(to2);
            await tester.pump(const Duration(milliseconds: 50));
          }
          await g2.up();
          await tester.pump(const Duration(milliseconds: 400));
          await tester.pumpAndSettle();
        }
        print('DPR$dpr L$li word=[${w.group(0)}] next=[${nx.group(0)}] at=$mode gap=${gap.toStringAsFixed(1)}');
        Element? el;
        for (final e in find.byType(AppContextMenuRegion).evaluate()) {
          final rb = e.renderObject as RenderBox;
          final r = rb.localToGlobal(Offset.zero) & rb.size;
          if (r.contains(c)) el = e;
        }
        final menu = (el!.widget as AppContextMenuRegion).menuBuilder(el, c);
        menu.singleWhere((e) => e.label == 'דווח על טעות בספר').onTap!();
        await tester.pump();
        await tester.tapAt(const Offset(5, 995));
        await tester.pumpAndSettle();
        continue;
      }
      for (final t in targets.entries) {
      final to = p.localToGlobal(Offset(t.value, y));
      if (to.dy > 5990 || to.dy < 0) continue;
      final g = await tester.startGesture(from, kind: PointerDeviceKind.mouse);
      await tester.pump(const Duration(milliseconds: 50));
      await g.moveTo(Offset.lerp(from, to, 0.5)!);
      await tester.pump(const Duration(milliseconds: 50));
      await g.moveTo(to);
      await tester.pump(const Duration(milliseconds: 50));
      await g.up();
      await tester.pumpAndSettle();
      print('DPR$dpr L$li word=[${w.group(0)}] next=[${nx.group(0)}] at=${t.key} gap=${gap.toStringAsFixed(1)}');
      if (const bool.fromEnvironment('copy')) {
        clip = null;
        await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
        await tester.sendKeyEvent(LogicalKeyboardKey.keyC);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
        await tester.pumpAndSettle();
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 5)));
        await tester.pumpAndSettle();
        print('COPY8332 [$clip]');
      }
      Element? el;
      for (final e in find.byType(AppContextMenuRegion).evaluate()) {
        final rb = e.renderObject as RenderBox;
        final r = rb.localToGlobal(Offset.zero) & rb.size;
        if (r.contains(to)) el = e;
      }
      final menu = (el!.widget as AppContextMenuRegion).menuBuilder(el, to);
      menu.singleWhere((e) => e.label == 'דווח על טעות בספר').onTap!();
      await tester.pump();
      await tester.tapAt(const Offset(5, 995));
      await tester.pumpAndSettle();
      }
    }
    }
  }, variant: TargetPlatformVariant.only(const String.fromEnvironment('plat') == 'android' ? TargetPlatform.android : TargetPlatform.windows));
}

TextBookLoaded _loadedState() {
  return TextBookLoaded(
    book: TextBook(title: 'ספר בדיקה'),
    showLeftPane: false,
    content: const ['שורה א'],
    fontSize: 18,
    showSplitView: false,
    showPageShapeView: false,
    activeCommentators: const [],
    commentatorGroups: const [],
    availableCommentators: const [],
    links: const [],
    visibleLinks: const [],
    linksByLine: const {},
    tableOfContents: const [],
    removeNikud: false,
    visibleIndices: const [0],
    selectedIndex: null,
    searchText: '',
  );
}

class _ClosedTextBookBloc extends Bloc<TextBookEvent, TextBookState>
    implements TextBookBloc {
  _ClosedTextBookBloc(super.initialState)
    : repository = _TestTextBookRepository(
        initialState is TextBookLoaded
            ? initialState.availableCommentators
            : const [],
      ) {
    on<TextBookEvent>((event, emit) {});
  }

  bool addWasCalled = false;

  @override
  final TextBookRepository repository;

  @override
  bool get isClosed => true;

  @override
  void add(TextBookEvent event) {
    addWasCalled = true;
    throw StateError('add לא אמור להיקרא כשה-bloc סגור');
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _RecordingTextBookBloc extends Bloc<TextBookEvent, TextBookState>
    implements TextBookBloc {
  _RecordingTextBookBloc(super.initialState)
    : repository = _TestTextBookRepository(
        initialState is TextBookLoaded
            ? initialState.availableCommentators
            : const [],
      ) {
    on<TextBookEvent>((event, emit) => received.add(event));
  }

  final List<TextBookEvent> received = [];

  @override
  final TextBookRepository repository;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _ListenerCountingTextBookBloc extends _RecordingTextBookBloc {
  _ListenerCountingTextBookBloc(super.initialState);

  int activeListeners = 0;

  @override
  Stream<TextBookState> get stream {
    final source = super.stream;
    return Stream<TextBookState>.multi((controller) {
      activeListeners++;
      final subscription = source.listen(
        controller.add,
        onError: controller.addError,
        onDone: controller.close,
      );
      controller.onCancel = () {
        activeListeners--;
        return subscription.cancel();
      };
    }, isBroadcast: true);
  }
}

class _TestTextBookRepository implements TextBookRepository {
  _TestTextBookRepository(this.commentators);

  final List<String> commentators;

  @override
  Future<List<Link>> getBookLinksInRange(
    TextBook book, {
    required int startIndex,
    required int endIndex,
    Iterable<String>? targetBookTitles,
  }) async => [
    for (final title in commentators)
      Link(
        heRef: '',
        index1: startIndex + 1,
        path2: title,
        index2: 1,
        connectionType: 'commentary',
      ),
  ];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// ה-SelectionArea של אזור הטקסט הראשי, לפי סוג המפתח שלו. חיפוש לפי סוג
/// המפתח הוא מה שמכשיל נסיגה חזרה ל-ValueKey שנגזר ממונה revision.
Finder _combinedSelectionAreaFinder() => find.byWidgetPredicate(
  (w) => w is SelectionArea && w.key is GlobalKey<SelectionAreaState>,
);
