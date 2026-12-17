# The 14 Radbaz tests of #6106 that fail with option ב

## What #6106 changed (SeforimLibrary, merged 2026-11-29)
* PR #163 `Otzaria/codex/fix-6106-radbaz-number-order`, merge 5e194585, title: **"fix(sefaria): סדר מספור התשובות והפסקאות ברדב״ז חלק ה"**.
* eb708e60 (yom-chadash, 2026-11-29): **"fix(sefaria): preserve Radbaz responsum numbers before paragraph labels — Fixes Otzaria/otzaria#6106"**.
* 0e80f539 (ypl, 2026-11-29): **"fix(sefaria): cover unspaced Radbaz labels without anchor copies"**.
* Code (`SefariaRadbazParagraphNumbers.kt`): *"The Warsaw Radbaz V text prints the local responsum number inside its first paragraph."* /
  *"Keep the source's tags and spacing. Both `<b>(ב) עוד </b>` and `<b>(ב)</b> עוד` put the generated paragraph label AFTER the printed responsum number."*
* `SefariaBookPayloadReader`: *"In Radbaz V the opening number identifies the responsum, not paragraph 1. The first responsum's printed (א) must not accidentally suppress paragraph (א)."*
* Test class doc: *"Source examples from Otzaria/otzaria#6106; the local number is not the paragraph number."*
* (The text of issue #6106 and of PR #163 could not be read from this session: github.com issue/PR pages and the API for Otzaria/* are not reachable here. The quotes above are from the commits, code and tests.)

So the bug of #6106 was the **order**: before #6106 the line was `(א) <b>(רלד) שאלת…` (generated paragraph letter before the printed responsum number).
#6106 moved the generated letter **after** the printed number: `<b>(רלד) (א) שאלת…`, recorded the insertion (`GeneratedTextInsertion`) so that char-level anchors
and line keys still point at the source text, and inserted a separating space for the unspaced source `(רלד)שאלת`.

## What #6106 deliberately kept
1. **The generated paragraph letters themselves**, in Radbaz V and everywhere else: `secondParagraphKeepsItsNumberAndCanonicalAddress` expects `(ב) <b>תשובה</b>…`;
   `laterParagraphNumbersAreNotReinterpretedAsResponsumNumbers` expects `(ב)`, `(ג)`, `(ד)` on paragraphs 2–4; `aFirstParagraphWithoutThePrintedNumberKeepsItsPrefix` expects `(א) <b>עוד </b>שאלה`.
2. **The old rule for every other book**: `otherVolumesAndUnrelatedBooksKeepTheirExistingLabelRules` — for `Teshuvot HaRadbaz Volume 4` and `"Another Responsa Book"`
   (both built as `[Siman, Seif]` / `[Teshuva, Paragraph]`) it expects `(א) <b>(ב) עוד </b>שאלה`, i.e. the generated letter **before** a printed number, unchanged.
3. The four `SefariaRadbazAnchorsTest` cases pin the offset arithmetic around the inserted `(א) ` (e.g. a quote `(7,10)` in the source maps to `(8,11)` in the stored line).

## The 14 failures with option ב (beabce5f + c7fc80d2 + 7bc3cd97, `:sefariasqlite:jvmTest` 1265 run / 14 failed)
| test | expected (#6106) | option ב gives |
|---|---|---|
| ParagraphNumbers.printedAlephIsNotMistakenForTheFirstParagraphLabel | `<b>(א) (א) שאלת </b>…` | `<b>(א) שאלת </b>…` (= source) |
| ParagraphNumbers.printedBetAndGimelPrecedeTheFirstParagraphLabel | `<b>(ב) (א) עוד </b>…` | `<b>(ב) עוד </b>…` (= source) |
| ParagraphNumbers.secondParagraphKeepsItsNumberAndCanonicalAddress | `(ב) <b>תשובה </b>…` | `<b>תשובה </b>…` (refs 1374:1… unchanged) |
| ParagraphNumbers.laterParagraphNumbersAreNotReinterpretedAsResponsumNumbers | `<b>(ח) (א) שאלה </b>ארוכה` | `<b>(ח) שאלה </b>ארוכה` |
| ParagraphNumbers.otherVolumesAndUnrelatedBooksKeepTheirExistingLabelRules | `(א) <b>(ב) עוד </b>שאלה` | `<b>(ב) עוד </b>שאלה` |
| ParagraphNumbers.aFirstParagraphWithoutThePrintedNumberKeepsItsPrefix | `(א) <b>עוד </b>שאלה` | `<b>עוד </b>שאלה` |
| ParagraphNumbers.printedNumberFormattingDoesNotRequireMovingOrRewritingSourceTags | `(טו) (א) שאלה` | `(טו) שאלה` |
| ParagraphNumbers.unspacedSourceNumberGetsASeparatorWithoutChangingItsSourceOrIds | `<b>(רלד) (א) שאלת </b>…` | `<b>(רלד)שאלת </b>…` (= source, no added space) |
| ParagraphNumbers.alternativeVersionWalkKeepsTheSameAddressAndInsertionMapping | `<b>(ב) (א) עוד </b>נוסח חלופי` | `<b>(ב) עוד </b>נוסח חלופי` |
| ParagraphNumbers.sourceKeysAndPersistedIdsSurviveTheNewNumberPosition | 4 lines with a generated insertion (1374:1, 1375:1, 1376:1, 1378:1) | `[]` — no insertion exists any more; the source-key / persisted-id part of the same test passes before this last assertion |
| Anchors.unspacedSourceNumberMapsBothSidesWithoutQuotingEitherGeneratedSpace | `(10,14)` | `(5,9)` (no inserted text → source offsets) |
| Anchors.exactnessGatesUseTheOriginalSourceNotTheInsertedLabel | true | false (no inserted label to gate on) |
| Anchors.boundariesBeforeAtAndAfterInsertionKeepTheExactSourceRange | `(8,11)` | `(4,7)` |
| Anchors.htmlEntitiesAndUtf16SurrogatePairsRetainTheStoredVisibleConvention | `(16,17)` | `(12,13)` |

Every failure is the same fact seen from different sides: option ב generates **no** letter on a `[Siman, Seif]` leaf named "פסקה", so there is nothing to place after the
printed number and no insertion to remap. Nothing fails because of a wrong number order, a lost printed number, a moved ref or a changed line key.

## Does option ב contradict #6106?
* **Its goal — no.** #6106 wanted the printed responsum number `(רלד)` to come first and not be confused with a paragraph letter. With option ב the line is exactly the
  Sefaria text: `<b>(רלד) שאלת…`; the conflict that #6106 solved cannot arise. The printed number stays where the print has it.
* **Its tests and one explicit decision — yes.** #6106 kept the generated paragraph letters (`(ב)`, `(ג)`… on paragraphs 2+, `(א)` after the printed number), and
  `otherVolumesAndUnrelatedBooksKeepTheirExistingLabelRules` pins the old behaviour for other responsa books. Option ב reverses that, so the 14 tests have to be
  rewritten (expected = the source text) and the Radbaz-V insertion code (`SefariaRadbazParagraphNumbers`, `GeneratedTextInsertion` for this book) becomes inert
  (dead code for this structure; it can be left or removed later).
* For context, the maintainers' own earlier rule 05252649 (ypl, 30.9) already says that a leaf whose Hebrew name is **"פסקה"** is not lettered —
  *"עלה Integer מסומן כשהשם העברי הגולמי שלו אינו ריק ואינו אחד מ: פסקה, פירוש, פרשנות, שורה, מדרש"*. Option ב applies that same rule to the `Seif` leaves named "פסקה";
  #6106 is the only place that assumes the letters stay on those leaves. This is a maintainer decision, not a code defect either way.
