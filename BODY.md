# issue #7029 — לא שוחזר (NOT READY)

Refs #7029

ניסיון שחזור באפליקציה האמיתית (Linux build על Xvfb עם ספריית v41, upstream/dev ea86a4da0). ההקשה Ctrl+W נשלחה כהקשת מקלדת אמיתית ב-X (xdotool), לא באירוע סינתטי של widget test.

## יומן הריצות
```
paths portable=false lib=/root/.local/share/otzaria/books
personal folder=/root/.local/share/otzaria/הספרים שלי
copied=1 errors=[]
personal book in library=true type=TextBook source=BookSource(u)
opened: tabs=2 current=ספר אישי לבדיקה 7029 state=TextBookLoaded
deleted: still in library=false
after delete: tabs=[ברכות, ספר אישי לבדיקה 7029] current=ספר אישי לבדיקה 7029 sameObj=true state=TextBookLoaded nav=Screen.reading
texts on screen: [ברכות, ספר אישי לבדיקה 7029, ספרייה, איתור, עיון, חיפוש, כלים, הגדרות, ספר אישי לבדיקה 7029, 2%, אינדוקס ספרים, התוכנה בתהליך אינדוקס, התקדמות: 191/8270, השהה, מצב חסכוני]
deleted-personal before ctrl+w: primaryFocus=FocusNode#88bf6([PRIMARY FOCUS])(context: Focus, PRIMARY FOCUS) ctx=Focus
after ctrl+w on deleted personal: tabs=[ברכות] current=ברכות
normal before ctrl+w: primaryFocus=FocusNode#30110([PRIMARY FOCUS])(context: Focus, PRIMARY FOCUS) ctx=Focus
after ctrl+w on normal/remaining: tabs=[]
paths portable=false lib=/root/.local/share/otzaria/books
personal folder=/root/.local/share/otzaria/הספרים שלי
copied=1 errors=[]
personal book in library=true type=TextBook source=BookSource(u)
opened: tabs=2 current=ספר אישי לבדיקה 7029 state=TextBookLoaded
deleted: still in library=false
after delete: tabs=[ברכות, ספר אישי לבדיקה 7029] current=ספר אישי לבדיקה 7029 sameObj=true state=TextBookLoaded nav=Screen.reading
texts on screen: [ברכות, ספר אישי לבדיקה 7029, ספרייה, איתור, עיון, חיפוש, כלים, הגדרות, ספר אישי לבדיקה 7029, 1%, אינדוקס ספרים, התוכנה בתהליך אינדוקס, התקדמות: 131/8270, השהה, מצב חסכוני]
deleted-personal before ctrl+w: primaryFocus=FocusNode#934e9([PRIMARY FOCUS])(context: Focus, PRIMARY FOCUS) ctx=Focus
after ctrl+w on deleted personal: tabs=[ברכות] current=ברכות
reopened: state=TextBookLoaded msg=- tabs=[ברכות, ספר אישי לבדיקה 7029] current=ספר אישי לבדיקה 7029
texts on screen: [ברכות, ספר אישי לבדיקה 7029, ספרייה, איתור, עיון, חיפוש, כלים, הגדרות, ספר אישי לבדיקה 7029, 4%, אינדוקס ספרים, התוכנה בתהליך אינדוקס, התקדמות: 369/8270, השהה, מצב חסכוני]
reopened-deleted before ctrl+w: primaryFocus=FocusNode#b9f7d([PRIMARY FOCUS])(context: Focus, PRIMARY FOCUS) ctx=Focus
after ctrl+w on reopened deleted: tabs=[ברכות] current=ברכות
pdf made exit=0 
pdf copied=1 errors=[]
pdf book=PdfBook
pdf opened: tabs=[ברכות, ספר פדף לבדיקה 7029] current=ספר פדף לבדיקה 7029
pdf deleted: texts=[ברכות, ספר פדף לבדיקה 7029, ספרייה, איתור, עיון, חיפוש, כלים, הגדרות, 1, ספר פדף לבדיקה 7029, 1/2, 6%, אינדוקס ספרים, התוכנה בתהליך אינדוקס, התקדמות: 511/8270, השהה, מצב חסכוני]
pdf-deleted-open before ctrl+w: primaryFocus=FocusNode#52e1f([PRIMARY FOCUS])(context: Focus, PRIMARY FOCUS) ctx=Focus
after ctrl+w pdf deleted-open: tabs=[ברכות] current=ברכות
pdf reopened: tabs=[ברכות, ספר פדף לבדיקה 7029] current=ספר פדף לבדיקה 7029 texts=[ברכות, ספר פדף לבדיקה 7029, ספרייה, איתור, עיון, חיפוש, כלים, הגדרות, הספר איננו קיים, נסה שוב, ספר פדף לבדיקה 7029, 6%, אינדוקס ספרים, התוכנה בתהליך אינדוקס, התקדמות: 572/8270, השהה, מצב חסכוני]
pdf-reopened-deleted before ctrl+w: primaryFocus=FocusScopeNode#b492a(global_keyboard_shortcuts [PRIMARY FOCUS])(context: FocusScope, PRIMARY FOCUS) ctx=FocusScope
after ctrl+w pdf reopened deleted: tabs=[ברכות] current=ברכות
normal before ctrl+w: primaryFocus=FocusNode#07136([PRIMARY FOCUS])(context: Focus, PRIMARY FOCUS) ctx=Focus
after ctrl+w on normal/remaining: tabs=[]
```

