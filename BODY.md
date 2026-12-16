# #7249 — הדגשת החיפוש בתצוגה המקדימה: בדיקה מול upstream/dev 7ebeda0f2

לא נדרש שינוי קוד. על upstream/dev 7ebeda0f2 (אחרי מיזוג #7277, 24756171f) התצוגה המקדימה מדגישה את המילים שנמצאו, גם בחיפוש פשוט וגם עם "שגיאות כתיב", קירוב ואפשרויות אחרות. Refs #7249

## מה נבדק
בדיקה עם המנוע האמיתי (otzaria_search_engine, ספריית Rust שנבנתה כאן): אינדקס זמני עם זכריה ד׳ י׳ בניקוד ובטעמים. לכל שאילתה רץ המסלול של התצוגה המקדימה: `RustSearchEngineOperations.indexHighlightRequest` → `primeReaderHighlightPattern`, כמו ב-`retainReaderHighlightPattern` שהבלוק של הקורא מפעיל, ואחר כך `computeHighlightRanges` על טקסט הפסוק עם הפרמטרים שהתצוגה המקדימה מעבירה. נרשם מה מודגש לפני ההכנה (fallback) ואחריה.

| מצב | שאילתה | לפני ההכנה | אחרי ההכנה |
|---|---|---|---|
| רגיל | וראו / וראו את / ושמחו וראו את האבן | מודגש | מודגש |
| רגיל + שגיאות כתיב | וראוו | — | וְרָא֞וּ |
| רגיל + שגיאות כתיב | האבנ | — | הָאֶ֧בֶן |
| רגיל + שגיאות כתיב (2 מילים) | האבן הבדל | — | הָאֶ֧בֶן, הַבְּדִ֛יל |
| מקורב, מרחק 1 | וראוו | — | וְרָא֞וּ |
| מקורב | וראו את האבן | מודגש | מודגש |
| מתקדם + שגיאות כתיב | זרבבל | מודגש | מודגש |
| קידומות / כתיב מלא־חסר / חלק ממילה / מרווח 3 / ניקוד / יקוק / מקף / מירכאות | — | מודגש | מודגש |
| חכם (מדויק ומקורב) | ושמחו וראו, וראו, עיני יקוק | מודגש | מודגש |

הטבלה מראה בדיוק את מה ש-Y-PLONI תיאר: עם "שגיאות כתיב" ה-fallback לא מוצא את הווריאנט, ורק התבנית מהאינדקס מדגישה אותו. כשההכנה מצליחה, התצוגה המקדימה מודגשת.

חיפוש חכם: כשהחיפוש לא מוצא את הפסוק (למשל "שמחו וראו" בלי ו׳, "ראו", "אבן"), גם התצוגה המקדימה לא מדגישה. כשהוא מוצא, הכרטיס והתצוגה המקדימה מסמנים את אותן מילים. אין פער בין הכרטיס לתצוגה.

"בכל סדר" (האבן ושמחו): מודגש רק בשורת התוצאה (isSearchResultLine), וזה בכוונה. התצוגה המקדימה מסמנת את שורת התוצאה דרך searchResultLinesFor (book_preview_panel.dart), ולכן הפסוק מודגש.

## מסקנה
התרחיש היחיד שבו התצוגה המקדימה נשארה בלי הדגשה בזמן שהכרטיסים מודגשים הוא כשל בהבאת התבנית מהמנוע. #7277 (93547f219) מטפל בו: `primeHighlightPattern` מחזיר false כשההבאה נכשלת, ו-`retainReaderHighlightPattern` מנסה שוב מול המנוע הנוכחי, עד פעמיים, אחרי שנייה ואחרי 3 שניות. הבדיקות של #7277 עוברות כאן. אי אפשר לשחזר את הכשל המקורי, כי הדוח לא כולל את השאילתה ואת האפשרויות (Y-PLONI, 13.12).

## בדיקות
- בדיקת הגישוש (מקומית, לא נדחפה): 2/2 עוברות. כל 61 שורות הפלט למטה.
- test/search/reader_highlight_retry_test.dart, test/utils/highlight_primed_cache_test.dart, test/search/highlight_warmup_test.dart, test/search/smart_in_book_highlight_test.dart, test/text_book/bloc/search_highlight_lifecycle_test.dart, test/library/view/book_preview_pdf_highlight_test.dart על upstream/dev 7ebeda0f2: ‏38 עברו, 0 נכשלו, 0 דולגו (Flutter 3.50.1, Linux).
<!-- SUITE -->

<details><summary>פלט בדיקת הגישוש</summary>

```
[SMART] mode=SearchMode.fuzzy q="שמחו וראו" n=0 
[SMART-PREVIEW] mode=SearchMode.fuzzy q="שמחו וראו" painted=[]
[SMART] mode=SearchMode.fuzzy q="ושמחו וראו" n=1 זכריה ד 0: כי מי בז ליום קטנות <font color=red>ושמחו</font> <font color=red>וראו</font> את־האבן הבדיל ביד זרבבל שבעה־אלה עיני יהוה המה משוטטים בכל־הארץ׃
[SMART-PREVIEW] mode=SearchMode.fuzzy q="ושמחו וראו" painted=[וְשָׂמְח֡וּ, וְרָא֞וּ]
[SMART] mode=SearchMode.fuzzy q="וראו" n=1 זכריה ד 0: כי מי בז ליום קטנות ושמחו <font color=red>וראו</font> את־האבן הבדיל ביד זרבבל שבעה־אלה עיני יהוה המה משוטטים בכל־הארץ׃
[SMART-PREVIEW] mode=SearchMode.fuzzy q="וראו" painted=[וְרָא֞וּ]
[SMART] mode=SearchMode.fuzzy q="ראו" n=0 
[SMART-PREVIEW] mode=SearchMode.fuzzy q="ראו" painted=[]
[SMART] mode=SearchMode.fuzzy q="אבן" n=0 
[SMART-PREVIEW] mode=SearchMode.fuzzy q="אבן" painted=[]
[SMART] mode=SearchMode.fuzzy q="עיני יקוק" n=1 זכריה ד 0: כי מי בז ליום קטנות ושמחו וראו את־האבן הבדיל ביד זרבבל שבעה־אלה <font color=red>עיני</font> <font color=red>יהוה</font> המה משוטטים בכל־הארץ׃
[SMART-PREVIEW] mode=SearchMode.fuzzy q="עיני יקוק" painted=[עֵינֵ֣י, יְהוָ֔ה]
[SMART] mode=SearchMode.fuzzy q="שמח" n=0 
[SMART-PREVIEW] mode=SearchMode.fuzzy q="שמח" painted=[]
[SMART] mode=SearchMode.exact q="שמחו וראו" n=0 
[SMART-PREVIEW] mode=SearchMode.exact q="שמחו וראו" painted=[]
[SMART] mode=SearchMode.exact q="ושמחו וראו" n=1 זכריה ד 0: כי מי בז ליום קטנות <font color=red>ושמחו</font> <font color=red>וראו</font> את־האבן הבדיל ביד זרבבל שבעה־אלה עיני יהוה המה משוטטים בכל־הארץ׃
[SMART-PREVIEW] mode=SearchMode.exact q="ושמחו וראו" painted=[וְשָׂמְח֡וּ, וְרָא֞וּ]
[SMART] mode=SearchMode.exact q="וראו" n=1 זכריה ד 0: כי מי בז ליום קטנות ושמחו <font color=red>וראו</font> את־האבן הבדיל ביד זרבבל שבעה־אלה עיני יהוה המה משוטטים בכל־הארץ׃
[SMART-PREVIEW] mode=SearchMode.exact q="וראו" painted=[וְרָא֞וּ]
[SMART] mode=SearchMode.exact q="ראו" n=0 
[SMART-PREVIEW] mode=SearchMode.exact q="ראו" painted=[]
[SMART] mode=SearchMode.exact q="אבן" n=0 
[SMART-PREVIEW] mode=SearchMode.exact q="אבן" painted=[]
[SMART] mode=SearchMode.exact q="עיני יקוק" n=1 זכריה ד 0: כי מי בז ליום קטנות ושמחו וראו את־האבן הבדיל ביד זרבבל שבעה־אלה <font color=red>עיני</font> <font color=red>יהוה</font> המה משוטטים בכל־הארץ׃
[SMART-PREVIEW] mode=SearchMode.exact q="עיני יקוק" painted=[עֵינֵ֣י, יְהוָ֔ה]
[SMART] mode=SearchMode.exact q="שמח" n=0 
[SMART-PREVIEW] mode=SearchMode.exact q="שמח" painted=[]
[PROBE] plain one word q="וראו" mode=SearchMode.exact indexed=false settled=null fallback=[וְרָא֞וּ] primed=[וְרָא֞וּ]
[PROBE] plain two words q="וראו את" mode=SearchMode.exact indexed=false settled=null fallback=[וְרָא֞וּ, אֶת] primed=[וְרָא֞וּ, אֶת]
[PROBE] plain phrase q="ושמחו וראו את האבן" mode=SearchMode.exact indexed=false settled=null fallback=[וְשָׂמְח֡וּ, וְרָא֞וּ, אֶת, הָאֶ֧בֶן] primed=[וְשָׂמְח֡וּ, וְרָא֞וּ, אֶת, הָאֶ֧בֶן]
[PROBE] typo exact q="וראו" mode=SearchMode.exact indexed=true settled=true fallback=[וְרָא֞וּ] primed=[וְרָא֞וּ]
[PROBE] typo exact misspelled q="וראוו" mode=SearchMode.exact indexed=true settled=true fallback=[] primed=[וְרָא֞וּ]
[PROBE] typo misspelled ozen q="האבנ" mode=SearchMode.exact indexed=true settled=true fallback=[] primed=[הָאֶ֧בֶן]
[PROBE] typo 2 words q="האבן הבדל" mode=SearchMode.exact indexed=true settled=true fallback=[] primed=[הָאֶ֧בֶן, הַבְּדִ֛יל]
[PROBE] prefix exact q="אבן" mode=SearchMode.exact indexed=true settled=true fallback=[אֶ֧בֶן] primed=[אֶ֧בֶן]
[PROBE] maleh q="משוטטים" mode=SearchMode.exact indexed=true settled=true fallback=[מְשׁוֹטְטִ֖ים] primed=[מְשׁוֹטְטִ֖ים]
[PROBE] maleh2 q="משטטים" mode=SearchMode.exact indexed=true settled=true fallback=[מְשׁוֹטְטִ֖ים] primed=[מְשׁוֹטְטִ֖ים]
[PROBE] fuzzy q="וראו את האבן" mode=SearchMode.fuzzy indexed=true settled=true fallback=[וְרָא֞וּ, אֶת, הָאֶ֧בֶן] primed=[וְרָא֞וּ, אֶת, הָאֶ֧בֶן]
[PROBE] fuzzy d1 q="וראוו" mode=SearchMode.fuzzy indexed=true settled=true fallback=[] primed=[וְרָא֞וּ]
[PROBE] smart q="שמחו וראו" mode=SearchMode.fuzzy indexed=true settled=true fallback=[] primed=[]
[PROBE] advanced typo q="זרבבל" mode=SearchMode.advanced indexed=true settled=true fallback=[זְרֻבָּבֶ֖ל] primed=[זְרֻבָּבֶ֖ל]
[PROBE] nikud option q="וראו" mode=SearchMode.exact indexed=true settled=true fallback=[וְרָא֞וּ] primed=[וְרָא֞וּ]
[ANY] mode=SearchMode.exact found=1 כי מי בז ליום קטנות <font color=red>ושמחו</font> וראו את־<font color=red>האבן</font> הבדיל ביד זרבבל שבעה־אלה עיני יהוה המה משוטטים בכל־הארץ׃ resultLine=false painted=[]
[ANY] mode=SearchMode.exact found=1 כי מי בז ליום קטנות <font color=red>ושמחו</font> וראו את־<font color=red>האבן</font> הבדיל ביד זרבבל שבעה־אלה עיני יהוה המה משוטטים בכל־הארץ׃ resultLine=true painted=[וְשָׂמְח֡וּ, הָאֶ֧בֶן]
[ANY] mode=SearchMode.advanced found=1 כי מי בז ליום קטנות <font color=red>ושמחו</font> וראו את־<font color=red>האבן</font> הבדיל ביד זרבבל שבעה־אלה עיני יהוה המה משוטטים בכל־הארץ׃ resultLine=false painted=[]
[ANY] mode=SearchMode.advanced found=1 כי מי בז ליום קטנות <font color=red>ושמחו</font> וראו את־<font color=red>האבן</font> הבדיל ביד זרבבל שבעה־אלה עיני יהוה המה משוטטים בכל־הארץ׃ resultLine=true painted=[וְשָׂמְח֡וּ, הָאֶ֧בֶן]
[ANY] mode=SearchMode.fuzzy found=1 כי מי בז ליום קטנות <font color=red>ושמחו</font> וראו את־<font color=red>האבן</font> הבדיל ביד זרבבל שבעה־אלה עיני יהוה המה משוטטים בכל־<font color=red>הארץ</font>׃ resultLine=false painted=[]
[ANY] mode=SearchMode.fuzzy found=1 כי מי בז ליום קטנות <font color=red>ושמחו</font> וראו את־<font color=red>האבן</font> הבדיל ביד זרבבל שבעה־אלה עיני יהוה המה משוטטים בכל־<font color=red>הארץ</font>׃ resultLine=true painted=[וְשָׂמְח֡וּ, הָאֶ֧בֶן]
[PROBE] holy q="עיני יקוק" mode=SearchMode.exact indexed=false settled=null fallback=[עֵינֵ֣י, יְהוָ֔ה] primed=[עֵינֵ֣י, יְהוָ֔ה]
[PROBE] nikud typed q="וְרָאוּ" mode=SearchMode.exact indexed=false settled=null fallback=[וְרָא֞וּ] primed=[וְרָא֞וּ]
[PROBE] nikud typed opt q="וְרָאוּ" mode=SearchMode.exact indexed=true settled=true fallback=[וְרָא֞וּ] primed=[וְרָא֞וּ]
[PROBE] maqaf q="את־האבן" mode=SearchMode.exact indexed=false settled=null fallback=[אֶת, הָאֶ֧בֶן] primed=[אֶת, הָאֶ֧בֶן]
[PROBE] quotes q=""ושמחו וראו"" mode=SearchMode.exact indexed=false settled=null fallback=[וְשָׂמְח֡וּ, וְרָא֞וּ] primed=[וְשָׂמְח֡וּ, וְרָא֞וּ]
[PROBE] fuzzy quotes q=""ושמחו וראו"" mode=SearchMode.fuzzy indexed=true settled=true fallback=[וְשָׂמְח֡וּ, וְרָא֞וּ] primed=[וְשָׂמְח֡וּ, וְרָא֞וּ]
[PROBE] distance q="ושמחו האבן" mode=SearchMode.exact indexed=true settled=true fallback=[וְשָׂמְח֡וּ, הָאֶ֧בֶן] primed=[וְשָׂמְח֡וּ, הָאֶ֧בֶן]
[PROBE] fuzzy anyorder q="האבן ושמחו" mode=SearchMode.fuzzy indexed=true settled=true fallback=[] primed=[]
[PROBE] exact anyorder q="האבן ושמחו" mode=SearchMode.exact indexed=true settled=true fallback=[] primed=[]
[PROBE] partial q="שמח" mode=SearchMode.exact indexed=true settled=true fallback=[שָׂמְח֡] primed=[שָׂמְח֡]
[PROBE] typo+partial q="שמחו" mode=SearchMode.exact indexed=true settled=true fallback=[שָׂמְח֡וּ] primed=[שָׂמְח֡וּ]
00:00 +2: All tests passed!
```
</details>

<details><summary>קובץ בדיקת הגישוש (test/search/preview_highlight_probe_test.dart)</summary>

```dart
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/models/search_match_policy.dart';
import 'package:otzaria/search/search_engine_gateway.dart';
import 'package:otzaria/utils/text/text_manipulation.dart' as utils;
import 'package:otzaria_search_engine/otzaria_search_engine.dart';

import '../support/search_engine_test_init.dart';

const verse =
    'כִּ֣י מִ֮י בַ֣ז לְי֣וֹם קְטַנּוֹת֒ וְשָׂמְח֡וּ וְרָא֞וּ אֶת־הָאֶ֧בֶן הַבְּדִ֛יל בְּיַ֥ד זְרֻבָּבֶ֖ל שִׁבְעָה־אֵ֑לֶּה עֵינֵ֣י יְהוָ֔ה הֵ֥מָּה מְשׁוֹטְטִ֖ים בְּכָל־הָאָֽרֶץ׃';

Future<void> main() async {
  final ready = await tryInitSearchEngine();
  late Directory tmp;
  late SearchEngine engine;
  late RustSearchEngineOperations ops;
  setUpAll(() async {
    tmp = await Directory.systemTemp.createTemp('probe-');
    engine = await SearchEngine.newInstance(path: tmp.path);
    final lines = [verse, 'וּרְאִיתֶם וְשָׂשׂ לִבְּכֶם', 'הָאֶבֶן מָאֲסוּ הַבּוֹנִים'];
    for (var i = 0; i < lines.length; i++) {
      await engine.addDocument(
        ordinal: i,
        title: 'זכריה',
        reference: 'זכריה ד $i',
        topics: '/תנך',
        text: lines[i],
        segment: BigInt.from(i),
        isPdf: false,
        filePath: 'zech',
      );
    }
    await engine.commit();
    ops = RustSearchEngineOperations(engine);
  });

  Future<void> probe(
    String label,
    String query, {
    SearchMode mode = SearchMode.exact,
    Map<String, Map<String, bool>> options = const {},
    int distance = 0,
    SearchMatchPolicy policy = SearchMatchPolicy.standard,
  }) async {
    final before = utils.computeHighlightRanges(
      verse,
      query,
      searchOptions: options,
      isFuzzy: mode == SearchMode.fuzzy,
      searchDistance: distance,
      matchPolicy: policy,
    ).map((r) => verse.substring(r[0], r[1])).toList();
    final request = SearchEngineRequest(
      query: query,
      facets: const [],
      searchMode: mode,
      searchOptions: options,
      distance: distance,
      anyOrder: policy.anyOrder,
    );
    final indexed = RustSearchEngineOperations.indexHighlightRequest(request);
    bool? settled;
    if (indexed != null) {
      settled = await ops.primeReaderHighlightPattern(
        indexed,
        policy.querySemantics,
        isVisible: () => true,
      );
    }
    final after = utils.computeHighlightRanges(
      verse,
      query,
      searchOptions: options,
      isFuzzy: mode == SearchMode.fuzzy,
      searchDistance: distance,
      matchPolicy: policy,
    ).map((r) => verse.substring(r[0], r[1])).toList();
    // ignore: avoid_print
    print('[PROBE] $label q="$query" mode=$mode indexed=${indexed != null} '
        'settled=$settled fallback=$before primed=$after');
  }

  test('smart search', () async {
    for (final mode in [SearchMode.fuzzy, SearchMode.exact]) {
      for (final q in ['שמחו וראו', 'ושמחו וראו', 'וראו', 'ראו', 'אבן', 'עיני יקוק', 'שמח']) {
        final results = await ops.searchSmartLexical(SearchEngineRequest(
          query: q, facets: const [], searchMode: mode, limit: 10));
        // ignore: avoid_print
        print('[SMART] mode=$mode q="$q" n=${results.length} '
            '${results.map((r) => '${r.reference}: ${r.text}').join(' | ')}');
        final policy = SearchMatchPolicy.smart;
        final ranges = utils.computeHighlightRanges(verse, q,
            isFuzzy: mode == SearchMode.fuzzy, matchPolicy: policy)
          .map((r) => verse.substring(r[0], r[1])).toList();
        // ignore: avoid_print
        print('[SMART-PREVIEW] mode=$mode q="$q" painted=$ranges');
      }
    }
  }, skip: !ready);

  test('probe', () async {
    final typo = {'וראו_0': {'שגיאות כתיב': true}};
    await probe('plain one word', 'וראו');
    await probe('plain two words', 'וראו את');
    await probe('plain phrase', 'ושמחו וראו את האבן');
    await probe('typo exact', 'וראו', options: typo);
    await probe('typo exact misspelled', 'וראוו', options: {'וראוו_0': {'שגיאות כתיב': true}});
    await probe('typo misspelled ozen', 'האבנ', options: {'האבנ_0': {'שגיאות כתיב': true}});
    await probe('typo 2 words', 'האבן הבדל', options: {'האבן_0': {'שגיאות כתיב': true}, 'הבדל_1': {'שגיאות כתיב': true}});
    await probe('prefix exact', 'אבן', options: {'אבן_0': {'קידומות דקדוקיות': true}});
    await probe('maleh', 'משוטטים', options: {'משוטטים_0': {'כתיב מלא/חסר': true}});
    await probe('maleh2', 'משטטים', options: {'משטטים_0': {'כתיב מלא/חסר': true}});
    await probe('fuzzy', 'וראו את האבן', mode: SearchMode.fuzzy);
    await probe('fuzzy d1', 'וראוו', mode: SearchMode.fuzzy, distance: 1);
    await probe('smart', 'שמחו וראו', mode: SearchMode.fuzzy, policy: SearchMatchPolicy.smart);
    await probe('advanced typo', 'זרבבל', mode: SearchMode.advanced, options: {'זרבבל_0': {'שגיאות כתיב': true}});
    await probe('nikud option', 'וראו', options: {'וראו_0': {'ניקוד': true}});
    for (final mode in [SearchMode.exact, SearchMode.advanced, SearchMode.fuzzy]) {
      final req = SearchEngineRequest(query: 'האבן ושמחו', facets: const [], searchMode: mode, distance: 5, anyOrder: true, limit: 5);
      final res = mode == SearchMode.fuzzy ? await ops.searchFuzzy(req) : mode == SearchMode.exact ? await ops.searchExact(req) : await ops.searchAdvanced(req);
      final indexed = RustSearchEngineOperations.indexHighlightRequest(req);
      if (indexed != null) await ops.primeReaderHighlightPattern(indexed, SearchQuerySemantics.regular, isVisible: () => true);
      for (final line in [false, true]) {
        final r = utils.computeHighlightRanges(verse, 'האבן ושמחו', isFuzzy: mode == SearchMode.fuzzy, searchDistance: 5,
          matchPolicy: const SearchMatchPolicy(anyOrder: true), isSearchResultLine: line).map((x) => verse.substring(x[0], x[1])).toList();
        // ignore: avoid_print
        print('[ANY] mode=$mode found=${res.length} ${res.map((e) => e.text).join('|')} resultLine=$line painted=$r');
      }
    }
    await probe('holy', 'עיני יקוק');
    await probe('nikud typed', 'וְרָאוּ');
    await probe('nikud typed opt', 'וְרָאוּ', options: {'וְרָאוּ_0': {'ניקוד': true}});
    await probe('maqaf', 'את־האבן');
    await probe('quotes', '"ושמחו וראו"');
    await probe('fuzzy quotes', '"ושמחו וראו"', mode: SearchMode.fuzzy);
    await probe('distance', 'ושמחו האבן', distance: 3);
    await probe('fuzzy anyorder', 'האבן ושמחו', mode: SearchMode.fuzzy, policy: const SearchMatchPolicy(anyOrder: true));
    await probe('exact anyorder', 'האבן ושמחו', distance: 5, policy: const SearchMatchPolicy(anyOrder: true));
    await probe('partial', 'שמח', options: {'שמח_0': {'חלק ממילה': true}});
    await probe('typo+partial', 'שמחו', options: {'שמחו_0': {'חלק ממילה': true, 'שגיאות כתיב': true}});
  }, skip: !ready);
}
```
</details>
