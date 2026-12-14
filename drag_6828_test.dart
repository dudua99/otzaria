// Local-only measurement for #6828 (never committed).
// Real app on Linux/Xvfb: real X mouse drags (xdotool) ending around "word,"
// and the copied text per end-x. Run with -d linux.

import 'dart:io';

import 'package:flutter/gestures.dart';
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
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/text_book/view/tabbed_commentary_panel.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/text_display/models/text_display_profile.dart';
import 'package:otzaria/text_display/models/text_display_slot.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _line = int.fromEnvironment('START_LINE', defaultValue: 40);
const _dryRun = bool.fromEnvironment('DRY');
const _spans = bool.fromEnvironment('SPANS');
const _probe = bool.fromEnvironment('PROBE');
var _copyMode = 'tester';

void _note(String s) {
  // ignore: avoid_print
  print('[DRAG] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 30));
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

late String _wid;

Future<String> _x(WidgetTester tester, List<String> args) async {
  final f = Process.run('xdotool', args);
  var done = false;
  late ProcessResult r;
  f.then((v) {
    r = v;
    done = true;
  });
  while (!done) {
    await tester.pump(const Duration(milliseconds: 10));
  }
  return (r.stdout as String).trim();
}

Future<String> _clip(WidgetTester tester) async {
  final f = Process.run('xclip', ['-o', '-selection', 'clipboard']);
  var done = false;
  late ProcessResult r;
  f.then((v) {
    r = v;
    done = true;
  });
  while (!done) {
    await tester.pump(const Duration(milliseconds: 10));
  }
  return r.stdout as String;
}

/// Window-relative offset of the Flutter view (calibrated).
Offset _origin = Offset.zero;

Future<void> _move(WidgetTester tester, double x, double y) async {
  final p = Offset(x, y) - _origin;
  await _x(tester, [
    'mousemove',
    '--window',
    _wid,
    '${p.dx.round()}',
    '${p.dy.round()}',
  ]);
}

/// Real X drag from [from] to [to] (global logical == physical, DPR 1),
/// then Ctrl+C; returns the clipboard.
Future<String> _drag(WidgetTester tester, Offset from, Offset to) async {
  // A click in an empty spot first, to clear an old selection.
  await Clipboard.setData(const ClipboardData(text: 'SENTINEL'));
  // A click elsewhere-free pause, so the next press is never a double click.
  await _move(tester, from.dx, from.dy);
  await _pumpFor(tester, const Duration(milliseconds: 650));
  await _x(tester, ['mousedown', '1']);
  await _pumpFor(tester, const Duration(milliseconds: 60));
  for (var i = 1; i <= 4; i++) {
    final t = i / 4;
    await _move(
      tester,
      from.dx + (to.dx - from.dx) * t,
      from.dy + (to.dy - from.dy) * t,
    );
    await _pumpFor(tester, const Duration(milliseconds: 40));
  }
  await _pumpFor(tester, const Duration(milliseconds: 80));
  await _x(tester, ['mouseup', '1']);
  await _pumpFor(tester, const Duration(milliseconds: 120));
  if (_copyMode == 'x') {
    await _x(tester, ['key', 'ctrl+c']);
  } else {
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyC);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
  }
  await _pumpFor(tester, const Duration(milliseconds: 250));
  final d = await Clipboard.getData(Clipboard.kTextPlain);
  final t = d?.text ?? '';
  return t == 'SENTINEL' ? '' : t;
}

class _Hit {
  _Hit(this.p, this.word, this.offset, this.pane);
  final RenderParagraph p;
  final String word;
  final int offset; // index of the comma in p.text plain
  final String pane;
}

final _wordComma = RegExp(r'([א-ת][א-ת֑-ׇ"״׳]{2,}),');

List<RenderParagraph> _paragraphs() {
  final out = <RenderParagraph>[];
  void visit(RenderObject o) {
    if (o is RenderParagraph && o.attached && o.hasSize && o.size.isFinite) out.add(o);
    o.visitChildren(visit);
  }

  for (final v in RendererBinding.instance.renderViews) {
    visit(v);
  }
  return out;
}

Rect? _rectOf(Finder f) {
  final els = f.evaluate().toList();
  if (els.isEmpty) return null;
  final ro = els.first.renderObject;
  if (ro is! RenderBox || !ro.hasSize) return null;
  return ro.localToGlobal(Offset.zero) & ro.size;
}

List<_Hit> _findHits(Rect paneRect, String pane, Rect area) {
  final hits = <_Hit>[];
  for (final ro in _paragraphs()) {
    final text = ro.text.toPlainText(includeSemanticsLabels: false);
    for (final m in _wordComma.allMatches(text)) {
      final comma = m.end - 1;
      final boxes = ro.getBoxesForSelection(
        TextSelection(baseOffset: m.start, extentOffset: m.end),
      );
      if (boxes.length != 1) continue; // word + comma on one visual line
      final g = ro.localToGlobal(Offset.zero);
      if (!g.isFinite) continue;
      final r = boxes.single.toRect().shift(g);
      if (!area.contains(r.topLeft) || !area.contains(r.bottomRight)) continue;
      if (!paneRect.contains(r.center)) continue;
      hits.add(_Hit(ro, m.group(1)!, comma, pane));
    }
  }
  return hits;
}

Rect _box(RenderParagraph p, int start, int end) {
  final b = p.getBoxesForSelection(
    TextSelection(baseOffset: start, extentOffset: end),
  );
  return b.first.toRect().shift(p.localToGlobal(Offset.zero));
}

Future<void> _measure(WidgetTester tester, _Hit h, String situation) async {
  final text = h.p.text.toPlainText(includeSemanticsLabels: false);
  final wordStart = h.offset - h.word.length;
  bool mark(int i) {
    final c = text.codeUnitAt(i);
    return c >= 0x0591 && c <= 0x05C7 && c != 0x05BE && c != 0x05C0 && c != 0x05C3 && c != 0x05C6;
  }
  var firstEnd = wordStart + 1;
  while (firstEnd < h.offset && mark(firstEnd)) {
    firstEnd++;
  }
  var lastStart = h.offset - 1;
  while (lastStart > wordStart && mark(lastStart)) {
    lastStart--;
  }
  final first = _box(h.p, wordStart, firstEnd);
  final last = _box(h.p, lastStart, h.offset);
  final comma = _box(h.p, h.offset, h.offset + 1);
  final next = h.offset + 1 < text.length
      ? _box(h.p, h.offset + 1, h.offset + 2)
      : null;
  final y = (comma.top + comma.bottom) / 2;
  final dir = h.p.textDirection;
  _note(
    '$situation pane=${h.pane} word="${h.word}" dir=$dir '
    'first=${first.left.toStringAsFixed(1)}..${first.right.toStringAsFixed(1)} '
    'last=${last.left.toStringAsFixed(1)}..${last.right.toStringAsFixed(1)} '
    'comma=${comma.left.toStringAsFixed(1)}..${comma.right.toStringAsFixed(1)} '
    'next=${next == null ? '-' : '${next.left.toStringAsFixed(1)}..${next.right.toStringAsFixed(1)} "${text[h.offset + 1]}"'} '
    'y=${y.toStringAsFixed(1)}',
  );
  // RTL: start at the right edge of the first letter, end sweeping leftwards.
  final rtl = dir == TextDirection.rtl;
  final startX = rtl ? first.right - 1 : first.left + 1;
  final a = rtl ? comma.left - 3 : last.left - 3;
  final b = rtl ? last.right + 3 : comma.right + 3;
  final rows = <String>[];
  int? wordOnlyMin, wordOnlyMax;
  for (var x = a.floorToDouble(); x <= b.ceilToDouble(); x += 1) {
    final copied = await _drag(tester, Offset(startX, y), Offset(x, y));
    final c = copied.replaceAll('\n', '⏎');
    String kind;
    if (c.endsWith('${h.word},') || c.contains('${h.word},')) {
      kind = 'WITH_COMMA';
    } else if (c.endsWith(h.word)) {
      kind = 'WORD';
      wordOnlyMin = wordOnlyMin == null || x < wordOnlyMin ? x.round() : wordOnlyMin;
      wordOnlyMax = wordOnlyMax == null || x > wordOnlyMax ? x.round() : wordOnlyMax;
    } else if (h.word.startsWith(c) && c.length < h.word.length && c.length >= h.word.length - 3 &&
        !RegExp(r'[\u05D0-\u05EA]').hasMatch(h.word.substring(c.length))) {
      kind = 'CUT_MARKS';
    } else if (c.isEmpty) {
      kind = 'EMPTY';
    } else {
      kind = 'OTHER';
    }
    rows.add('${x.round()}:$kind${kind == 'OTHER' ? '("${c.length > 40 ? c.substring(c.length - 40) : c}")' : ''}');
  }
  _note('$situation pane=${h.pane} word="${h.word}" sweep ${rows.join(' ')}');
  _note(
    'RESULT $situation pane=${h.pane} word="${h.word}" '
    'wordOnlyRange=${wordOnlyMin == null ? 'NONE' : '$wordOnlyMin..$wordOnlyMax (${wordOnlyMax! - wordOnlyMin + 1}px)'} '
    'letter=${last.width.toStringAsFixed(1)}px comma=${comma.width.toStringAsFixed(1)}px',
  );
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('drag before comma (#6828)', timeout: Timeout.none, (
    tester,
  ) async {
   try {
    binding.shouldPropagateDevicePointerEvents = true;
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
    _note('paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final library = await DataRepository.instance.library;
    await _pumpFor(tester, const Duration(seconds: 8));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    tabs.add(CloseAllTabs());
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'window=${await windowManager.getSize()} dpr=${tester.view.devicePixelRatio} '
      'view=${tester.view.physicalSize}',
    );

    _wid = await _x(tester, ['search', '--onlyvisible', '--name', 'אוצריא|Otzaria|otzaria']);
    _wid = _wid.split('\n').last;
    _note('wid=$_wid geom=${await _x(tester, ['getwindowgeometry', _wid])}');

    // Calibrate X window coordinates -> Flutter global coordinates.
    Offset? seen;
    void route(PointerEvent e) {
      if (e is PointerHoverEvent || e is PointerMoveEvent) seen = e.position;
    }

    GestureBinding.instance.pointerRouter.addGlobalRoute(route);
    await _x(tester, ['mousemove', '--window', _wid, '600', '400']);
    await _pumpFor(tester, const Duration(milliseconds: 500));
    await _x(tester, ['mousemove', '--window', _wid, '640', '420']);
    await _pumpFor(tester, const Duration(milliseconds: 500));
    GestureBinding.instance.pointerRouter.removeGlobalRoute(route);
    _note('calibration xdotool(640,420) -> flutter $seen');
    if (seen == null) {
      _note('ABORT: device pointer events do not reach the app');
      exit(4);
    }
    _origin = seen! - const Offset(640, 420);

    final books = library.getAllBooks().whereType<TextBook>().toList();
    final nidda = books.where((b) => b.title == 'נדה').toList();
    for (final b in nidda) {
      _note('candidate נדה: cats=${b.heCategories} topics=${b.topics}');
    }
    final book = nidda.firstWhere(
      (b) => (b.heCategories ?? '').contains('בבלי') ||
          b.topics.contains('בבלי'),
      orElse: () => nidda.first,
    );
    _note('book נדה cats=${book.heCategories}');
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    final tab = TextBookTab(book: book, index: _line, splitedView: true, commentaryPaneOpen: true);
    tabs.add(AddTab(tab));
    await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded);
    await _pumpFor(tester, const Duration(seconds: 8));
    var st = tab.bloc.state as TextBookLoaded;
    _note(
      'loaded lines=${st.content.length} split=${st.showSplitView} '
      'commentators=${st.activeCommentators.length} font=${st.fontSize}',
    );

    final viewSize = tester.view.physicalSize / tester.view.devicePixelRatio;
    final area = Rect.fromLTWH(20, 140, viewSize.width - 40, viewSize.height - 200);

    Future<void> runSituation(String situation) async {
      final mainRect = _rectOf(find.byType(CombinedView, skipOffstage: false));
      final commRect = _rectOf(find.byType(TabbedCommentaryPanel, skipOffstage: false));
      _note('$situation mainRect=$mainRect commRect=$commRect paragraphs=${_paragraphs().length}');
      final mainHits = mainRect == null ? <_Hit>[] : _findHits(mainRect, 'main', area);
      final commHits = commRect == null ? <_Hit>[] : _findHits(commRect, 'commentator', area);
      _note('$situation hits main=${mainHits.length} commentator=${commHits.length}');
      if (_spans) {
        for (final h in mainHits.take(5)) {
          final ws = h.offset - h.word.length;
          final parts = <String>[];
          var pos = 0;
          h.p.text.visitChildren((span) {
            if (span is TextSpan && span.text != null) {
              final t = span.text!;
              final a = pos, b = pos + t.length;
              pos = b;
              if (b > ws && a <= h.offset) {
                parts.add('[${a}-$b "${t.substring((ws - a).clamp(0, t.length), (h.offset + 1 - a).clamp(0, t.length))}" color=${span.style?.color?.toARGB32().toRadixString(16)} font=${span.style?.fontFamily} w=${span.style?.fontWeight} bg=${span.style?.backgroundColor != null}]');
              }
            } else if (span is PlaceholderSpan) {
              pos += 1;
            }
            return true;
          });
          final cps = h.word.runes.map((r) => r.toRadixString(16)).join(' ');
          _note('SPANS word="${h.word}" cps=[$cps] wordStart=$ws comma=${h.offset} parts=${parts.join(' ')}');
          final c = _box(h.p, h.offset, h.offset + 1);
          final y = (c.top + c.bottom) / 2;
          final origin = h.p.localToGlobal(Offset.zero);
          final row = <String>[];
          for (var x = c.left.floor() - 2; x <= c.left + 22; x++) {
            final tp = h.p.getPositionForOffset(Offset(x - origin.dx, y - origin.dy));
            row.add('$x:${tp.offset - ws}${tp.affinity == TextAffinity.upstream ? 'u' : ''}');
          }
          _note('POS word="${h.word}" (offset-from-wordStart; word len=${h.word.length}) ${row.join(' ')}');
        }
        return;
      }
      if (_dryRun) return;
      if (_probe) {
        final h = mainHits.first;
        final t = h.p.text.toPlainText(includeSemanticsLabels: false);
        final ws = h.offset - h.word.length;
        final f = _box(h.p, ws, ws + 2);
        final c = _box(h.p, h.offset, h.offset + 1);
        final y = (c.top + c.bottom) / 2;
        for (final mode in ['x', 'tester']) {
          _copyMode = mode;
          final r = await _drag(tester, Offset(f.right - 1, y), Offset(c.left - 30, y));
          _note('PROBE mode=$mode copied="$r" (${t.length})');
        }
        return;
      }
      for (final h in [...mainHits.take(5), ...commHits.take(2)]) {
        await _measure(tester, h, situation);
      }
    }

    await runSituation('plain');
    if (const bool.fromEnvironment('PLAIN_ONLY')) {
      _note('finished');
      exit(0);
    }

    // Reporter situation: in-book search active (exact, partial word highlight).
    final probe = _findHits(_rectOf(find.byType(CombinedView, skipOffstage: false)) ?? Rect.zero, 'main', area);
    if (probe.isNotEmpty) {
      final w = probe.first.word;
      // A word on the same line as the hit, but not the hit itself.
      final lineText = probe.first.p.text.toPlainText(includeSemanticsLabels: false);
      String bare(String x) => x.replaceAll(RegExp(r'[\u0591-\u05C7]'), '').replaceAll(RegExp(r'[^\u05D0-\u05EA]'), '');
      final wb = bare(w);
      final other = lineText
          .split(RegExp(r'\s+'))
          .map(bare)
          .firstWhere((x) => x.length >= 3 && x != wb, orElse: () => wb);
      for (final (label, query) in [('search_other', other), ('search_word', wb)]) {
        tab.bloc.add(UpdateSearchText(
          query,
          searchMode: SearchMode.exact,
          searchWholeWord: false,
        ));
        await _pumpFor(tester, const Duration(seconds: 4));
        st = tab.bloc.state as TextBookLoaded;
        _note('$label query="$query" searchText="${st.searchText}" wholeWord=${st.searchWholeWord}');
        await runSituation(label);
      }
      tab.bloc.add(const UpdateSearchText(''));
      await _pumpFor(tester, const Duration(seconds: 3));
    }
    tab.bloc.add(const ApplyDisplayPatch(
      target: TextTarget.body,
      patch: TextDisplayPatch(nikud: MarkVisibility.hide),
    ));
    await _pumpFor(tester, const Duration(seconds: 4));
    await runSituation('no_nikud');
    _note('finished');
    exit(0);
   } catch (e, st) {
    _note('FAILED $e\n$st');
    exit(1);
   }
  });
}