## קובץ הבדיקה (מקומי בלבד, לא לקומיט)
```dart
// Local-only real-app reproduction for #7029 (never committed).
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
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/services/custom_folders/bloc/custom_folders_bloc.dart';
import 'package:otzaria/settings/services/custom_folders/personal_books_import_service.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _mode = String.fromEnvironment('MODE', defaultValue: 'xdotool');

void _note(String s) {
  // ignore: avoid_print
  print('[REPRO] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<bool> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) return false;
    await tester.pump(const Duration(milliseconds: 200));
  }
  return true;
}

Future<void> _ctrlW(WidgetTester tester, String label) async {
  final pf = FocusManager.instance.primaryFocus;
  _note('$label before ctrl+w: primaryFocus=$pf ctx=${pf?.context?.widget.runtimeType}');
  if (_mode == 'xdotool') {
    final win = await Process.run('xdotool', ['search', '--name', 'otzaria']);
    _note('$label xdotool windows: ${win.stdout.toString().trim()}');
    final f = Process.run('bash', [
      '-c',
      'W=\$(xdotool search --name otzaria | tail -1); xdotool windowactivate --sync \$W 2>/dev/null; xdotool windowfocus --sync \$W; sleep 0.3; xdotool key --clearmodifiers ctrl+w',
    ]);
    var done = false;
    f.then((r) {
      done = true;
      _note('$label xdotool exit=${r.exitCode} err=${r.stderr}');
    });
    await _waitUntil(tester, () => done, timeout: const Duration(seconds: 20));
  } else {
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyW);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
  }
  await _pumpFor(tester, const Duration(seconds: 2));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('repro 7029', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}\n${d.stack}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    final libPath = await AppPaths.getLibraryPath();
    _note('paths portable=${AppPaths.isPortable} lib=$libPath');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: wrong library');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final nav = ctx.read<NavigationBloc>();
    final folders = ctx.read<CustomFoldersBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 300));
    }
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);

    // --- control: a normal library book + the personal book, Ctrl+W on each.
    final service = PersonalBooksImportService();
    final folderPath = await service.getFolderPath();
    _note('personal folder=$folderPath');
    const title = 'ספר אישי לבדיקה 7029';
    final src = File('$_dir/$title.txt')
      ..writeAsStringSync(
        List.generate(40, (i) => 'שורה $i של ספר הבדיקה').join('\n'),
      );
    final copy = await service.copyFiles([src.path]);
    _note('copied=${copy.copied} errors=${copy.errors}');
    final registered = folders.state.folders.any((f) => f.path == folderPath);
    folders.add(
      registered
          ? RescanCustomFolders(
              showNoChangesMessage: false,
              onlyFolderPath: folderPath,
            )
          : AddCustomFolder(folderPath),
    );
    Book? personal;
    final found = await _waitUntil(tester, () {
      final l = DataRepository.instance.lastSuccessfulLibrary;
      personal = l?.getAllBooks().where((b) => b.title == title).firstOrNull;
      return personal != null && !folders.state.isSyncing;
    }, timeout: const Duration(minutes: 2));
    _note('personal book in library=$found type=${personal.runtimeType} source=${personal?.source}');
    if (!found) exit(4);

    nav.add(const NavigateToScreen(Screen.reading));
    final normalBook = (await DataRepository.instance.library)
        .getAllBooks()
        .whereType<TextBook>()
        .firstWhere((b) => b.title == 'ברכות');
    final normalTab = TextBookTab(book: normalBook, index: 0);
    tabs.add(AddTab(normalTab));
    final personalTab = TextBookTab(book: personal! as TextBook, index: 0);
    tabs.add(AddTab(personalTab));
    await _waitUntil(
      tester,
      () =>
          personalTab.bloc.state is TextBookLoaded ||
          personalTab.bloc.state is TextBookError,
    );
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('opened: tabs=${tabs.state.tabs.length} current=${tabs.state.currentTab?.title} state=${personalTab.bloc.state.runtimeType}');

    // --- delete the personal book while its tab is open (Settings panel flow)
    nav.add(const NavigateToScreen(Screen.settings));
    await _pumpFor(tester, const Duration(seconds: 2));
    final files = await service.listImportedFiles();
    final file = files.firstWhere((f) => f.path.contains(title));
    await service.deleteImportedFile(file.path);
    folders.add(
      RescanCustomFolders(showNoChangesMessage: false, onlyFolderPath: folderPath),
    );
    await _waitUntil(tester, () {
      final l = DataRepository.instance.lastSuccessfulLibrary;
      return !folders.state.isSyncing &&
          !(l?.getAllBooks().any((b) => b.title == title) ?? true);
    }, timeout: const Duration(minutes: 2));
    _note('deleted: still in library=${DataRepository.instance.lastSuccessfulLibrary?.getAllBooks().any((b) => b.title == title)}');
    nav.add(const NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 3));
    final cur = tabs.state.currentTab;
    _note('after delete: tabs=${tabs.state.tabs.map((t) => t.title).toList()} current=${cur?.title} sameObj=${identical(cur, personalTab)} state=${cur is TextBookTab ? cur.bloc.state.runtimeType : '-'} nav=${nav.state.currentScreen}');
    _note('texts on screen: ${find.byType(Text).evaluate().map((e) => (e.widget as Text).data).whereType<String>().where((s) => s.length < 60).take(40).toList()}');

    await _ctrlW(tester, 'deleted-personal');
    _note('after ctrl+w on deleted personal: tabs=${tabs.state.tabs.map((t) => t.title).toList()} current=${tabs.state.currentTab?.title}');

    // S2: the deleted book's tab is (re)opened after deletion, as after restart.
    final reTab = TextBookTab(book: personal! as TextBook, index: 0);
    tabs.add(AddTab(reTab));
    await _waitUntil(
      tester,
      () => reTab.bloc.state is TextBookLoaded || reTab.bloc.state is TextBookError,
      timeout: const Duration(seconds: 30),
    );
    await _pumpFor(tester, const Duration(seconds: 3));
    final st = reTab.bloc.state;
    _note('reopened: state=${st.runtimeType} msg=${st is TextBookError ? st.message : '-'} tabs=${tabs.state.tabs.map((t) => t.title).toList()} current=${tabs.state.currentTab?.title}');
    _note('texts on screen: ${find.byType(Text).evaluate().map((e) => (e.widget as Text).data).whereType<String>().where((s) => s.length < 80).take(40).toList()}');
    await _ctrlW(tester, 'reopened-deleted');
    _note('after ctrl+w on reopened deleted: tabs=${tabs.state.tabs.map((t) => t.title).toList()} current=${tabs.state.currentTab?.title}');

    // S3: PDF personal book, deleted while open, then reopened.
    const pdfTitle = 'ספר פדף לבדיקה 7029';
    final pdfSrc = '$_dir/$pdfTitle.pdf';
    final conv = await Process.run('convert', ['xc:white[600x800]', 'xc:white[600x800]', pdfSrc]);
    _note('pdf made exit=${conv.exitCode} ${conv.stderr}');
    final copy2 = await service.copyFiles([pdfSrc]);
    _note('pdf copied=${copy2.copied} errors=${copy2.errors}');
    folders.add(RescanCustomFolders(showNoChangesMessage: false, onlyFolderPath: folderPath));
    Book? pdfBook;
    await _waitUntil(tester, () {
      final l = DataRepository.instance.lastSuccessfulLibrary;
      pdfBook = l?.getAllBooks().where((b) => b.title == pdfTitle).firstOrNull;
      return pdfBook != null && !folders.state.isSyncing;
    }, timeout: const Duration(minutes: 2));
    _note('pdf book=${pdfBook.runtimeType}');
    if (pdfBook is PdfBook) {
      final pdfTab = PdfBookTab(book: pdfBook! as PdfBook, pageNumber: 1);
      tabs.add(AddTab(pdfTab));
      await _pumpFor(tester, const Duration(seconds: 6));
      _note('pdf opened: tabs=${tabs.state.tabs.map((t) => t.title).toList()} current=${tabs.state.currentTab?.title}');
      final pf = (await service.listImportedFiles()).firstWhere((f) => f.path.contains(pdfTitle));
      await service.deleteImportedFile(pf.path);
      folders.add(RescanCustomFolders(showNoChangesMessage: false, onlyFolderPath: folderPath));
      await _waitUntil(tester, () {
        final l = DataRepository.instance.lastSuccessfulLibrary;
        return !folders.state.isSyncing && !(l?.getAllBooks().any((b) => b.title == pdfTitle) ?? true);
      }, timeout: const Duration(minutes: 2));
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('pdf deleted: texts=${find.byType(Text).evaluate().map((e) => (e.widget as Text).data).whereType<String>().where((s) => s.length < 80).take(40).toList()}');
      await _ctrlW(tester, 'pdf-deleted-open');
      _note('after ctrl+w pdf deleted-open: tabs=${tabs.state.tabs.map((t) => t.title).toList()} current=${tabs.state.currentTab?.title}');
      final pdfTab2 = PdfBookTab(book: pdfBook! as PdfBook, pageNumber: 1);
      tabs.add(AddTab(pdfTab2));
      await _pumpFor(tester, const Duration(seconds: 6));
      _note('pdf reopened: tabs=${tabs.state.tabs.map((t) => t.title).toList()} current=${tabs.state.currentTab?.title} texts=${find.byType(Text).evaluate().map((e) => (e.widget as Text).data).whereType<String>().where((s) => s.length < 80).take(40).toList()}');
      await _ctrlW(tester, 'pdf-reopened-deleted');
      _note('after ctrl+w pdf reopened deleted: tabs=${tabs.state.tabs.map((t) => t.title).toList()} current=${tabs.state.currentTab?.title}');
    }

    await _ctrlW(tester, 'normal');
    _note('after ctrl+w on normal/remaining: tabs=${tabs.state.tabs.map((t) => t.title).toList()}');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```

<!-- SUITE -->
