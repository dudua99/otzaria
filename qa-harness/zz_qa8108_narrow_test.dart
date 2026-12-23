import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/divine_names/models/divine_name_spans.dart';
import 'package:otzaria/divine_names/repository/divine_names_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/printing/view/printing_screen.dart';
import 'package:otzaria/printing/view/widgets/printing_widgets.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/text_book/models/book_notes.dart';
import 'package:otzaria/text_book/repository/book_notes_repository.dart';
import 'package:otzaria/text_display/models/text_display_profile.dart';

import '../helpers/memory_settings_cache.dart';

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc {}

class _FakeSettingsRepository extends Fake implements SettingsRepository {
  @override
  bool hasProtectedModePassword() => false;
}

const _psalms = [
  '<h1>תהלים</h1>',
  '<h2>פרק א</h2>',
  '(א) אַשְׁרֵי הָאִישׁ',
  '(ב) כִּי אִם בְּתוֹרַת הַשֵּׁם חֶפְצוֹ ',
  '(ג) וְהָיָה כְּעֵץ',
  '<h2>פרק ב</h2>',
  '(א) לָמָּה רָגְשׁוּ גוֹיִם',
  '(ב) יִתְיַצְּבוּ מַלְכֵי אֶרֶץ',
];

final _toc = [
  TocEntry(text: 'תהלים', index: 0, level: 1),
  TocEntry(text: 'פרק א', index: 1, level: 2),
  TocEntry(text: 'פרק ב', index: 5, level: 2),
];

/// הדפסת ספר שהקורא מציג כטקסט רציף (#8108): הפסוקים שבין שתי כותרות
/// מתחברים לפסקה אחת, כמו בקורא, רק כשמתג "טקסט רציף" פעיל.
Size gSize = const Size(1600, 1200);
double gScale = 0.5;

void main() {
  const pathProviderChannel = MethodChannel('plugins.flutter.io/path_provider');
  var bookNotes = BookNotes.empty;

  setUpAll(() async {
    await Settings.init(cacheProvider: MemorySettingsCache());
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(pathProviderChannel, (_) async => '/tmp');
    DivineNamesRepository.instance.debugLoader = (
      title, {
      categoryId,
      required source,
    }) async => DivineNameSpans.empty;
    BookNotesRepository.instance.debugLoader = (
      title, {
      categoryId,
      required source,
    }) async => bookNotes;
  });

  tearDownAll(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(pathProviderChannel, null);
    DivineNamesRepository.instance
      ..debugLoader = null
      ..clear();
    BookNotesRepository.instance
      ..debugLoader = null
      ..clear();
    PrintingScreen.debugOnPrintBlocks = null;
  });

  final printed = <String>[];
  setUp(() {
    bookNotes = BookNotes.empty;
    printed.clear();
    DivineNamesRepository.instance.clear();
    BookNotesRepository.instance.clear();
    PrintingScreen.debugOnPrintBlocks = (blocks) {
      printed
        ..clear()
        ..addAll(
          blocks.map((b) => '${b['kind']}:${b['text'] ?? b['title'] ?? ''}'),
        );
    };
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 40; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 10)),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> pumpScreen(
    WidgetTester tester, {
    List<String> lines = _psalms,
    int startLine = 0,
    int? endLine,
    bool supportsContinuousText = true,
    bool initialContinuousText = true,
  }) async {
    tester.view.physicalSize = gSize;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final settingsBloc = _MockSettingsBloc();
    whenListen(
      settingsBloc,
      const Stream<SettingsState>.empty(),
      initialState: SettingsState.initial(),
    );
    await tester.pumpWidget(
      RepositoryProvider<SettingsRepository>.value(
        value: _FakeSettingsRepository(),
        child: BlocProvider<SettingsBloc>.value(
          value: settingsBloc,
          child: MaterialApp(
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(gScale)),
              child: child!,
            ),
            home: PrintingScreen(
              data: Future.value(lines.join('\n')),
              bookId: 'תהלים',
              book: TextBook(title: 'תהלים'),
              startLine: startLine,
              endLine: endLine ?? lines.length,
              tableOfContents: _toc,
              supportsContinuousText: supportsContinuousText,
              initialContinuousText: initialContinuousText,
              displayProfile: const TextDisplayProfile(),
            ),
          ),
        ),
      ),
    );
    await settle(tester);
  }

  Finder continuousSwitch() =>
      find.widgetWithText(PrintingSwitchRow, 'טקסט רציף');



  for (final sup in [true, false]) {
    testWidgets('narrow 360 scale 1.5 switch=$sup', (tester) async {
      gSize = const Size(360, 640);
      gScale = 1.5;
      final errors = <String>[];
      final old = FlutterError.onError;
      FlutterError.onError = (d) => errors.add(d.exceptionAsString().split('\n').first + ' <- ' + (d.informationCollector?.call().map((e) => e.toString()).where((t) => t.contains('created by')).join(' ') ?? ''));
      await pumpScreen(tester, supportsContinuousText: sup);
      final row = find.widgetWithText(PrintingSwitchRow, 'כלול הערות אישיות');
      await tester.scrollUntilVisible(row, 100, scrollable: find.ancestor(of: row, matching: find.byType(Scrollable)).first);
      await tester.pump();
      final cs = find.widgetWithText(PrintingSwitchRow, 'טקסט רציף');
      // ignore: avoid_print
      print('RESULT rows: notes=${tester.getRect(row)} cont=${cs.evaluate().isEmpty ? '-' : tester.getRect(cs)}');
      FlutterError.onError = old;
      // ignore: avoid_print
      print('RESULT switch=$sup errors=${errors.length}\n${errors.toSet().join('\n')}');
    });
  }
}
