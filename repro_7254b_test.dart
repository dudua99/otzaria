// Local-only helper for the #7254b real-app repro and render-tree measurement (never committed to the PR).
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_bloc.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_event.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/utils/personal_notes_book_key.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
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

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}


/// Per paragraph: number of characters with a dotted underline (the personal-note mark).
Map<int, int> _dotted(WidgetTester tester) {
  final out = <int, int>{};
  final ps = tester
      .renderObjectList<RenderParagraph>(find.byWidgetPredicate((w) => w is RichText))
      .where((p) => p.attached && p.hasSize)
      .toList();
  for (var i = 0; i < ps.length; i++) {
    var n = 0;
    void visit(InlineSpan s, TextStyle? inh) {
      final st = inh == null ? s.style : inh.merge(s.style);
      if (s is TextSpan) {
        if (s.text != null && st?.decorationStyle == TextDecorationStyle.dotted &&
            (st?.decoration?.contains(TextDecoration.underline) ?? false)) {
          n += s.text!.length;
        }
        for (final c in s.children ?? const <InlineSpan>[]) {
          visit(c, st);
        }
      }
    }
    visit(ps[i].text, null);
    if (n > 0) out[i] = n;
  }
  return out;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('note link repro #7254b', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    _note('phase=$_phase lib=${await AppPaths.getLibraryPath()}');
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final library = await DataRepository.instance.library;
    await _pumpFor(tester, const Duration(seconds: 10));
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1400, 900));
    await windowManager.setPosition(Offset.zero);
    final book = library.getAllBooks().whereType<TextBook>().firstWhere((b) => b.title == 'בראשית');
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    final tab = TextBookTab(book: book, index: 1, commentators: const [], splitedView: false);
    tabs.add(AddTab(tab));
    await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded, timeout: const Duration(minutes: 2));
    await _pumpFor(tester, const Duration(seconds: 6));
    final st = tab.bloc.state as TextBookLoaded;
    final bookId = personalNotesBookKey(book);
    _note('book="${st.book.title}" bookId=$bookId lines=${st.content.length}');
    _note('dotted before notes: ${_dotted(tester)}');
    final notesBloc = tester.element(find.byType(RichText).first).read<PersonalNotesBloc>();
    notesBloc.add(LoadPersonalNotes(bookId));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('existing notes: ${notesBloc.state.locatedNotes.length}');
    String wordOf(int lineIndex, int k) {
      final plain = st.content[lineIndex].replaceAll(RegExp(r'<[^>]*>'), ' ').trim();
      final words = plain.split(RegExp(r'\s+')).where((w) => w.length > 1).toList();
      return words[k.clamp(0, words.length - 1)];
    }
    final cases = <(int, PersonalNoteContentFormat, String, String)>[
      (2, PersonalNoteContentFormat.quillDelta,
        '[{"insert":"ראה "},{"insert":"קישור","attributes":{"link":"otzaria://open/book/${book.id}?index=10"}},{"insert":" המשך\\n"}]',
        'ראה קישור המשך'),
      (3, PersonalNoteContentFormat.quillDelta,
        '[{"insert":"otzaria://open/book/${book.id}?index=10","attributes":{"link":"otzaria://open/book/${book.id}?index=10"}},{"insert":"\\n"}]',
        'otzaria://open/book/${book.id}?index=10'),
      (4, PersonalNoteContentFormat.quillDelta,
        '[{"insert":"קישור","attributes":{"link":"https://otzaria://open/book/${book.id}?index=10"}},{"insert":" אחרי הקישור\\n"}]',
        'קישור אחרי הקישור'),
      (5, PersonalNoteContentFormat.plain,
        'ראה [קישור](otzaria://open/book/${book.id}?index=10) המשך', 'ראה [קישור](otzaria://open/book/${book.id}?index=10) המשך'),
      (6, PersonalNoteContentFormat.plain,
        'otzaria://open/book/${book.id}?index=10', 'otzaria://open/book/${book.id}?index=10'),
    ];
    for (final (line, format, content, plain) in cases) {
      final word = wordOf(line, 2);
      notesBloc.add(AddPersonalNote(bookId: bookId, lineNumber: line + 1, content: content,
          contentPlain: plain, contentFormat: format, selectedText: word));
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('added note line=${line + 1} word="$word" format=$format notes=${notesBloc.state.locatedNotes.length}');
    }
    await _pumpFor(tester, const Duration(seconds: 3));
    for (final n in notesBloc.state.locatedNotes) {
      _note('note line=${n.lineNumber} end=${n.endLineNumber} anchor="${n.anchorText}" start=${n.anchorStart} status=${n.status}');
    }
    final d = _dotted(tester);
    _note('dotted after notes (paragraph index -> chars): $d');
    final ps = tester.renderObjectList<RenderParagraph>(find.byWidgetPredicate((w) => w is RichText)).where((p) => p.attached && p.hasSize).toList();
    for (final e in d.entries) {
      final t = ps[e.key].text.toPlainText();
      _note('  p${e.key} len=${t.length} dotted=${e.value} text="${t.length > 60 ? t.substring(0, 60) : t}"');
    }
    await _shot(tester, 'book_with_notes');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
