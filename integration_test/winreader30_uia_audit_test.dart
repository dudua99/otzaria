// מדידה זמנית (winreader30, לא ל-PR): ביקורת נגישות של האפליקציה המלאה
// ב-Windows האמיתי. הבדיקה עוברת בין מסכים; בכל שלב היא מבקשת מסקריפט
// UI Automation חיצוני (tool/winreader30_uia_dump.ps1) לרשום את העץ כפי
// ש-Narrator רואה אותו, ולשלוח מקשים אמיתיים ולרשום את המיקוד.
// הרצה: powershell -File tool/winreader30_uia_dump.ps1 (ברקע), ואז
// flutter test integration_test/winreader30_uia_audit_test.dart -d windows
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/ui_snack.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/navigation/side_panels/side_panels_controller.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/widgets/dialogs/input_dialog.dart';
import 'package:path/path.dart' as p;

import 'support/perf_fixture.dart';

final _io = Directory(r'C:\wr30');
var _seq = 0;

// ignore: avoid_print
void _log(String line) => print('WR30 $line');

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

  testWidgets('winreader30 uia audit', timeout: Timeout.none, (tester) async {
    _io.createSync(recursive: true);
    final root = Directory.systemTemp.createTempSync('wr30fx');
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
    final view = tester.view;
    _log(
      'view ${view.physicalSize} dpr=${view.devicePixelRatio} '
      'semanticsEnabled(before any UIA)=${binding.semanticsEnabled}',
    );

    // 1. בלי ensureSemantics: האם שאילתת UIA מדליקה את הסמנטיקה לבד?
    await _safe('startup', () async {
      await _stage(tester, 'startup', keys: ['tab:25'], dart: false);
      File(p.join(_io.path, 'semantics-on-demand.txt')).writeAsStringSync(
        'semanticsEnabled after first UIA dump: ${binding.semanticsEnabled}\n',
      );
    });
    final handle = tester.ensureSemantics();

    await _safe('home', () async {
      await _stage(tester, 'home', keys: ['tab:25', 'shifttab:3']);
    });

    await _safe('library', () async {
      SidePanelsController.current.open(SidePanel.library);
      await _stage(tester, 'library', keys: ['tab:12', 'down:6', 'right:1']);
    });

    await _safe('findref', () async {
      SidePanelsController.current.open(SidePanel.findRef);
      await _stage(tester, 'findref', keys: ['caret', 'type:abc', 'caret']);
      SidePanelsController.current.close();
    });

    final medium = books.where((b) => b.title == 'מדידה בינונית').firstOrNull;
    if (medium != null) {
      await _safe('reader', () async {
        tabsBloc.add(CloseAllTabs());
        nav.add(const NavigateToScreen(Screen.reading));
        final tab = TextBookTab(
          book: medium,
          index: 40,
          commentators: const [],
          splitedView: false,
          showPageShapeView: false,
        );
        tabsBloc.add(AddTab(tab));
        await _waitUntil(
          tester,
          () => tab.bloc.state is TextBookLoaded,
          const Duration(seconds: 90),
        );
        await _pumpFor(tester, const Duration(seconds: 3));
        await _stage(
          tester,
          'reader',
          keys: ['tab:20', 'down:5', 'pagedown:1'],
        );

        // תפריט הקשר: לחיצה ימנית באמצע שטח הקריאה.
        final size = view.physicalSize / view.devicePixelRatio;
        await tester.tapAt(
          Offset(size.width * 0.45, size.height * 0.5),
          buttons: kSecondaryButton,
        );
        await _stage(tester, 'contextmenu', keys: ['down:3', 'escape:1']);

        // שיח עם שדה טקסט.
        final dctx = tester.element(find.byType(Scaffold).first);
        unawaited(
          showInputDialog(
            context: dctx,
            title: 'בדיקת נגישות',
            labelText: 'שדה',
          ),
        );
        await _stage(
          tester,
          'dialog',
          keys: ['caret', 'type:abc', 'caret', 'tab:4', 'escape:1'],
        );

        UiSnack.show('הודעת בדיקה לקורא מסך');
        await _stage(tester, 'snack');
      });

      await _safe('commentary', () async {
        tabsBloc.add(CloseAllTabs());
        final tab = TextBookTab(
          book: medium,
          index: 40,
          commentators: const [],
          splitedView: true,
          showPageShapeView: false,
        );
        tabsBloc.add(AddTab(tab));
        await _waitUntil(
          tester,
          () => tab.bloc.state is TextBookLoaded,
          const Duration(seconds: 90),
        );
        await _stage(tester, 'commentary', keys: ['tab:20']);
      });

      await _safe('inbook', () async {
        tabsBloc.add(CloseAllTabs());
        final tab = TextBookTab(
          book: medium,
          index: 0,
          commentators: const [],
          searchText: 'ירוקה',
          splitedView: false,
          showPageShapeView: false,
        );
        tabsBloc.add(AddTab(tab));
        await _waitUntil(
          tester,
          () => tab.bloc.state is TextBookLoaded,
          const Duration(seconds: 90),
        );
        await _pumpFor(tester, const Duration(seconds: 5));
        await _stage(tester, 'inbook', keys: ['tab:15', 'down:3']);
      });
    } else {
      _log('medium book missing');
    }

    await _safe('search', () async {
      SidePanelsController.current.open(SidePanel.search);
      await _stage(tester, 'search', keys: ['caret', 'type:abc', 'tab:10']);
      SidePanelsController.current.close();
    });

    await _safe('settings', () async {
      nav.add(const NavigateToScreen(Screen.settings));
      await _stage(tester, 'settings', keys: ['tab:25', 'down:3']);
      nav.add(const NavigateToScreen(Screen.reading));
    });

    await _safe('pdf', () async {
      tabsBloc.add(CloseAllTabs());
      final tab = PdfBookTab(
        book: PdfBook(title: perfPdfTitle, path: fixture.pdfPath),
        pageNumber: 1,
      );
      tabsBloc.add(AddTab(tab));
      await _pumpFor(tester, const Duration(seconds: 10));
      await _stage(tester, 'pdf', keys: ['tab:12', 'down:3']);
    });

    File(p.join(_io.path, 'req-done.json')).writeAsStringSync('{}');
    handle.dispose();
    _log('done');
  });
}
