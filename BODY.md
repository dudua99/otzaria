# #7686 — "מקורב" בחיפוש בתוך ספר: ממצאים (לא תיקון)

לא נפתח PR: נדרשת החלטת מתחזקים (ראו VERDICT.md).

## מה נמצא
- החיפוש בתוך ספר (showInBookAdvancedSearchDialog) פותח את אותו `SearchDialog` של החיפוש הכללי. רשימת המצבים, המקטעים וההסברים משותפים כבר היום.
- הכלל שמשאיר את "מקורב": `showFuzzy = !smartSearchUsable || current == _ModeChoice.fuzzy` (‏71b5b1476, f3e5ea113 — #6679 / PR #6894). כל פתיחה שבה המצב הנוכחי הוא מקורב מציגה 4 מקטעים, גם כשהחכם שמיש.
- בתוך ספר זה קורה כמעט תמיד אחרי פתיחת תוצאה מחיפוש חכם: `_inBookParameters` ב-semantic_search_results_screen.dart מעביר לספר fuzzy + `SearchMatchPolicy.smart` (‏`kSmartSearchLexicalMode = fuzzy`). זה תואם לצילום בדיווח: "מקורב" נבחר, ורק "מרחק חיפוש".
- בחיפוש הכללי זה קורה כשמצב ברירת המחדל/הסשן הוא מקורב (למשל ברירת מחדל ישנה מלפני #6894).

## בדיקות שמשחזרות על upstream/dev (e9d50c3de) — שתיהן נכשלות
`test/semantic_search/in_book_semantic_search_dialog_test.dart` (ל-`pumpInBookDialog` נוסף פרמטר `settings`):
```dart
testWidgets('PROBE fuzzy smart', (tester) async {
  await pumpInBookDialog(tester, coveredBook,
      settings: const InBookSearchSettings(searchMode: SearchMode.fuzzy,
          distance: 2, matchPolicy: SearchMatchPolicy.smart));
  expect(_semanticSegment, findsOneWidget); // עובר
  expect(find.text('מקורב'), findsNothing); // נכשל: נמצא 1
});
```
`test/semantic_search/semantic_search_dialog_test.dart`:
```dart
testWidgets('PROBE2 new search fuzzy', (tester) async {
  await pumpDialog(tester, _availability(SemanticAvailabilityPhase.ready),
      initialMode: SearchMode.fuzzy);
  expect(find.text('מקורב'), findsNothing); // נכשל: נמצא 1
});
```

## להחלטת המתחזקים
ראו את האפשרויות א/ב/ג ב-VERDICT.md. אחרי ההחלטה התיקון קטן: שינוי הכלל `showFuzzy` ומיפוי המצב הנוכחי במקום אחד ב-search_dialog.dart, ושתי הבדיקות שלמעלה.

Refs #7686
<!-- SUITE -->
