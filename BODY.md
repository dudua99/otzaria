# 6778b — "דלעיל (דף X)" רגיל: אבחון (הכנה בלבד, בלי PR)

ראו VERDICT.md לסיכום. כאן החומר המלא.

## דוגמאות המדווח (ספריה v43)

- ספר 2162, ‏רש"י על פסחים, שורה 4554 (צד:): ‏"...והאי דנקט טמא משום דלעיל (דף צג:) אמרו להאי שינויא גבי טמא..."
  - אין לשורה אף קישור LINKER.
  - כשה-NER מחזיר את הטווח, הכללים הקיימים מקשרים אותו. ראו test_plain_relative_daf_6778.py.
- ספר 7541, ‏חידושי הראב"ד על עבודה זרה (KSK), שורה 315: ‏"...ומה שפי' בסוגיא דלעיל [מ"ה ע"ב] לריב"י..."
  - ל-KSK אין מיקום לפי כותרות "דף". ההחרגה מכוונת: line_baseline.py:572, ‏link_books.py:9685.
  - גם הדקדוק היחסי לא מקבל "[".

## מפקד (v43, ספרי "X על <מסכת בבלי>", מקושר = יש עוגן LINKER שחופף את הציון)

ציון יחסי עם סוגריים, לפי מקור, תחילית ("-" = בלי), מילה, סוג סוגריים, ומקושר או לא:

```
1810 ('MoreBooks', '-', 'לקמן', '(', False)
1764 ('KSK', '-', 'לקמן', '[', False)
1663 ('Sefaria', '-', 'לקמן', '(', True)
1456 ('KSK', '-', 'לעיל', '[', False)
1197 ('Sefaria', '-', 'לקמן', '(', False)
1130 ('MoreBooks', '-', 'לעיל', '(', False)
1083 ('Sefaria', '-', 'לעיל', '(', True)
794 ('Sefaria', '-', 'לעיל', '(', False)
603 ('DictaToOtzaria', '-', 'לעיל', '(', False)
523 ('DictaToOtzaria', '-', 'לקמן', '(', False)
403 ('MoreBooks', '-', 'לקמן', '(', True)
328 ('MoreBooks', '-', 'לעיל', '(', True)
285 ('KSK', 'ד', 'לעיל', '[', False)
270 ('Sefaria', '-', 'לקמן', '[', False)
200 ('KSK', 'ד', 'לקמן', '[', False)
185 ('KSK', '-', 'לקמן', '(', False)
177 ('Sefaria', '-', 'לעיל', '[', False)
161 ('Sefaria', 'ד', 'לעיל', '(', False)
140 ('Sefaria', 'ד', 'לקמן', '(', True)
137 ('Sefaria', 'ד', 'לקמן', '(', False)
131 ('MoreBooks', 'ד', 'לקמן', '(', False)
117 ('KSK', '-', 'לעיל', '(', False)
106 ('DictaToOtzaria', '-', 'לקמן', '(', True)
102 ('DictaToOtzaria', '-', 'לעיל', '(', True)
99 ('Sefaria', 'ד', 'לעיל', '(', True)
96 ('KSK', 'ו', 'לקמן', '[', False)
86 ('Sefaria', 'ו', 'לקמן', '(', True)
81 ('MoreBooks', 'ד', 'לעיל', '(', False)
59 ('DictaToOtzaria', 'ד', 'לעיל', '(', False)
56 ('Sefaria', 'ו', 'לקמן', '(', False)
56 ('DictaToOtzaria', 'ד', 'לקמן', '(', False)
56 ('KSK', 'ו', 'לעיל', '[', False)
49 ('MoreBooks', 'ד', 'לקמן', '(', True)
43 ('Sefaria', 'ד', 'לעיל', '[', False)
36 ('MoreBooks', 'ו', 'לקמן', '(', False)
35 ('MoreBooks', 'ו', 'לעיל', '(', False)
31 ('Sefaria', 'ו', 'לעיל', '(', True)
30 ('Sefaria', 'ד', 'לקמן', '[', False)
22 ('MoreBooks', 'ד', 'לעיל', '(', True)
22 ('KSK', 'ד', 'לעיל', '(', False)
```

