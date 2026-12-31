// מדידה זמנית (winsem30, לא ל-PR; מבוסס על winreader30): ביקורת נגישות של האפליקציה המלאה
// ב-Windows האמיתי. הבדיקה עוברת בין מסכים; בכל שלב היא מבקשת מסקריפט
// UI Automation חיצוני (tool/winreader30_uia_dump.ps1) לרשום את העץ כפי
// ש-Narrator רואה אותו, ולשלוח מקשים אמיתיים ולרשום את המיקוד.
// הרצה: powershell -File tool/winreader30_uia_dump.ps1 (ברקע), ואז
// flutter test integration_test/winreader30_uia_audit_test.dart -d windows
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:path/path.dart' as p;

import 'support/perf_fixture.dart';

final _io = Directory(r'C:\ws30');
var _seq = 0;

// ignore: avoid_print
void _log(String line) => print('WS30 $line');

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 50));
    await Future<void>.delayed(const Duration(milliseconds: 50));
  }
}

Future<bool> _waitUntil(
  WidgetTester tester,
  bool Function() condition,
  Duration timeout,
) async {
  final end = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(end)) {
    try {
      if (condition()) return true;
    } catch (_) {}
    await tester.pump(const Duration(milliseconds: 100));
    await Future<void>.delayed(const Duration(milliseconds: 100));
  }
  return false;
}

String _semanticsDump(WidgetTester tester) {
  final out = StringBuffer();
  var count = 0;
  for (final view in tester.binding.renderViews) {
    final root = view.owner?.semanticsOwner?.rootSemanticsNode;
    if (root == null) continue;
    void walk(SemanticsNode node, int depth) {
      count++;
      final d = node.getSemanticsData();
      final flags = <String>[
        for (final f in SemanticsFlag.values)
          if (d.hasFlag(f)) f.name,
      ];
      final actions = <String>[
        for (final a in SemanticsAction.values)
          if (d.hasAction(a)) a.name,
      ];
      final custom = d.customSemanticsActionIds?.length ?? 0;
      String clip(String s) =>
          (s.length > 80 ? '${s.substring(0, 80)}…' : s).replaceAll('\n', ' ');
      if (depth < 60) {
        out.writeln(
          [
            depth,
            node.id,
            clip(d.label),
            clip(d.value),
            clip(d.hint),
            clip(d.tooltip),
            flags.join(','),
            actions.join(','),
            custom,
            d.headingLevel,
            node.rect.size.width.toStringAsFixed(0),
            node.rect.size.height.toStringAsFixed(0),
          ].join('\t'),
        );
      }
      node.visitChildren((c) {
        walk(c, depth + 1);
        return true;
      });
    }

    walk(root, 0);
  }
  return 'nodes=$count\n$out';
}

/// בקשה לסקריפט ה-UIA: רישום העץ ואז פעולות מקלדת. מחכה לאישור.
Future<void> _stage(
  WidgetTester tester,
  String name, {
  List<String> keys = const [],
  bool dart = true,
}) async {
  _seq++;
  final seq = _seq;
  await _pumpFor(tester, const Duration(seconds: 2));
  if (dart) {
    try {
      File(
        p.join(_io.path, 'dart-$seq-$name.tsv'),
      ).writeAsStringSync(_semanticsDump(tester));
    } catch (e) {
      _log('dart dump failed $name: $e');
    }
  }
  final ack = File(p.join(_io.path, 'ack-$seq.txt'));
  File(p.join(_io.path, 'req.tmp')).writeAsStringSync(
    jsonEncode({'seq': seq, 'stage': name, 'pid': pid, 'keys': keys}),
  );
  File(
    p.join(_io.path, 'req.tmp'),
  ).renameSync(p.join(_io.path, 'req-$seq.json'));
  final sw = Stopwatch()..start();
  final ok = await _waitUntil(
    tester,
    ack.existsSync,
    const Duration(minutes: 4),
  );
  _log(
    'stage $seq $name ack=$ok ${sw.elapsedMilliseconds}ms '
    'semanticsEnabled=${tester.binding.semanticsEnabled}',
  );
  // אחרי פעולות מקלדת: גם עץ ה-Dart של המיקוד.
  final focus = FocusManager.instance.primaryFocus;
  File(p.join(_io.path, 'dartfocus-$seq-$name.txt')).writeAsStringSync(
    'primaryFocus=${focus?.debugLabel} ${focus?.context?.widget.runtimeType}\n',
  );
}

Future<void> _safe(String name, Future<void> Function() body) async {
  try {
    await body();
  } catch (e, st) {
    _log('STAGE ERROR $name: $e\n$st');
    File(
      p.join(_io.path, 'error-$name.txt'),
    ).writeAsStringSync('$e\n$st');
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('winsem30 msaa', timeout: Timeout.none, (tester) async {
    _io.createSync(recursive: true);
    final root = Directory.systemTemp.createTempSync('ws30fx');
    final fixture = PerfFixture(Directory(p.join(root.path, 'fx')));
    await fixture.prepare(preparationOnly: true);
    _log('fixture ready ${fixture.root.path}');

    app.main(const <String>[]);
    final up = await _waitUntil(
      tester,
      () => find.byType(App).evaluate().isNotEmpty,
      const Duration(minutes: 3),
    );
    _log('app up=$up');
    await _pumpFor(tester, const Duration(seconds: 15));
    final ctx = tester.element(find.byType(App));
    final tabsBloc = ctx.read<TabsBloc>();
    final nav = ctx.read<NavigationBloc>();
    final library = await DataRepository.instance.library;
    final books = library.getAllBooks().whereType<TextBook>().toList();
    _log('books=${books.map((b) => b.title).join('|')}');
    // בלי ensureSemantics: שאילתת MSAA הראשונה מדליקה את הסמנטיקה במנוע,
    // והמנוע מקבל את העץ המלא (אחרת הגשר שלו ריק).

    await _safe('home', () async {
      await _stage(tester, 'home');
    });

    await _safe('settings', () async {
      nav.add(const NavigateToScreen(Screen.settings));
      await _pumpFor(tester, const Duration(seconds: 3));
      await _stage(tester, 'settings');
      nav.add(const NavigateToScreen(Screen.reading));
    });

    final medium = books.where((b) => b.title == 'מדידה בינונית').firstOrNull;
    if (medium != null) {
      for (final split in [false, true]) {
        await _safe('reader-split$split', () async {
          tabsBloc.add(CloseAllTabs());
          nav.add(const NavigateToScreen(Screen.reading));
          final tab = TextBookTab(
            book: medium,
            index: 40,
            commentators: const [],
            splitedView: split,
            showPageShapeView: false,
          );
          tabsBloc.add(AddTab(tab));
          await _waitUntil(
            tester,
            () => tab.bloc.state is TextBookLoaded,
            const Duration(seconds: 90),
          );
          await _pumpFor(tester, const Duration(seconds: 3));
          await _stage(tester, 'reader-split$split');
        });
      }
    } else {
      _log('medium book missing');
    }

    await _safe('pdf', () async {
      tabsBloc.add(CloseAllTabs());
      final tab = PdfBookTab(
        book: PdfBook(title: perfPdfTitle, path: fixture.pdfPath),
        pageNumber: 1,
      );
      tabsBloc.add(AddTab(tab));
      await _pumpFor(tester, const Duration(seconds: 10));
      await _stage(tester, 'pdf');
    });

    File(p.join(_io.path, 'req-done.json')).writeAsStringSync('{}');
    _log('done');
  });
}
