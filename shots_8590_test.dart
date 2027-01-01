// Local-only helper for the #8590 screenshots (never committed).
// Real app (Linux, Xvfb). Opens each dialog through the same public function
// the app uses, at text scale 1.0 and 1.3, and logs for every label of every
// AppSegmentedControl whether a word broke between lines or the text was cut.
// Run: flutter test integration_test/shots_8590_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=before|after

import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/app_report/services/unclean_exit_detector.dart';
import 'package:otzaria/app_report/view/crash_prompt_dialog.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/ui_snack.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/indexing/bloc/indexing_event.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/personal_notes/widgets/personal_note_link_dialog.dart';
import 'package:otzaria/reports/view_scope.dart';
import 'package:otzaria/settings/dialogs/books_list_dialog.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/text_book/view/error_report_dialog.dart';
import 'package:otzaria/text_book/view/text_correction_editor.dart';
import 'package:otzaria/tools/tikkun_korim/export/tikkun_export_dialog.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/controls/segmented_control.dart';
import 'package:otzaria/widgets/dialogs/dialog_teardown.dart';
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

Future<void> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 200));
  }
}

bool _isSpace(int c) =>
    c == 0x20 || c == 0xa0 || c == 0x0a || c == 0x200f || c == 0x200e;

/// For every label of every AppSegmentedControl on screen: lines, a word split
/// across lines, cut by maxLines.
int _analyze(String name) {
  var broken = 0;
  final controls = find.byWidgetPredicate((w) => w is AppSegmentedControl);
  var ci = 0;
  for (final c in controls.evaluate()) {
    final box = c.renderObject as RenderBox?;
    final size = box?.size;
    final paras = find
        .descendant(
          of: find.byElementPredicate((e) => e == c),
          matching: find.byType(RichText),
        )
        .evaluate();
    final parts = <String>[];
    for (final e in paras) {
      final p = e.renderObject as RenderParagraph?;
      if (p == null || !p.attached || !p.hasSize) continue;
      final text = p.text.toPlainText();
      if (text.trim().isEmpty) continue;
      // A new line starts where the top of a glyph box jumps by more than half
      // a line; a word is split when that happens between two non-space
      // characters. (Glyphs of fallback fonts, e.g. the gershayim, differ by a
      // few pixels only.)
      var rows = 1;
      var split = false;
      double? rowTop;
      for (var i = 0; i < text.length; i++) {
        final boxes = p.getBoxesForSelection(
          TextSelection(baseOffset: i, extentOffset: i + 1),
        );
        if (boxes.isEmpty) continue;
        final b = boxes.first;
        final h = b.bottom - b.top;
        if (rowTop == null) {
          rowTop = b.top;
          continue;
        }
        if (b.top - rowTop > h / 2) {
          rows++;
          rowTop = b.top;
          if (!_isSpace(text.codeUnitAt(i)) &&
              !_isSpace(text.codeUnitAt(i - 1))) {
            split = true;
          }
        }
      }
      final cut = p.didExceedMaxLines;
      if (split || cut) broken++;
      parts.add(
        '"$text" lines=$rows w=${p.size.width.toStringAsFixed(0)}'
        '${split ? ' WORD-SPLIT' : ''}${cut ? ' CUT' : ''}',
      );
    }
    _note(
      '  $name control#$ci size=${size?.width.toStringAsFixed(0)}x${size?.height.toStringAsFixed(0)}: ${parts.join(' | ')}',
    );
    ci++;
  }
  _note('  $name controls=$ci broken_labels=$broken');
  return broken;
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  final size = await windowManager.getSize();
  final mq = MediaQuery.of(tester.element(find.byType(App)));
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'textScale=${(mq.textScaler.scale(10) / 10).toStringAsFixed(2)} '
    'dialogs=${find.byType(Dialog).evaluate().length} '
    'indexing=${find.textContaining('אינדוקס').evaluate().length} '
    'progress=${find.byType(LinearProgressIndicator).evaluate().length + find.byType(CircularProgressIndicator).evaluate().length} '
    'snackbars=${find.byType(SnackBar).evaluate().length}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

Future<void> _closeDialog(WidgetTester tester) async {
  navigatorKey.currentState!.pop();
  await _pumpFor(tester, const Duration(seconds: 1));
  _note('  closed, dialogs left=${find.byType(Dialog).evaluate().length}');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('shots8590 $_phase', timeout: Timeout.none, (tester) async {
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
    final libPath = await AppPaths.getLibraryPath();
    _note('phase=$_phase lib=$libPath');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    await _pumpFor(tester, const Duration(seconds: 8));
    ctx.read<IndexingBloc>().add(CancelIndexing());
    await _pumpFor(tester, const Duration(seconds: 3));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    ctx.read<TabsBloc>().add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 1));
    _note(
      'rail ${[
        for (final l in ['ספרייה', 'חיפוש', 'הגדרות', 'Library', 'Settings']) '$l=${find.text(l).evaluate().length}',
      ]}',
    );
    final library = await DataRepository.instance.library;
    final books = [
      for (final b in library.getAllBooks())
        if (b.listing.isListed) b,
    ];
    _note('listed books=${books.length}');

    const candidate = CrashCandidate(
      previousSession: null,
      entries: [],
      signature: null,
      hasStartupStall: false,
      hasMinidump: true,
    );
    const line =
        '<b>בראשית</b> ברא אלהים את השמים ואת הארץ. והארץ היתה תהו ובהו וחשך על פני תהום ורוח אלהים מרחפת על פני המים.';

    for (final win in const [Size(1280, 800), Size(800, 700)])
      for (final scale in [1.0, 1.3]) {
        await windowManager.setSize(win);
        await windowManager.setPosition(Offset.zero);
        binding.platformDispatcher.textScaleFactorTestValue = scale;
        await _pumpFor(tester, const Duration(seconds: 1));
        final s = 'w${win.width.round()}_x${scale.toStringAsFixed(1)}';
        final nav = navigatorKey.currentContext!;

        unawaited(showCrashPromptOnNavigator(candidate));
        await _pumpFor(tester, const Duration(seconds: 3));
        _note(
          'crash $s title=${find.text(CrashPromptDialog.title).evaluate().length}',
        );
        _analyze('crash_$s');
        await _shot(tester, 'crash_$s');
        await _closeDialog(tester);

        unawaited(
          showDialogUntilTornDown<PersonalNoteLinkTarget>(
            context: nav,
            builder: (_) =>
                const PersonalNoteLinkDialog(bookId: 'shots-book', notes: []),
          ),
        );
        await _pumpFor(tester, const Duration(seconds: 2));
        _analyze('notelink_$s');
        await _shot(tester, 'notelink_$s');
        await _closeDialog(tester);

        unawaited(
          showTikkunExportDialog(
            context: nav,
            columnCount: 245,
            currentColumn: 3,
            verseDomain: const {1: 31, 2: 25, 3: 24, 4: 26, 5: 32, 6: 22},
            parashaName: 'בראשית',
            parashaRange: (from: 0, to: 9),
            isTorah: true,
          ),
        );
        await _pumpFor(tester, const Duration(seconds: 2));
        _analyze('tikkun_pages_$s');
        await _shot(tester, 'tikkun_pages_$s');
        final flow = find.text('זרימה רציפה');
        _note('  flow label=${flow.evaluate().length}');
        if (flow.evaluate().isNotEmpty) {
          await tester.tap(flow.first);
          await _pumpFor(tester, const Duration(seconds: 1));
        }
        _analyze('tikkun_flow_$s');
        await _shot(tester, 'tikkun_flow_$s');
        await _closeDialog(tester);

        unawaited(showBooksListDialog(context: nav, books: books));
        await _pumpFor(tester, const Duration(seconds: 3));
        _analyze('bookslist_$s');
        await _shot(tester, 'bookslist_$s');
        await _closeDialog(tester);

        unawaited(
          showDialogUntilTornDown<ReportDialogResult>(
            context: nav,
            builder: reportDialogBuilder(
              nav,
              (_) => TabbedReportDialog(
                selectedText: 'ברא אלהים',
                fontSize: 20,
                bookTitle: 'בראשית',
                currentLineNumber: 1,
                directReportTargetLabel: 'אוצריא',
                correctionTemplate: buildCorrectionTemplate(line, 'ברא אלהים'),
              ),
            ),
          ),
        );
        await _pumpFor(tester, const Duration(seconds: 3));
        _note(
          '  correction editor=${find.byType(TextCorrectionEditor).evaluate().length}',
        );
        _analyze('correction_$s');
        await _shot(tester, 'correction_$s');
        await _closeDialog(tester);
      }
    binding.platformDispatcher.clearTextScaleFactorTestValue();
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
