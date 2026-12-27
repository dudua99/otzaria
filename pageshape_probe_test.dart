import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/book_common/models/commentator_group.dart';
import 'package:otzaria/book_protection/repository/book_protection_repository.dart';
import 'package:otzaria/data/data_providers/book_composite_key.dart';
import 'package:otzaria/data/data_providers/library_provider_manager.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/pdf_book/view/pdf_commentary_panel.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/text_display/models/text_display_profile.dart';
import 'package:otzaria/widgets/commentary/links_list_view.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_bloc.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/text_book/view/commentary_list_base.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';
import 'package:otzaria/text_book/view/selection/selection_sync_controller.dart';

import '../../test_helpers/fake_commentary_library_provider.dart';
import '../../test_helpers/memory_cache_provider.dart';
import '../../test_helpers/stub_personal_notes_bloc.dart';
import '../../test_helpers/stub_settings_bloc.dart';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:otzaria/widgets/misc/app_menu_exports.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });
  final all = (jsonDecode(File('/tmp/w8332/rashba.json').readAsStringSync()) as List).cast<String>();
  final isMain = const String.fromEnvironment('col') != 'side';
  for (final dpr in const [1.0, 1.25, 1.5])
  testWidgets('pageshape probe main=$isMain dpr=$dpr', (tester) async {
    await tester.runAsync(() async {
      for (final e in {'NotoRashiHebrew': ['fonts/NotoRashiHebrew-VariableFont_wght.ttf'], 'FrankRuhlCLM': ['fonts/FrankRuehlCLM-Medium.ttf', 'fonts/FrankRuehlCLM-Bold.ttf']}.entries) {
        final f = FontLoader(e.key);
        for (final a in e.value) { f.addFont(rootBundle.load(a)); }
        await f.load();
      }
    });
    tester.view.physicalSize = Size((isMain ? 900 : 420) * dpr, 6000 * dpr);
    tester.view.devicePixelRatio = dpr;
    addTearDown(tester.view.reset);
    final content = all.sublist(0, 12);
    final bloc = _RecordingTextBookBloc(_loadedState(isMain ? content : const ['שורה']));
    final notes = StubPersonalNotesBloc(const PersonalNotesState.initial());
    final settings = StubSettingsBloc();
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await bloc.close();
      await notes.close();
      await settings.close();
    });
    await tester.pumpWidget(MaterialApp(
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: MultiBlocProvider(
          providers: [
            BlocProvider<TextBookBloc>.value(value: bloc),
            BlocProvider<PersonalNotesBloc>.value(value: notes),
            BlocProvider<SettingsBloc>.value(value: settings),
          ],
          child: Scaffold(
            body: SimpleTextViewer(
              content: content,
              fontSize: isMain ? 25 : 18,
              openBookCallback: (_) {},
              isMainText: isMain,
              bookTitle: isMain ? null : 'רשב״א על בבא בתרא',
              reportBook: isMain ? null : TextBook(title: 'רשב״א על בבא בתרא', id: 2478),
            ),
          ),
        ),
      ),
    ));
    await tester.pumpAndSettle();
    for (final li in const [3, 4, 6, 11]) {
      final key = all[li].replaceAll(RegExp(r'<[^>]+>'), '').trim().substring(0, 14);
      RenderParagraph? para;
      void visit(RenderObject o) {
        if (para != null) return;
        if (o is RenderParagraph && o.text.toPlainText().contains(key)) { para = o; return; }
        o.visitChildren(visit);
      }
      visit(tester.binding.renderViews.first);
      if (para == null) { print('NO PARA L$li'); continue; }
      final p = para!;
      final text = p.text.toPlainText();
      final base = text.indexOf(key);
      final ws = RegExp(r'\S+').allMatches(text).where((m) => m.start >= base).toList();
      final pick = <int>{for (var k = 0; k < 6; k++) k};
      final lineEnd = text.indexOf('\n', base);
      for (var i = text.indexOf('\n', base); i >= 0 && i < base + all[li].length + 50; i = text.indexOf('\n', i + 1)) {
        final before = ws.lastIndexWhere((m) => m.end <= i);
        for (var k = before - 4; k <= before + 1; k++) { if (k >= 0 && k < ws.length - 1) pick.add(k); }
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
        final gap = rect.left - nrect.right;
        final mode = const String.fromEnvironment('mode', defaultValue: 'drag');
        final targets = mode == 'dbl' ? {'dbl': rect.center.dx} : <String, double>{
          'inLast': rect.left + 1, 'edge': rect.left,
          'space1/4': rect.left - gap * 0.25, 'space1/2': rect.left - gap * 0.5, 'space3/4': rect.left - gap * 0.75,
          'next+0': nrect.right, 'next-1': nrect.right - 1, 'next-2': nrect.right - 2, 'next-3': nrect.right - 3,
        };
        for (final t in targets.entries) {
          final from = p.localToGlobal(Offset(rect.right - 1, y));
          final to = p.localToGlobal(Offset(t.value, y));
          if (to.dy > 5990 || to.dy < 0) continue;
          if (mode == 'dbl') {
            final g1 = await tester.startGesture(to, kind: PointerDeviceKind.mouse);
            await g1.up();
            await tester.pump(const Duration(milliseconds: 60));
            final g2 = await tester.startGesture(to, kind: PointerDeviceKind.mouse);
            await g2.up();
            await tester.pump(const Duration(milliseconds: 400));
          } else {
            final g = await tester.startGesture(from, kind: PointerDeviceKind.mouse);
            await tester.pump(const Duration(milliseconds: 50));
            await g.moveTo(Offset.lerp(from, to, 0.5)!);
            await tester.pump(const Duration(milliseconds: 50));
            await g.moveTo(to);
            await tester.pump(const Duration(milliseconds: 50));
            await g.up();
          }
          await tester.pumpAndSettle();
          print('DPR$dpr L$li word=[${w.group(0)}] next=[${nx.group(0)}] at=${t.key} gap=${gap.toStringAsFixed(1)}');
          Element? el;
          for (final e in find.byType(AppContextMenuRegion).evaluate()) {
            final rb = e.renderObject as RenderBox;
            final r = rb.localToGlobal(Offset.zero) & rb.size;
            if (r.contains(to)) el = e;
          }
          if (el == null) { print('NO REGION'); continue; }
          final menu = (el.widget as AppContextMenuRegion).menuBuilder(el, to);
          AppContextMenuEntry? rep;
          void find2(List<AppContextMenuEntry> es) {
            for (final e in es) {
              if (e.label == 'דווח על טעות בספר' || e.label == 'על טעות בספר') rep = e;
              if (e.children != null) find2(e.children!);
              if (e.childrenBuilder != null) find2(e.childrenBuilder!());
            }
          }
          find2(menu);
          if (rep == null) { print('NO REPORT ENTRY: ${menu.map((e) => e.label).toList()}'); continue; }
          rep!.onTap!();
          await tester.pump();
          await tester.tapAt(const Offset(2, 5990));
          await tester.pumpAndSettle();
        }
      }
    }
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
}
TextBookLoaded _loadedState(
  List<String> content, {
  List<String> activeCommentators = const [],
}) => TextBookLoaded(
  book: TextBook(title: 'ספר בדיקה'),
  showLeftPane: false,
  content: content,
  fontSize: 18,
  showSplitView: false,
  showPageShapeView: true,
  activeCommentators: activeCommentators,
  commentatorGroups: const [],
  availableCommentators: activeCommentators,
  links: const [],
  visibleLinks: const [],
  linksByLine: const {},
  tableOfContents: const [],
  removeNikud: false,
  visibleIndices: const [0],
  selectedIndex: 0,
  searchText: '',
);

TextBookLoaded _commentaryState() {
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

class _RecordingTextBookBloc extends Bloc<TextBookEvent, TextBookState>
    implements TextBookBloc {
  _RecordingTextBookBloc(super.initialState) {
    on<TextBookEvent>((event, emit) => received.add(event));
  }

  final List<TextBookEvent> received = [];

  @override
  final TextBookRepository repository = _Repository();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Repository implements TextBookRepository {
  @override
  Future<List<Link>> getBookLinksInRange(
    TextBook book, {
    required int startIndex,
    required int endIndex,
    Iterable<String>? targetBookTitles,
  }) async => const [];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _ContentLink extends Link {
  _ContentLink({
    required super.heRef,
    required super.index1,
    required super.path2,
    required super.index2,
    required super.connectionType,
    required this.body,
  });

  final String body;

  @override
  Future<String> get content => Future.value(body);

  @override
  Future<String> get displayReference => Future.value(fallbackDisplayReference);
}
