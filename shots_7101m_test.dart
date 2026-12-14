// Local-only helper for the #7101m measurements + screenshots (never committed).

import 'dart:io';

import 'package:flutter/material.dart';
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
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:flutter/rendering.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');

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

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  final busy = [
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').contains('אינדוקס'))
        (e.widget as Text).data!,
  ];
  _note('indexing texts: $busy, progress=${find.byType(LinearProgressIndicator).evaluate().length + find.byType(CircularProgressIndicator).evaluate().length}');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(),
      timeout: const Duration(seconds: 90));
}

const _pxPerCm = 96 / 2.54;
final _marks = RegExp('[֑-ֽֿ-ׇ]');

String _catPath(Book b) {
  final parts = <String>[];
  Category? c = b.category;
  var guard = 0;
  while (c != null && guard++ < 20) {
    parts.insert(0, c.title);
    final p = c.parent;
    c = identical(p, c) ? null : p;
  }
  return parts.join('/');
}

List<RenderParagraph> _paragraphs(WidgetTester tester) {
  final out = <RenderParagraph>[];
  void visit(RenderObject o) {
    if (o is RenderParagraph) out.add(o);
    o.visitChildren(visit);
  }

  for (final v in tester.binding.renderViews) {
    visit(v);
  }
  return out;
}

/// Counts characters/words per full rendered line of the visible body paragraphs.
void _measure(WidgetTester tester, String tag) {
  final chars = <int>[];
  final words = <int>[];
  final widths = <int>{};
  var minLeft = 1e9, maxRight = -1e9;
  var paraCount = 0;
  String? sample;
  for (final p in _paragraphs(tester)) {
    if (!p.attached || !p.hasSize) continue;
    final text = p.text.toPlainText(includeSemanticsLabels: false);
    if (text.length < 150) continue;
    final r = p.localToGlobal(Offset.zero) & p.size;
    if (r.top < 120 || r.bottom > 1075 || r.left < 0) continue;
    paraCount++;
    widths.add(p.size.width.round());
    if (r.left < minLeft) minLeft = r.left;
    if (r.right > maxRight) maxRight = r.right;
    final lines = <String>[];
    final centers = <int>{
      for (final box in p.getBoxesForSelection(
        TextSelection(baseOffset: 0, extentOffset: text.length),
      ))
        ((box.top + box.bottom) / 2).round(),
    }.toList()..sort();
    // merge boxes of the same visual line (bidi runs differ by a few px)
    final lineYs = <int>[];
    for (final c in centers) {
      if (lineYs.isEmpty || c - lineYs.last > 6) lineYs.add(c);
    }
    for (final yi in lineYs) {
      final y = yi.toDouble();
      final a = p.getPositionForOffset(Offset(1, y)).offset;
      final b = p.getPositionForOffset(Offset(p.size.width - 1, y)).offset;
      final lo = a < b ? a : b, hi = a < b ? b : a;
      lines.add(text.substring(lo.clamp(0, text.length), hi.clamp(0, text.length)));
    }
    // the last line of a paragraph is usually short: skip it
    for (final l in lines.take(lines.length - 1)) {
      final s = l.replaceAll(_marks, '').replaceAll('￼', '').trim();
      if (s.isEmpty) continue;
      chars.add(s.length);
      words.add(s.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length);
      sample ??= s;
    }
  }
  double avg(List<int> l) =>
      l.isEmpty ? 0 : l.reduce((a, b) => a + b) / l.length;
  _note('MEASURE $tag paragraphs=$paraCount paraWidths=$widths '
      'column=[${minLeft.round()}..${maxRight.round()}] fullLines=${chars.length} '
      'chars/line avg=${avg(chars).toStringAsFixed(1)} '
      'min=${chars.isEmpty ? 0 : chars.reduce((a, b) => a < b ? a : b)} '
      'max=${chars.isEmpty ? 0 : chars.reduce((a, b) => a > b ? a : b)} '
      'words/line avg=${avg(words).toStringAsFixed(1)}');
  if (sample != null) _note('  sample line: $sample');
}

Future<void> _setWidth(WidgetTester tester, BuildContext ctx, double? cm) async {
  ctx.read<SettingsBloc>().add(UpdateTextMaxWidth(cm == null ? 0 : cm * _pxPerCm));
  await _pumpFor(tester, const Duration(seconds: 3));
  _note('width setting ${cm == null ? 'full' : '$cm cm'} -> stored ${ctx.read<SettingsBloc>().state.textMaxWidth.toStringAsFixed(1)} px');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('text width measurements (#7101m)', timeout: Timeout.none, (
    tester,
  ) async {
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
    await Settings.setValue<bool>(SettingsRepository.keyFollowSystemTheme, false);
    final libPath = await AppPaths.getLibraryPath();
    _note('paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final library = await DataRepository.instance.library;
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('nav labels: ${[for (final l in ['ספרייה', 'Library', 'חיפוש', 'הגדרות', 'Settings']) if (find.text(l).evaluate().isNotEmpty) l]}');
    final s = ctx.read<SettingsBloc>().state;
    _note('font=${s.fontFamily} size=${s.fontSize} bold=${s.fontBold} '
        'storedWidth=${s.textMaxWidth.toStringAsFixed(1)} DPR=${tester.view.devicePixelRatio}');
    await windowManager.setSize(const Size(1920, 1080));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    final books = library.getAllBooks().whereType<TextBook>().toList();
    TextBook pick(String title, String cat) {
      final c = books.where((b) => b.title == title).toList();
      _note('candidates "$title": ${[for (final b in c) _catPath(b)]}');
      return c.firstWhere((b) => _catPath(b).contains(cat), orElse: () => c.first);
    }

    final targets = <(TextBook, int, String)>[
      (pick('ברכות', 'בבלי'), 12, 'bavli'),
      (pick('משנה ברכות', 'משנה'), 12, 'mishna'),
      (pick('טור', 'טור'), 40, 'tur'),
    ];
    final stops = <double?>[15, 18, 20, 22, 25, 30, null];
    for (final (book, index, tag) in targets) {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      final tab = TextBookTab(
        book: book,
        index: index,
        commentators: const [],
        splitedView: false,
        showPageShapeView: false,
      );
      tabs.add(AddTab(tab));
      await _pumpFor(tester, const Duration(seconds: 3));
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 10));
      final st = tab.bloc.state;
      if (st is TextBookLoaded) {
        _note('$tag book "${book.title}" (${_catPath(book)}) lines=${st.content.length} '
            'showSplitView=${st.showSplitView} commentators=${st.activeCommentators.length}');
      } else {
        _note('$tag book "${book.title}" state=${st.runtimeType}');
      }
      for (final cm in stops) {
        await _setWidth(tester, ctx, cm);
        _measure(tester, '$tag ${cm == null ? 'full' : '${cm.round()}cm'} @1920');
        if (tag == 'bavli' && (cm == 20 || cm == 25 || cm == 30)) {
          await _shot(tester, 'width_${cm!.round()}cm');
        }
      }
      // "full" at 1366x768
      await windowManager.setSize(const Size(1366, 768));
      await windowManager.setPosition(Offset.zero);
      await _pumpFor(tester, const Duration(seconds: 3));
      await _setWidth(tester, ctx, null);
      _measure(tester, '$tag full @1366');
      await _setWidth(tester, ctx, 30);
      _measure(tester, '$tag 30cm @1366');
      await windowManager.setSize(const Size(1920, 1080));
      await windowManager.setPosition(Offset.zero);
      await _pumpFor(tester, const Duration(seconds: 3));
    }
    await _setWidth(tester, ctx, 30);
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
