
  group('QA 8038h ב', () {
    const r1 = DbReferenceResult(
      title: 'בראשית',
      reference: 'בראשית פרק א',
      segment: 0,
      bookId: 1,
    );
    const r2 = DbReferenceResult(
      title: 'שמות',
      reference: 'שמות פרק א',
      segment: 0,
      bookId: 2,
    );
    tearDown(FindRefPreferenceStore.clear);

    Future<_QaRepo> start(WidgetTester tester, _QaRepo repo) async {
      await _showDialogWithResults(
        tester,
        result: r1,
        library: _libraryWith([
          TextBook(id: 1, title: 'בראשית'),
          TextBook(id: 2, title: 'שמות'),
        ]),
        repository: repo,
      );
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
      return repo;
    }

    Future<void> closeDialog(WidgetTester tester) async {
      Navigator.of(tester.element(find.byType(FindRefDialog))).pop();
      await tester.pumpAndSettle();
    }

    testWidgets('איתור שנכשל ברענון: מוצגת הודעת שגיאה ולא רשימה ישנה', (
      tester,
    ) async {
      await FindRefPreferenceStore.setEnabled(true);
      FindRefPreferenceStore.clear();
      final repo = await start(tester, _QaRepo([r1, r2]));
      expect(find.text(r1.reference), findsOneWidget);
      await closeDialog(tester);
      FindRefPreferenceStore.recordOpen((key: 'o|1', title: 'בראשית'));
      repo.fail = true;
      await tester.tap(find.text('open'));
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
      expect(find.text(r1.reference), findsNothing);
      expect(find.byType(FindRefDialog), findsOneWidget);
      expect(repo.calls, 2);
    });

    testWidgets('שדה ריק בפתיחה: מצב פתיחה, בלי ספינר ובלי איתור', (
      tester,
    ) async {
      final repo = await start(tester, _QaRepo([r1]));
      await tester.enterText(find.byType(TextField), '');
      await tester.pump(const Duration(seconds: 1));
      await closeDialog(tester);
      await tester.tap(find.text('open'));
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(find.text(r1.reference), findsNothing);
      expect(repo.calls, 1);
    });

    testWidgets('בלי ספק ובלי שינוי: אין איתור חוזר והרשימה לחיצה מיד', (
      tester,
    ) async {
      final repo = await start(tester, _QaRepo([r1]));
      await closeDialog(tester);
      await tester.tap(find.text('open'));
      await tester.pump();
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(repo.calls, 1);
      expect(find.byType(FindRefDialog), findsNothing);
      expect(repo.recordedOpens, ['o|1 בראשית']);
    });

    testWidgets('ספרים אישיים השתנו כשהדיאלוג פתוח: הרשימה נשארת; '
        'Enter 50ms אחרי השינוי — מה נפתח?', (tester) async {
      await FindRefPersonalBooksSetting.save(true);
      addTearDown(() => FindRefPersonalBooksSetting.save(false));
      final repo = await start(tester, _QaRepo([r1, r2]));
      expect(find.text(r2.reference), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      repo.changes.add(null);
      final missing = <int>[];
      for (var i = 0; i < 3; i++) {
        await tester.pump(const Duration(milliseconds: 20));
        if (find.text(r2.reference).evaluate().isEmpty) missing.add(i);
      }
      await tester.testTextInput.receiveAction(TextInputAction.done);
      for (var i = 0; i < 40; i++) {
        await tester.pump(const Duration(milliseconds: 50));
        if (find.byType(FindRefDialog).evaluate().isNotEmpty &&
            find.text(r2.reference).evaluate().isEmpty) {
          missing.add(100 + i);
        }
      }
      await tester.pumpAndSettle();
      // ignore: avoid_print
      print('QA-OBSERVE opened=${repo.recordedOpens} calls=${repo.calls} '
          'missing=$missing');
      expect(repo.calls, 2);
    });
  });

class _QaRepo extends _FakeRepository {
  _QaRepo(super.results) : super(searchTime: const Duration(milliseconds: 500));
  bool fail = false;
  int calls = 0;
  final StreamController<void> changes = StreamController<void>.broadcast();

  @override
  Stream<void> get userBooksChanges => changes.stream;

  @override
  Future<List<DbReferenceResult>> findRefs(
    String ref, {
    bool includePersonalBooks = false,
    FindRefPreferences? preferences,
  }) async {
    calls++;
    final r = await super.findRefs(
      ref,
      includePersonalBooks: includePersonalBooks,
      preferences: preferences,
    );
    if (fail) throw StateError('qa fail');
    return r;
  }
}
