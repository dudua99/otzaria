import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/book_common/models/commentator_group.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_bloc.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_event.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_state.dart';
import 'package:otzaria/personal_notes/widgets/inline_note_editor.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/data/data_providers/file_system_library_provider.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/text_book/view/error_report_dialog.dart';
import 'package:otzaria/text_book/view/selection/selected_text_copy.dart';
import 'package:otzaria/text_display/text_display_exports.dart';

import 'package:otzaria/text_book/utils/commentators_context_menu.dart';
import 'package:otzaria/book_common/utils/reader_context_menu.dart';

import '../test_helpers/memory_cache_provider.dart';
import '../test_helpers/reading_toc.dart';
import '../test_helpers/stub_settings_bloc.dart';

final _counts = <String, int>{};
var _linkQueries = 0;

void _count() {
  debugOnRebuildDirtyWidget = (e, builtOnce) {
    final k = e.widget.runtimeType.toString();
    _counts[k] = (_counts[k] ?? 0) + 1;
  };
}

String _report(String phase) {
  final total = _counts.values.fold<int>(0, (a, b) => a + b);
  final top = (_counts.entries.toList()..sort((a, b) => b.value - a.value))
      .take(18)
      .map((e) => '${e.key}=${e.value}')
      .join(', ');
  final menu =
      (_counts.entries
              .where(
                (e) => RegExp(
                  r'Menu|Submenu|Kb|Preview|Overlay|Paragraph|Line|Reader|Combined|Scroll',
                ).hasMatch(e.key),
              )
              .toList()
            ..sort((a, b) => b.value - a.value))
          .map((e) => '${e.key}=${e.value}')
          .join(', ');
  final s =
      'PROBE $phase total=$total linkQueries=$_linkQueries | $top\n   MENU: $menu';
  _counts.clear();
  _linkQueries = 0;
  return s;
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 5)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });
  for (final gap in [20, 3000])
    for (final continuous in [false, true]) {
      testWidgets('probe speed54 gap=$gap continuous=$continuous', (
        tester,
      ) async {
        tester.view.physicalSize = const Size(1280, 800);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final commentators = [for (var i = 0; i < 12; i++) 'מפרש $i'];
        final data = <String>[
          for (var i = 0; i < 3000; i++)
            if (i % gap == 0)
              '<h2>פרק $i</h2>'
            else
              'שורה מספר $i אמר רבי יוחנן הלכה כרבי מאיר ועוד מילים רבות',
        ];
        final linksByLine = <int, List<Link>>{
          for (var i = 1; i <= 3000; i++)
            i: [
              for (final t in commentators)
                Link(
                  heRef: '$t $i',
                  index1: i,
                  path2: t,
                  index2: 1,
                  connectionType: 'commentary',
                ),
              Link(
                heRef: 'קישור $i',
                index1: i,
                path2: 'ספר מקושר',
                index2: i,
                connectionType: 'reference',
              ),
            ],
        };
        final book = TextBook(title: 'ספר בדיקה');
        final bloc = _TextBookBloc(
          _loadedState(
            book: book,
            availableCommentators: commentators,
            continuous: continuous,
            data: data,
            linksByLine: linksByLine,
          ),
        );
        final settingsBloc = StubSettingsBloc(SettingsState.initial());
        final notesBloc = _PersonalNotesBloc(
          const PersonalNotesState.initial(),
        );
        final tab = TextBookTab(book: book, index: 0);
        addTearDown(() async {
          debugOnRebuildDirtyWidget = null;
          await tester.pumpWidget(const SizedBox.shrink());
          await tester.pump(const Duration(milliseconds: 20));
          tab.dispose();
          await bloc.close();
          await settingsBloc.close();
          await notesBloc.close();
        });
        await tester.pumpWidget(
          MultiBlocProvider(
            providers: [
              BlocProvider<TextBookBloc>.value(value: bloc),
              BlocProvider<PersonalNotesBloc>.value(value: notesBloc),
              BlocProvider<SettingsBloc>.value(value: settingsBloc),
            ],
            child: MaterialApp(
              locale: const Locale('he', 'IL'),
              localizationsDelegates: GlobalMaterialLocalizations.delegates,
              supportedLocales: const [Locale('he', 'IL')],
              home: Scaffold(
                body: CombinedView(
                  data: data,
                  openBookCallback: (_) {},
                  openLeftPaneTab: (_, {searchText}) {},
                  textSize: 18,
                  showCommentaryAsExpansionTiles: false,
                  onOpenPersonalNotes: () {},
                  isPersonalNotesTabActive: () => true,
                  onSelectedTextChanged: (text, line, column) {},
                  tab: tab,
                ),
              ),
            ),
          ),
        );
        await _settle(tester);
        _count();
        _counts.clear();
        final mouse = await tester.createGesture(
          kind: PointerDeviceKind.mouse,
          buttons: kSecondaryMouseButton,
        );
        await mouse.addPointer(location: const Offset(1, 1));
        addTearDown(mouse.removePointer);
        Future<void> rightClick(String text) async {
          final p = tester.allRenderObjects
              .whereType<RenderParagraph>()
              .firstWhere((r) => r.text.toPlainText().contains(text));
          final c = p.localToGlobal(p.size.center(Offset.zero));
          await mouse.moveTo(c);
          await tester.pump();
          _counts.clear();
          final sw = Stopwatch()..start();
          await mouse.down(c);
          await tester.pump();
          await mouse.up();
          await tester.pump();
          // ignore: avoid_print
          print(
            'PROBE-TIME gap=$gap continuous=$continuous menu open ${sw.elapsedMicroseconds} us',
          );
          await _settle(tester);
        }

        await rightClick('שורה מספר 5 ');
        // ignore: avoid_print
        print(_report('1-first-right-click'));
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await _settle(tester);
        // ignore: avoid_print
        print(_report('2-escape'));
        await rightClick('שורה מספר 5 ');
        // ignore: avoid_print
        print(_report('3-second-right-click-same-line'));
        final comm = find.text(kParagraphCommentatorsMenuLabel);
        if (comm.evaluate().isNotEmpty) {
          await mouse.moveTo(tester.getCenter(comm.first));
          await _settle(tester);
          // ignore: avoid_print
          print(_report('4-hover-commentators-submenu'));
          final item = find.textContaining('מפרש 3');
          if (item.evaluate().isNotEmpty) {
            await mouse.moveTo(tester.getCenter(item.last));
            await _settle(tester);
            await tester.pump(const Duration(milliseconds: 500));
            await _settle(tester);
            // ignore: avoid_print
            print(_report('5-hover-commentator-preview'));
          } else {
            // ignore: avoid_print
            print('PROBE no commentator item');
          }
        } else {
          // ignore: avoid_print
          print('PROBE no commentators entry');
        }
        final links = find.text(kReaderLinksMenuLabel);
        if (links.evaluate().isNotEmpty) {
          await mouse.moveTo(tester.getCenter(links.first));
          await _settle(tester);
          // ignore: avoid_print
          print(_report('6-hover-links-submenu'));
          final item = find.textContaining('קישור 6');
          if (item.evaluate().isNotEmpty) {
            await mouse.moveTo(tester.getCenter(item.last));
            await _settle(tester);
            await tester.pump(const Duration(milliseconds: 500));
            await _settle(tester);
            // ignore: avoid_print
            print(_report('7-hover-link-preview'));
          }
        }
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await _settle(tester);
        await rightClick('שורה מספר 8 ');
        // ignore: avoid_print
        print(_report('8-right-click-other-line'));
      });
    }
}

