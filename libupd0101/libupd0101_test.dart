// Local-only harness for libupd0101 (never part of a PR).
// MODE=v44: build the index on v44, create notes, bookmarks, history.
// MODE=upd: update v44 -> v45 from a mirror folder (StartLibraryMirrorUpdate,
//           the path of the app's update-from-drive), wait for the re-index.
// MODE=after: restart, report everything again.
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/bookmarks/bloc/bookmark_bloc.dart';
import 'package:otzaria/bookmarks/models/bookmark.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/error_log_file.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/history/bloc/history_event.dart';
import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/indexing/bloc/indexing_state.dart';
import 'package:otzaria/library_update/bloc/library_update_bloc.dart';
import 'package:otzaria/library_update/mirror/library_mirror.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/repository/personal_notes_repository.dart';
import 'package:otzaria/personal_notes/utils/personal_notes_book_key.dart';
import 'package:otzaria/search/seforim/seforim_backend.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tour/models/tour_steps.dart';

const _mode = String.fromEnvironment('MODE');
const _out = String.fromEnvironment('OUT');
const _mirror = String.fromEnvironment('MIRROR');
const _marksJson = r'''[{"id": 3552, "title": "רלב\"ג ביאור המלות על התורה", "marks": [{"kind": "moved", "old": 6076, "new": 6075, "sel": "תקיימו אלו הדברים עם שהם כמו ע"}, {"kind": "fuzzy", "old": 6064, "new": 6063, "sel": "והיה כי יבאו עליך כל הדברים הא"}]}, {"id": 7617, "title": "דרכי תשובה - ד", "marks": [{"kind": "moved", "old": 1800, "new": 1801, "sel": "גון ביצה וכיוצא בה. ביאור הגר\""}, {"kind": "fuzzy", "old": 1688, "new": 1689, "sel": "(סז) וכן שאר בני מעיים. עי' בי"}]}, {"id": 3704, "title": "מנחת שי על תהלים", "marks": [{"kind": "moved", "old": 2310, "new": 2309, "sel": "והגימ\"ל רפויה ועיין מ\"ש מכלל"}]}, {"id": 3655, "title": "קיצור בעל הטורים על בראשית", "marks": [{"kind": "moved", "old": 263, "new": 268, "sel": "והוא עולה בחשבון יצחק וכן ארב"}, {"kind": "fuzzy", "old": 553, "new": 563, "sel": "ברכתך ב' במסורה ויקח ברכתך. על"}]}, {"id": 2853, "title": "מהרש\"א - חידושי אגדות על תמיד", "marks": [{"kind": "moved", "old": 21, "new": 24, "sel": "פרש״י בספר אינה אלא רנה של תור"}, {"kind": "fuzzy", "old": 22, "new": 25, "sel": "ת״ח מרבים שלום בעולם שנאמר וכל"}]}]''';

void _note(String s) {
  // ignore: avoid_print
  print('[LIBUPD] $s');
  File('$_out/log-$_mode.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _waitUntil(WidgetTester tester, bool Function() ok,
    {Duration timeout = const Duration(minutes: 3)}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 200));
  }
}

Future<T> _await<T>(WidgetTester tester, Future<T> f,
    {Duration timeout = const Duration(minutes: 5)}) async {
  T? value;
  Object? error;
  var done = false;
  f.then((v) {
    value = v;
    done = true;
  }, onError: (Object e) {
    error = e;
    done = true;
  });
  await _waitUntil(tester, () => done, timeout: timeout);
  if (error != null) throw error!;
  return value as T;
}

String _diag() {
  final d = SeforimBackend.instance.collectDiagnostics(includeActiveElapsed: false)
    ..remove('load');
  return jsonEncode(d);
}

bool _indexIdle(BuildContext ctx) {
  final d = SeforimBackend.instance.collectDiagnostics(includeActiveElapsed: false);
  return d['library'] == 'open' &&
      d['libraryIndex'] == 'current' &&
      d['libraryJob'] == null &&
      ctx.read<IndexingBloc>().state is! IndexingInProgress;
}