## מדגם 30 (Sefaria, ‏"[וד]?לעיל (דף X)" לא מקושר, seed 6778)

```
Counter({True: 768, False: 662})
2162 4554 רש"י על פסחים, צד:, ט, א | ום דלא מצי אכיל לאורתא והכי נמי אין דרך רחוקה לערל והאי דנקט טמא משום דלעיל (דף צג:) אמרו להאי שינויא גבי טמא וכיון דער
2987 3456 רשימות שיעורים על בבא קמא, ק:, נא |  אדם המזיק, ולכן אין נ"מ בין אומן להדיוט ובין בחנם לבשכר. עיין בסוגיא לעיל (דף צט:).
2037 49 פסקי הרא"ש על סוכה, א, כא, א | ו מקבל טומאה וגידולו מן הארץ מסככין בו. אם היה סיכוך הרבה מהן אוקימנא לעיל (דף ט:) כשחבטן דאי לאו הכי היה מצטרף סכך פ
2054 497 פסקי הרא"ש על חולין, ח, לו, א | ה לאסור העופות מטעם זה. דלמה לא נאמר דם מישרק שריק במליחה  כמו בצלייה דלעיל (דף קיא.) אע"פ שבדגים אין אנו אומרים דשריק ד
2983 1273 רשימות שיעורים על קידושין, יב., ו | וזה גם הביאור בהשו"ט לעיל (ח.) לגבי שחרור עבד עברי, דהגמ' שם עוסק
1904 197 תוספות על ראש השנה, טו:, א, א | א – אית דגרסי אתרוג אחר חנטה בין למעשר בין לשביעית דסברי לה השתא כר"א דלעיל (דף יד:) ולא נראה דבהדיא מוכח בפ' לולב הגזו
2184 6935 רש"י על חולין, קכט:, ו, א | ודלמא - לעולם בני קבולי טומאה נינהו וטעמא דר"ש אי כדרבא דמפרש לעיל (דף קכז:) טעמא דר"ש משום דאין בהמה נעשית יד 
1923 935 תוספות על בבא בתרא, פה:, ג, א | מקום ללוקח שיקנה מה שהוא מוכר לו וא"ת ואמאי לא פשיט מהא דאמר ר' יוחנן לעיל (דף פד:) מדד והניח ע"ג סימטא קנה ואסיק לעיל
2051 72 פסקי הרא"ש על ברכות, ב, יג, ב |  לפי שאין דעתו מיושבת עליו. הא לאו הכי מצי להתפלל. ולא דמי להא דאמרי' לעיל (דף י:) לא יעמוד אדם לא ע"ג כסא ולא ע"ג שר
2041 489 פסקי הרא"ש על כתובות, ט, א, ב | פלו לה בעודה ארוסה וקשה דא"כ אפילו אם לא כתב לה נמי מכרה קיים דהא תנן לעיל (דף עח.) עד שלא נשאת ונשאת רבן גמליאל אומר 
2554 305 בן יהוידע על יומא, עו:, ד | ות הפוכות כמו כֶּשֶׂב כֶּבֶשׂ שִׂמְלָה שַׂלְמָה וכמו שאמרו מהרש"א ז"ל לעיל (עה:) במאמר אַל תִּקְרִי 'שָׁטוֹחַ', אֶל
1916 714 תוספות על קידושין, סח:, ב, א | יעקב מאורלינ"ש ואימא ה"מ לכתחילה אבל בדיעבד תפסי בה קידושין דכה"ג אמר לעיל (דף סז.) גבי לא יקח איש את אשת אביו ותירץ מ
2983 4448 רשימות שיעורים על קידושין, עח., ד |  ורש"י ביאר דאע"פ דהפסוק דלא יחלל כתוב רק אצל כה"ג, מ"מ מכיון דבסוגיא לעיל (עז:) אמרינן דגמרי מהדדי, דמה כה"ג זרעו 
1907 86 תוספות על שבת, ז., ו, א | ינה וכותל ד' על ד' דכיון שרואה את הקרקע חשיב כמונח ע"ג קרקע וקשה לר"י דלעיל (דף ד.) כי פריך אמתניתין דפשט ידו והא בעיא
1901 321 תוספות על מועד קטן, כז., א, א |  שלא היה יודע לישב בביתו שיכול לשומרה או שמא הקונטרס ר"ל משום דאמרינן לעיל (דף כג.) שבת ראשונה אינו יוצא מפתח ביתו וזה
1925 1394 תוספות על בבא קמא, קח., ט, ב | חר שבועה שניה ומיהו תימא מאי קמבעיא ליה לרב פפא הא מתניתין היא דמייתי לעיל (דף קו.) השביע עליו ה' פעמים בין בפני ב"ד ב
1920 896 תוספות על בבא מציעא, עח., ה, ב | הוחמה בהר פטור - וא"ת למ"ד לעיל (דף מב.) תחילתו בפשיעה וסופו באונס חייב אמא
2983 2885 רשימות שיעורים על קידושין, מא:, מ | ביארנו את הדחייה לפי המ"ד דכהני שלוחי דרחמנא נינהו, דהוא מסקנת הסוגיא לעיל (כג:). אמנם נראה מרהיטת לשון הגמ' דקאי ל
2038 38 פסקי הרא"ש על עירובין, א, יז, א | כו יותר על רחבו ובתים וחצירות פתוחות לתוכו. רש"י פי' כאן בית לכל חצר. ולעיל (דף ה.) ולקמן פרק הדר (דף עד.) פי' שני בתי
1918 751 תוספות על יבמות, נט., יד, ב |  קנס דהא לעריות וחייבי לאוין וחייבי עשה ואשה לבעלה ויבמה מצרכינן קראי לעיל (דף נה.) לרבות העראה וכן משמע מתוך הך דשמעת
2987 3180 רשימות שיעורים על בבא קמא, צה:, ז | יש דעת גזלן לקנות. אך נראה שאין מזה ראייה לקנין שינוי. ועיין בשיעורים לעיל (דף סו:) ד"ה אינו רוצה לקנות.
1959 4508 רשב"ם על בבא בתרא, קכה:, ז, א | לאשמועינן דלא ירית דהא כולי עלמא מודו דלא ירית כדילפינן מקראי בפירקין דלעיל (ד' קיג.) מדכתיב בגבעת פנחס בנו דרב הונא לא 
1959 5614 רשב"ם על בבא בתרא, קנ., א, ב | ולא עשו מטלטלי שיור אצל כתובה - דתנן גבי דההיא במס' פאה ובפרקין דלעיל (דף קלב.) מייתינן לה ופרשינן לה הכותב נכסיו 
2156 287 רש"י על שבת, ח., ז, ב | מאי - גבי רה"י דעשרה תניא לעיל (דף ו.) עומקה כגובהה דקתני חריץ עמוק י' ור
2379 142 נימוקי יוסף על בבא קמא, ד:, יג | ו] כן פרש"י ז"ל וכתב הרא"ש ז"ל טעם לסייע פרש"י ז"ל וז"ל ואע"ג דאמרינן לעיל (דף ז.) ישיב לרבות שוה כסף ככסף ואי אית לי
2038 17 פסקי הרא"ש על עירובין, א, ז, א |  בעשר אע"ג דליכא גדודי. ופסק ר"מ ז"ל דהלכתא כרב הונא מדפריך סתמא דגמ' לעיל (דף ה:) מה לחצר שכן פרצתה בעשר תאמר במבוי 
1903 294 תוספות על סוכה, ל., ב, ב | י יאוש קני אמאי חייב שלו הוא טובח שלו הוא מוכר דכי האי גוונא דייק התם לעיל (דף סז:) רב ששת אמילתיה דרב דקאמר כי ניים ו
1935 149 תוספות על חולין, יד., א, א |  במזיד היאך שחיטתו כשרה והא מומר לחלל שבתות אסור לאכול משחיטתו כדמוכח לעיל (דף ה.) ועוד דבגמ' בעי לאוקומי במזיד ורבי 
2045 103 פסקי הרא"ש על בבא קמא, ג, י, ב | כתא כר"ל בהא דקאמר בעטה מהלכת ברבוצה פטורה. אלא כרבא דהוא בתראה דקאמר לעיל (דף כד:) בההיא חיובי מחייבינן [דא"ל] נהי דא
1914 1206 תוספות על כתובות, פט:, ה, ג | א כתב לה וא"ת כיון דבמקום שכותבין הוא ניחוש שמא אח"כ כתב דהא בריש פ"ב לעיל (דף טז:) חיישי' להכי דמוקמינן הא דקתני בברי
```

