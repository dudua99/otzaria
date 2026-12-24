
  // QA 8038h: בדיקות עצמאיות לארבעת סעיפי הסקירה של #8125 ולהתנהגות dev.
  group('QA 8038h', () {
    const result = DbReferenceResult(
      title: 'בראשית',
      reference: 'בראשית פרק א',
      segment: 0,
      bookId: 1,
    );
    const pA = PluginLibraryBookProvider(
      pluginId: 'qa_a',
      id: 'r',
      provider: 'qa_a_refs',
      title: 'ספק א',
      referenceSearch: true,
    );
    const pB = PluginLibraryBookProvider(
      pluginId: 'qa_b',
      id: 'r',
      provider: 'qa_b_refs',
      title: 'ספק ב',
      referenceSearch: true,
    );
    String hit(String id) => 'QA $id';
    late List<PluginLibraryBookProvider> live;
    late Map<String, int> asked;
    late Set<String> down;
    late PluginFindRefService svc;

    setUp(() {
      live = [pA];
      asked = {};
      down = {};
      svc = PluginFindRefService.forTesting(
        providers: () => live,
        dispatch: (pluginId, topic, data) async {
          if (topic != PluginFindRefService.requestTopic) return;
          asked[pluginId] = (asked[pluginId] ?? 0) + 1;
          if (down.contains(pluginId)) throw StateError('down');
          Timer(const Duration(milliseconds: 50), () {
            svc.respond(
              pluginId,
              data['requestId'] as String,
              results: [
                {'reference': hit(pluginId), 'choiceIndex': 0},
              ],
            );
          });
        },
      );
    });
    tearDown(FindRefPreferenceStore.clear);

    Future<_FakeRepository> start(
      WidgetTester tester, {
      List<DbReferenceResult> results = const [result],
      bool provider = true,
      Duration searchTime = const Duration(milliseconds: 500),
      bool settle = true,
    }) async {
      final repo = _FakeRepository(results, searchTime: searchTime);
      await _showDialogWithResults(
        tester,
        result: result,
        library: _libraryWith([TextBook(id: 1, title: 'בראשית')]),
        repository: repo,
        externalService: provider ? svc : null,
      );
      if (settle) {
        await tester.pump(const Duration(seconds: 3));
        await tester.pumpAndSettle();
      }
      return repo;
    }

    Future<void> closeDialog(WidgetTester tester) async {
      Navigator.of(tester.element(find.byType(FindRefDialog))).pop();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
    }

    // סעיף 1
    testWidgets('1: ספק א מוסר באמצע רענון; ספק ב נשאר — רק התוצאה של ב', (
      tester,
    ) async {
      await FindRefPreferenceStore.setEnabled(true);
      FindRefPreferenceStore.clear();
      live = [pA, pB];
      await start(tester);
      expect(find.text(hit('qa_a')), findsOneWidget);
      expect(find.text(hit('qa_b')), findsOneWidget);
      await closeDialog(tester);
      FindRefPreferenceStore.recordOpen((key: 'o|1', title: 'בראשית'));
      await tester.tap(find.text('open'));
      await tester.pump(const Duration(milliseconds: 350));
      live = [pB];
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
      expect(find.text(result.reference), findsOneWidget);
      expect(find.text(hit('qa_a')), findsNothing);
      expect(find.text(hit('qa_b')), findsOneWidget);
    });

    // סעיף 2
    for (final at in [100, 400]) {
      testWidgets('2: סגירה אחרי $at ms (debounce / איתור מקומי) — אפס בקשות '
          'לספק', (tester) async {
        await start(
          tester,
          searchTime: const Duration(seconds: 1),
          settle: false,
        );
        await tester.pump(Duration(milliseconds: at));
        await closeDialog(tester);
        await tester.pump(const Duration(seconds: 3));
        await tester.pumpAndSettle();
        expect(asked, isEmpty);
      });
    }

    // סעיף 3
    testWidgets('3: ב לא היה זמין; בפתיחה הבאה ב נשאל שוב ומוצג', (
      tester,
    ) async {
      live = [pA, pB];
      down = {'qa_b'};
      await start(tester);
      expect(find.text(hit('qa_a')), findsOneWidget);
      expect(find.text(hit('qa_b')), findsNothing);
      await closeDialog(tester);
      down = {};
      await tester.tap(find.text('open'));
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
      expect(asked['qa_b'], 2);
      expect(find.text(hit('qa_b')), findsOneWidget);
    });

    // סעיף 4
    testWidgets('4: הקשה על תוצאה של ספק שהוסר מיד בפתיחה חוזרת — לא נסגר', (
      tester,
    ) async {
      await start(tester, results: const []);
      expect(find.text(hit('qa_a')), findsOneWidget);
      await closeDialog(tester);
      live = [];
      await tester.tap(find.text('open'));
      await tester.pump();
      await tester.pump();
      if (find.text(hit('qa_a')).evaluate().isNotEmpty) {
        await tester.tap(find.text(hit('qa_a')), warnIfMissed: false);
      }
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
      expect(find.byType(FindRefDialog), findsOneWidget);
      expect(find.text(hit('qa_a')), findsNothing);
    });

    // התנהגות dev
    for (final provider in [false, true]) {
      testWidgets('dev: סגירה בזמן FindRefLoading ופתיחה — רשימה, לא ספינר '
          '(ספק: $provider)', (tester) async {
        await start(
          tester,
          provider: provider,
          searchTime: const Duration(seconds: 1),
          settle: false,
        );
        await tester.pump(const Duration(milliseconds: 400));
        expect(find.byType(CircularProgressIndicator), findsWidgets);
        await closeDialog(tester);
        await tester.tap(find.text('open'));
        await tester.pump(const Duration(seconds: 3));
        await tester.pumpAndSettle();
        expect(find.text(result.reference), findsOneWidget);
        if (provider) expect(find.text(hit('qa_a')), findsOneWidget);
      });
    }

    testWidgets('dev: פתיחה חוזרת פעמיים מהר — מגיעים לרשימה המלאה', (
      tester,
    ) async {
      await start(tester);
      for (var i = 0; i < 2; i++) {
        await closeDialog(tester);
        await tester.tap(find.text('open'));
        await tester.pump(const Duration(milliseconds: 100));
      }
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
      expect(find.text(result.reference), findsOneWidget);
      expect(find.text(hit('qa_a')), findsOneWidget);
    });

    testWidgets('dev: Esc בזמן הרענון סוגר, והפתיחה הבאה מציגה רשימה', (
      tester,
    ) async {
      await start(tester);
      await closeDialog(tester);
      await tester.tap(find.text('open'));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
      expect(find.byType(FindRefDialog), findsNothing);
      await tester.tap(find.text('open'));
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
      expect(find.text(result.reference), findsOneWidget);
      expect(find.text(hit('qa_a')), findsOneWidget);
    });

    testWidgets('בכל פריים של הרענון עם ספק: השורה המקומית מוצגת', (
      tester,
    ) async {
      await start(tester);
      await closeDialog(tester);
      await tester.tap(find.text('open'));
      final missing = <int>[];
      for (var i = 0; i < 60; i++) {
        await tester.pump(const Duration(milliseconds: 50));
        if (find.text(result.reference).evaluate().isEmpty) missing.add(i);
      }
      await tester.pumpAndSettle();
      expect(missing, isEmpty);
      expect(asked['qa_a'], 2);
    });

    testWidgets('Enter בזמן הרענון: נפתחת התוצאה החדשה הראשונה אחרי האיתור', (
      tester,
    ) async {
      final repo = await start(tester);
      await closeDialog(tester);
      await tester.tap(find.text('open'));
      await tester.pump(const Duration(milliseconds: 50));
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byType(FindRefDialog), findsOneWidget);
      expect(repo.recordedOpens, isEmpty);
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
      expect(find.byType(FindRefDialog), findsNothing);
      expect(repo.recordedOpens, ['o|1 בראשית']);
    });
  });