Future<void> _waitIndex(WidgetTester tester, BuildContext ctx, String label,
    {Duration max = const Duration(minutes: 60)}) async {
  final t0 = DateTime.now();
  var last = '';
  var maxWrite = 0;
  var stable = 0;
  while (DateTime.now().difference(t0) < max) {
    await _pumpFor(tester, const Duration(seconds: 5));
    final d = _diag();
    final m = RegExp(r'"booksToWrite":(\d+)').firstMatch(d);
    if (m != null && int.parse(m.group(1)!) > maxWrite) maxWrite = int.parse(m.group(1)!);
    final short = d.replaceAll(RegExp(r'"libraryJobProgress":"[^"]*"'), '');
    if (short != last) {
      _note('INDEX $label t=${DateTime.now().difference(t0).inSeconds}s $d indexing=${ctx.read<IndexingBloc>().state.runtimeType}');
      last = short;
    }
    stable = _indexIdle(ctx) ? stable + 1 : 0;
    if (stable >= 6) break;
  }
  _note('INDEX $label done after ${DateTime.now().difference(t0).inSeconds}s maxBooksToWrite=$maxWrite final=${_diag()} indexing=${ctx.read<IndexingBloc>().state}');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('libupd $_mode', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    final errFile = File(ErrorLogFile.resolvePath());
    final errStart = errFile.existsSync() ? errFile.lengthSync() : 0;
    _note('mode=$_mode root=${await AppPaths.getDataRootPath()} lib=${await AppPaths.getLibraryPath()} index=${await AppPaths.getIndexPath()} errors=${errFile.path} size0=$errStart');
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    final ctx = tester.element(find.byType(App));
    ctx.read<BookmarkBloc>();
    ctx.read<HistoryBloc>();
    final upd = ctx.read<LibraryUpdateBloc>();
    final updLog = upd.stream.listen((s) => _note('UPDSTATE ${s.status.name} hasUpdate=${s.hasUpdate} changed=${s.changedBookIds.length} fullRefresh=${s.requiresFullIndexRefresh} tags=${s.appliedReleaseTags} err=${s.errorMessage}'));
    await _pumpFor(tester, const Duration(seconds: 15));
    final library = await _await(tester, DataRepository.instance.library);
    final marks = (jsonDecode(_marksJson) as List).cast<Map<String, dynamic>>();
    TextBook? byTitle(String t) {
      for (final b in library.getAllBooks()) {
        if (b is TextBook && b.title == t) return b;
      }
      return null;
    }

    final notesRepo = PersonalNotesRepository();

    if (_mode == 'v44') {
      await _waitIndex(tester, ctx, 'v44-build');
      final bm = ctx.read<BookmarkBloc>();
      final hist = <Bookmark>[];
      for (final m in marks) {
        final book = byTitle(m['title'] as String);
        _note('BOOK ${m['title']} found=${book != null}');
        if (book == null) continue;
        final key = personalNotesBookKey(book);
        for (final mk in (m['marks'] as List).cast<Map<String, dynamic>>()) {
          final old = mk['old'] as int;
          final r = await _await(tester, notesRepo.addNote(
            bookId: key,
            lineNumber: old + 1,
            content: 'libupd ${mk['kind']} ${m['id']}:$old',
            contentPlain: 'libupd ${mk['kind']} ${m['id']}:$old',
            contentFormat: PersonalNoteContentFormat.values.first,
            selectedText: mk['sel'] as String,
          ));
          _note('NOTE-ADD $key line=${old + 1} -> ${r.length} notes');
          if (mk['kind'] == 'moved') {
            final ok = await _await(tester, bm.addBookmarkAndSave(
                ref: 'libupd ${m['id']}:$old', book: book, index: old));
            _note('BOOKMARK-ADD ${m['title']} index=$old ok=$ok');
          } else {
            hist.add(Bookmark(ref: 'libupd hist ${m['id']}:$old', book: book, index: old));
          }
        }
      }
      ctx.read<HistoryBloc>().add(BulkAddHistory(hist));
      await _pumpFor(tester, const Duration(seconds: 3));
      ctx.read<HistoryBloc>().add(FlushHistory());
      await _pumpFor(tester, const Duration(seconds: 3));
    }

    if (_mode == 'upd') {
      await _waitIndex(tester, ctx, 'before-update', max: const Duration(minutes: 20));
      final mirror = await _await(tester, LibraryMirror.open(_mirror));
      final started = Completer<bool>();
      final t0 = DateTime.now();
      upd.add(StartLibraryMirrorUpdate(mirror, started: started));
      _note('MIRROR started=${await _await(tester, started.future)}');
      await _waitUntil(tester, () {
        final s = upd.state;
        return !s.isBusy && s.status != LibraryUpdateStatus.checking;
      }, timeout: const Duration(minutes: 40));
      var s = upd.state;
      _note('UPDATE settled ${s.status.name} after ${DateTime.now().difference(t0).inSeconds}s plan=${s.plan}');
      if (s.status == LibraryUpdateStatus.needsRouteChoice) {
        upd.add(const ConfirmHeavyDelta());
      } else if (s.status == LibraryUpdateStatus.needsFullConfirmation) {
        _note('UPDATE wants a full download: stop');
      }
      await _waitUntil(tester, () {
        final s = upd.state;
        return !s.isBusy && s.status != LibraryUpdateStatus.checking;
      }, timeout: const Duration(minutes: 40));
      s = upd.state;
      _note('UPDATE final ${s.status.name} hasUpdate=${s.hasUpdate} changed=${s.changedBookIds.length} fullRefresh=${s.requiresFullIndexRefresh} tags=${s.appliedReleaseTags} unverified=${s.appliedUnverified} err=${s.errorMessage}');
      final ids = s.changedBookIds.toList()..sort();
      _note('UPDATE changedBookIds ${ids.join(',')}');
      await _pumpFor(tester, const Duration(seconds: 10));
      await _waitIndex(tester, ctx, 'after-update');
    }

    // ---------- report ----------
    final lib2 = await _await(tester, DataRepository.instance.library);
    _note('LIBRARY books=${lib2.getAllBooks().length}');
    for (final m in marks) {
      TextBook? book;
      for (final b in lib2.getAllBooks()) {
        if (b is TextBook && b.title == m['title']) book = b;
      }
      if (book == null) {
        _note('BOOK-MISSING ${m['title']}');
        continue;
      }
      final key = personalNotesBookKey(book);
      final stored = await _await(tester, notesRepo.loadStoredNotes(key));
      for (final n in stored) {
        _note('NOTE-STORED $key line=${n.lineNumber} status=${n.status} "${n.contentPlain}"');
      }
      final placed = await _await(tester, notesRepo.loadNotes(key), timeout: const Duration(minutes: 5));
      for (final n in placed) {
        _note('NOTE-PLACED $key line=${n.lineNumber} end=${n.endLineNumber} status=${n.status} anchor="${n.anchorText}" "${n.contentPlain}"');
      }
    }
    final bms = ctx.read<BookmarkBloc>().state;
    for (final b in bms.bookmarks) {
      _note('BOOKMARK "${b.ref}" book="${b.book.title}" index=${b.index}');
    }
    for (final h in ctx.read<HistoryBloc>().state.history) {
      _note('HISTORY "${h.ref}" book="${h.book.title}" index=${h.index}');
    }
    _note('FINAL index=${_diag()} indexing=${ctx.read<IndexingBloc>().state} upd=${upd.state.status.name}');
    await _pumpFor(tester, const Duration(seconds: 3));
    await updLog.cancel();
    final errNow = errFile.existsSync() ? errFile.lengthSync() : 0;
    if (errNow > errStart) {
      final raf = errFile.openSync()..setPositionSync(errStart);
      final added = utf8.decode(raf.readSync(errNow - errStart), allowMalformed: true);
      raf.closeSync();
      _note('ERRORS-ADDED ${errNow - errStart} bytes:\n$added');
    } else {
      _note('ERRORS-ADDED 0');
    }
    _note('DONE');
  });
}