שיפוט: בכ-26 מהשורות היעד הוא הגמרא של אותה מסכת. החריגות:
- "מהרש"א ז"ל לעיל (עה:)".
- "התם לעיל (דף סז:)" בסוכה, שהיא מסכת אחרת. הדף מעבר לסוף המסכת.
- נימוקי יוסף, שמסודר לפי דפי הרי"ף.
- "בשיעורים לעיל (דף סו:) ד"ה".

הווטו הקיים אמור לדחות את כולן.

## patch הבדיקה (LinkerToOtzaria, על main 66ea4b1)

```diff
From af5ab25b49396d8c1af194a9e4dc280d4d729596 Mon Sep 17 00:00:00 2001
From: dudua99 <99@9900.co.il>
Date: Wed, 16 Dec 2026 08:33:26 +0000
Subject: [PATCH] =?UTF-8?q?=D7=91=D7=93=D7=99=D7=A7=D7=94:=20"=D7=93=D7=9C?=
 =?UTF-8?q?=D7=A2=D7=99=D7=9C=20(=D7=93=D7=A3=20X)"=20=D7=A8=D7=92=D7=99?=
 =?UTF-8?q?=D7=9C=20=D7=9E=D7=A7=D7=95=D7=A9=D7=A8=20=D7=90=D7=97=D7=A8?=
 =?UTF-8?q?=D7=99=20=D7=94-NER;=20=D7=A6=D7=95=D7=A8=D7=AA=20=D7=A1=D7=95?=
 =?UTF-8?q?=D7=92=D7=A8=D7=99=D7=99=D7=9D=20=D7=9E=D7=A8=D7=95=D7=91=D7=A2?=
 =?UTF-8?q?=D7=99=D7=9D=20=D7=9C=D7=90=20(#6778)?=
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 tests/test_plain_relative_daf_6778.py | 44 +++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 tests/test_plain_relative_daf_6778.py

diff --git a/tests/test_plain_relative_daf_6778.py b/tests/test_plain_relative_daf_6778.py
new file mode 100644
index 0000000..b41bdb0
--- /dev/null
+++ b/tests/test_plain_relative_daf_6778.py
@@ -0,0 +1,44 @@
+"""Otzaria/otzaria#6778 (13.12): plain "דלעיל (דף X)" after the NER.
+
+The reporter's Rashi on Pesachim 94b line reads "משום דלעיל (דף צג:) אמרו".
+Once the NER returns that span, the existing relative recovery links it to the
+source's own tractate, whatever the entity classification or resolver result.
+Library v43 has no link there, so the miss is before these rules.
+"""
+import unittest
+
+import test_chapter_daf_recovery as helpers
+
+
+class PlainRelativeDafTest(unittest.TestCase):
+    records = helpers.ChapterDafRecoveryTest.records
+
+    def setUp(self):
+        helpers.ChapterDafRecoveryTest.setUp(self)
+
+    def test_plain_relative_word_with_a_daf_links_the_own_tractate(self):
+        for before, anchor, after in (
+            ('והאי דנקט טמא משום ', 'דלעיל (דף ג:', ') אמרו להאי שינויא גבי טמא'),
+            ('וההיא ', 'דלעיל (דף ג:', ') מכניס פירות'),
+            ('וקשה ', 'לעיל (דף ג:', ') אמרינן'),
+        ):
+            word = anchor.split(' ')[0]
+            for kind in ('RELATIVE', 'NAMED'):
+                for refs in ((), ('Shevuot 3b',), ('Rashi on Shevuot 3b',)):
+                    with self.subTest(text=before + anchor, kind=kind, refs=refs):
+                        rows = self.records(before + anchor + after, anchor,
+                                            [(kind, word), ('NUMBERED', 'דף ג:')], refs=refs,
+                                            source='Rashi on Shevuot 36b:1:1')
+                        self.assertEqual([r.target_ref for r in rows], ['Shevuot 3b'])
+
+    def test_bracketed_address_is_not_a_relative_anchor(self):
+        # KSK's "דלעיל [מ"ה ע"ב]": the relative grammar opens only "(".
+        anchor = 'דלעיל [ג ע"ב'
+        rows = self.records("ומה שפי' בסוגיא " + anchor + '] לריב"י', anchor,
+                            [('RELATIVE', 'דלעיל'), ('NUMBERED', 'ג ע"ב')],
+                            source='Rashi on Shevuot 36b:1:1')
+        self.assertEqual(rows, [])
+
+
+if __name__ == '__main__':
+    unittest.main()
-- 
2.43.0

```

