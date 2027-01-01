import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:otzaria/bookmarks/bloc/bookmark_bloc.dart';
import 'package:otzaria/bookmarks/bloc/bookmark_state.dart';
import 'package:otzaria/bookmarks/models/bookmark.dart';
import 'package:otzaria/bookmarks/models/bookmark_group.dart';
import 'package:otzaria/bookmarks/view/bookmark_screen.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/widgets/lists/compact_list_row.dart';
import 'package:otzaria/widgets/misc/app_context_menu.dart';
import 'package:otzaria/workspaces/bloc/workspace_bloc.dart';
import 'package:otzaria/workspaces/bloc/workspace_state.dart';
import 'package:otzaria/workspaces/workspace.dart';
import 'package:otzaria/workspaces/workspace_scope.dart';

import '../helpers/memory_settings_cache.dart';

class _StubBookmarkBloc extends Cubit<BookmarkState> implements BookmarkBloc {
  _StubBookmarkBloc(super.state);

  final removedIndexes = <int>[];
  final removedBookmarks = <Bookmark>[];
  final editedBookmarks = <Bookmark>[];
  final assigned = <String>[];
  BookmarkGroup? savedGroup;

  void replaceBookmarks(List<Bookmark> bookmarks) =>
      emit(state.copyWith(bookmarks: bookmarks));

  @override
  bool removeBookmark(int index) {
    removedIndexes.add(index);
    removedBookmarks.add(state.bookmarks[index]);
    return true;
  }

  @override
  void updateBookmarkLabel(int index, String? label) {
    editedBookmarks.add(state.bookmarks[index]);
  }

  @override
  BookmarkGroup? findSimilarGroup(
    Set<String> identities, {
    WorkspaceScope scope = WorkspaceScope.all,
  }) => null;

  @override
  void addGroup(BookmarkGroup group) => savedGroup = group;

  @override
  Future<int?> assignSharedBookmarks(String workspaceId) async {
    assigned.add(workspaceId);
    return 1;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _StubWorkspaceBloc extends Cubit<WorkspaceState>
    implements WorkspaceBloc {
  _StubWorkspaceBloc(super.state);

  void removeActiveWorkspace() {
    final remaining = state.workspaces
        .where((workspace) => workspace.id != state.activeWorkspaceId)
        .toList();
    emit(
      state.copyWith(
        workspaces: remaining,
        activeWorkspaceId: remaining.first.id,
      ),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _StubTabsBloc extends Cubit<TabsState> implements TabsBloc {
  _StubTabsBloc(super.state);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}


Bookmark _mk(int i, TextBook book) => Bookmark(
  ref: '${book.title} ${i + 1}',
  book: book,
  index: i,
  createdAt: DateTime(2025, 1, 1).add(Duration(minutes: i)),
);

void main() {
  setUp(() async {
    await Settings.init(cacheProvider: MemorySettingsCache());
  });

  for (final n in [200, 2000]) {
    for (final inNav in [true, false]) {
      testWidgets('parent rebuild cost n=$n nav=$inNav', (tester) async {
        final target = TextBook(title: 'ספר היעד', filePath: '/fake/t.txt');
        final books = List.generate(
          300,
          (i) => TextBook(title: 'ספר $i', filePath: '/fake/$i.txt'),
        );
        final items = [
          for (var i = 0; i < n; i++)
            _mk(i, i % 200 == 0 ? target : books[i % 300]),
        ];
        final bloc = _StubBookmarkBloc(BookmarkState(bookmarks: items));
        final ws = _StubWorkspaceBloc(
          WorkspaceState(workspaces: const [], isLoading: false),
        );
        addTearDown(bloc.close);
        addTearDown(ws.close);
        late StateSetter rebuild;
        var tick = 0;
        await tester.pumpWidget(
          MaterialApp(
            home: MultiBlocProvider(
              providers: [
                BlocProvider<BookmarkBloc>.value(value: bloc),
                BlocProvider<WorkspaceBloc>.value(value: ws),
              ],
              child: Scaffold(
                body: StatefulBuilder(
                  builder: (context, setState) {
                    rebuild = setState;
                    return Column(
                      children: [
                        Text('$tick'),
                        Expanded(
                          child: BookmarkView(
                            bookFilter: inNav ? target : null,
                            useNavigationSearch: inNav,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        );
        await tester.pump();
        final times = <int>[];
        for (var r = 0; r < 30; r++) {
          rebuild(() => tick++);
          final sw = Stopwatch()..start();
          await tester.pump();
          times.add(sw.elapsedMicroseconds);
        }
        times.sort();
        // ignore: avoid_print
        print('RESULT n=$n nav=$inNav median_us=${times[15]} p90=${times[27]}');
      });
    }
  }
}