TextBookLoaded _loadedState({
  required TextBook book,
  required List<String> availableCommentators,
  int? selectedIndex,
  required bool continuous,
  required List<String> data,
  Map<int, List<Link>>? linksByLine,
  TextDisplayPolicy? displayPolicy,
}) {
  return TextBookLoaded(
    book: book,
    showLeftPane: false,
    content: data,
    fontSize: 18,
    showSplitView: false,
    showPageShapeView: false,
    activeCommentators: const [],
    commentatorGroups: [
      if (availableCommentators.isNotEmpty)
        CommentatorGroup(title: 'ראשונים', commentators: availableCommentators),
    ],
    availableCommentators: availableCommentators,
    links: const [],
    visibleLinks: const [],
    linksByLine:
        linksByLine ??
        {
          1: [
            for (final title in availableCommentators) _commentaryLink(title),
          ],
        },
    tableOfContents: headerToc(data),
    removeNikud: false,
    visibleIndices: List.generate(data.length, (index) => index),
    selectedIndex: selectedIndex,
    selectedIndices: selectedIndex == null ? const {} : {selectedIndex},
    continuousReadingMode: continuous,
    searchText: '',
    displayPolicy: displayPolicy,
  );
}

Link _commentaryLink(String title) => Link(
  heRef: '',
  index1: 1,
  path2: title,
  index2: 1,
  connectionType: 'commentary',
);

class _TextBookBloc extends Bloc<TextBookEvent, TextBookState>
    implements TextBookBloc {
  _TextBookBloc(super.initialState) {
    on<TextBookEvent>((event, emit) {
      if (event is UpdateLinks && state is TextBookLoaded) {
        final links = event.links.cast<Link>();
        emit(
          (state as TextBookLoaded).copyWith(
            links: links,
            linksByLine: {1: links},
          ),
        );
      }
    });
  }

  @override
  late final TextBookRepository repository = _TextBookRepository(
    (state as TextBookLoaded).availableCommentators,
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _TextBookRepository implements TextBookRepository {
  _TextBookRepository(this.commentators);

  final List<String> commentators;

  @override
  Future<List<Link>> getBookLinksInRange(
    TextBook book, {
    required int startIndex,
    required int endIndex,
    Iterable<String>? targetBookTitles,
  }) async {
    _linkQueries++;
    return [for (final title in commentators) _commentaryLink(title)];
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _PersonalNotesBloc extends Bloc<PersonalNotesEvent, PersonalNotesState>
    implements PersonalNotesBloc {
  _PersonalNotesBloc(super.initialState) {
    on<PersonalNotesEvent>((event, emit) => received.add(event));
  }

  final List<PersonalNotesEvent> received = [];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
