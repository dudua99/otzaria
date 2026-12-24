// QA btn-comm3 (99-U1): the real TextBookBloc + real repository on a real library.
// Per click: the links of the clicked rows (source line inside the clicked indices), dev vs branch.
// SG_LIB=/path/seforim.db SG_OUT=/path/out.tsv
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/commentators_tab_screen.dart';

import '../helpers/memory_settings_cache.dart';

class _Repo extends TextBookRepository {
  _Repo() : super(fileSystem: FileSystemData.instance);
  int reads = 0;

  @override
  Future<List<Link>> getBookLinksInRange(
    TextBook book, {
    required int startIndex,
    required int endIndex,
    Iterable<String>? targetBookTitles,
  }) {
    reads++;
    return super.getBookLinksInRange(book, startIndex: startIndex, endIndex: endIndex, targetBookTitles: targetBookTitles);
  }
}

String key(Link l) => '${l.path2}|${l.index1}|${l.index1End}|${l.index2}|${l.connectionType}|${l.heRef}';
String hashOf(Iterable<String> xs) => sha1.convert(utf8.encode((xs.toList()..sort()).join('\n'))).toString().substring(0, 12);

Future<void> idle(TextBookBloc bloc) async {
  // quiet = not loading and no new state for 300 ms (a load first resolves the
  // commentators asynchronously before it sets linksLoading).
  final deadline = DateTime.now().add(const Duration(seconds: 90));
  var last = bloc.state;
  var quietSince = DateTime.now();
  while (true) {
    await Future<void>.delayed(const Duration(milliseconds: 10));
    if (DateTime.now().isAfter(deadline)) fail('timeout');
    final st = bloc.state;
    if (!identical(st, last) || (st as TextBookLoaded).linksLoading) {
      last = st;
      quietSince = DateTime.now();
      continue;
    }
    if (DateTime.now().difference(quietSince).inMilliseconds >= 300) return;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('btn-comm3 qa weak', () async {
    final env = Platform.environment;
    final out = File(env['SG_OUT']!);
    void say(String m) => out.writeAsStringSync('$m\n', mode: FileMode.append);
    say('pid $pid');
    while (!File(env['SG_GO']!).existsSync()) {
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }
    final log = debugPrint;
    debugPrint = (String? m, {int? wrapWidth}) {};
    await Settings.init(cacheProvider: MemorySettingsCache());
    await Settings.setValue<String>(SettingsRepository.keyDbEffectivePath, env['SG_LIB']!);
    await SqliteDataProvider.instance.initialize();
    final (title, id, cat, total) = ('בראשית', 1, 2, 1584);
    final book = TextBook(id: id, title: title, categoryId: cat);
    final toc = await SqliteDataProvider.instance.getBookTocFromDb(title, cat) ?? const [];
    final children = toc.expand((e) => e.children).toList();
    final chapters = children.isNotEmpty ? children : toc;
    final repo = _Repo();
    final bloc = TextBookBloc(repository: repo, initialState: TextBookInitial.named(book, 0, false, const []));
    final ch = chapters.first;
    // ignore: invalid_use_of_visible_for_testing_member
    bloc.emit(TextBookLoaded(
      book: book, showLeftPane: false, content: List<String>.filled(total, ''), fontSize: 18,
      showSplitView: true, showPageShapeView: false, activeCommentators: const [], commentatorGroups: const [],
      availableCommentators: const [], commentatorsLoaded: true, hasExplicitCommentators: true,
      links: const [], visibleLinks: const [], linksByLine: const {}, tableOfContents: toc, removeNikud: false,
      visibleIndices: [ch.index, ch.index + 1], selectedIndex: null, searchText: ''));
    final end = chapterEndLineIndex(chapters, ch, total);
    var sw = Stopwatch()..start();
    bloc.add(LoadAllLinksForIndices(List<int>.generate(end - ch.index + 1, (j) => ch.index + j)));
    await idle(bloc);
    say('chapter ${sw.elapsedMilliseconds - 300} ms reads ${repo.reads}');
    for (final row in [ch.index + 1, ch.index + 5, ch.index + 10, ch.index + 20]) {
      final r0 = repo.reads;
      sw = Stopwatch()..start();
      bloc.add(LoadAllLinksForIndices([row]));
      await idle(bloc);
      say('row $row ${sw.elapsedMilliseconds - 300} ms reads ${repo.reads - r0} links ${(bloc.state as TextBookLoaded).links.length}');
    }
    await bloc.close();
    debugPrint = log;
  }, timeout: const Timeout(Duration(minutes: 30)));
}