הסקריפטים של המפקד והמדגם (python3, ‏zstandard, קורא את seforim.db של v43):

```python
import sqlite3, re, sys, zstandard, collections, json, html
db = sqlite3.connect('/home/user/lib43/seforim.db')
d = zstandard.ZstdCompressionDict(db.execute('select dict from zstd_dict').fetchone()[0])
dec = zstandard.ZstdDecompressor(dict_data=d)
def text(blob):
    if isinstance(blob, str): return blob
    return dec.decompress(blob, max_output_size=50_000_000).decode('utf-8')
# Bavli tractates = books in categories 13..18 (sedarim) that are base (sourceId Sefaria, no dependence)
tractates = {t for (t,) in db.execute("select title from book where categoryId in (13,14,15,16,17,18) and dependenceType is null")}
print('tractates', len(tractates), file=sys.stderr)
books = []
for bid, title, src, dep in db.execute("select b.id,b.title,s.name,b.dependenceType from book b join source s on s.id=b.sourceId"):
    m = re.fullmatch(r'(.+?) על (.+)', title)
    if m and m.group(2) in tractates:
        books.append((bid, title, src, dep, m.group(2)))
print('books', len(books), collections.Counter(b[2] for b in books), file=sys.stderr)
DAF = r'(?:דף\s+|ד[\'׳]\s*)?(?:[א-ת]{1,3}|[א-ת]{1,2}["״][א-ת])(?:\s*[.:]|\s+ע["״][אב]|\s*,\s*[אב])'
RE = re.compile(r'(?<![א-ת"״\'׳])(?P<w>[וד]?(?:לעיל|לקמן))\s*(?P<o>[(\[])\s*(?P<a>' + DAF + r')\s*[)\]]')
TAG = re.compile(r'<[^>]*>')
stats = collections.Counter(); samples = collections.defaultdict(list)
for bid, title, src, dep, tr in books:
    anchors = collections.defaultdict(list)
    for lid, s, e in db.execute("select l.sourceLineId, la.charStart, la.charEnd from link l join link_anchor la on la.linkId=l.id and la.side=0 where l.sourceBookId=? and l.connectionTypeId=15", (bid,)):
        anchors[lid].append((s, e if e is not None else s+1))
    for lid, idx, blob in db.execute("select l.id, l.lineIndex, lc.content from line l join line_content lc on lc.id=l.id where l.bookId=?", (bid,)):
        raw = text(blob)
        if 'לעיל' not in raw and 'לקמן' not in raw: continue
        vis = html.unescape(TAG.sub('', raw))
        for m in RE.finditer(vis):
            linked = any(s < m.end() and e > m.start() for s, e in anchors.get(lid, ()))
            key = (src, m['w'][0] if m['w'][0] in 'וד' else '-', m['w'].lstrip('וד'), m['o'], linked)
            stats[key] += 1
            if len(samples[key]) < 40:
                samples[key].append((bid, idx, title, vis[max(0,m.start()-60):m.end()+40]))
for k, v in sorted(stats.items(), key=lambda kv: -kv[1]):
    print(v, k)
json.dump({repr(k): v for k, v in samples.items()}, open('samples.json', 'w'), ensure_ascii=False, indent=0)
```
