# Otzaria/otzaria#6805 — root cause of the `%` in בית יוסף

## Release v41-20261126162443 — exact inputs (from its `build_provenance.json`)

| input | value |
|---|---|
| SeforimLibrary `source_commit` | `adb91b287dc6085d702819ff9a20d14d6da666bc` (2026-11-23) |
| Sefaria export (`Otzaria/SefariaExport`) | tag `2026-11-26_17-15-45846886986-1`, archive sha256 `6c6a7adbc821d762b76ca7fb5308f22fe13c78c67b5ecf07fa682edcf719a01c`, release_metadata sha256 `0d8b4158…dbfd9` |
| Otzaria library (`Otzaria/otzaria-library`) | tag `library-links-45855761113-1-b51a108cbb20`, target commit `b51a108cbb20148e8b824c8295e89baa5dd19a8c`, `otzaria_latest.zip` sha256 `7aa72f6b1ccd5245962c36f1d734f4c8abab581e8b5b600d2a97029804005289` |
| ForDB | tag `fordb-sha256-a2500c01df616af2dd107963ffb752fefa7f5d50d96653fb2e35a4174ec52097` (`fordb_latest.zip`, same sha256) |

All three archives were downloaded from the releases and their sha256 checked against the provenance; the Otzaria archive's `manual_links_lineage.json` pairs with the same Sefaria tag / run 45846886986 / archive sha (the same check `delta-real-diff-test.yml` runs).

## Where the `%` enters: it is already in Sefaria's text

The book in the DB (id 3900, source Sefaria) is built by SeforimLibrary's Sefaria importer straight from the export (`json/Halakhah/Tur/Commentary/Beit Yosef/merged.json` + the per-version files). Beit Yosef is **not** in the Otzaria txt source (`otzaria_latest.zip` has no `בית יוסף*.txt`), so otzaria-library's `sefariaToOtzaria/סקריפטים/from_export` (export.py / utils.py) is not on this book's path at all.

`%` count per file of the v41 export:

| file (`json/Halakhah/Tur/Commentary/Beit Yosef/`) | `%` in text | segments |
|---|---|---|
| `Tur Choshen Mishpat Vilna, 1923.json` (versionTitle `Tur Choshen Mishpat: Vilna, 1923`, status `locked`, source NLI NNL_ALEPH001935970) | **258** | 116 |
| `Tur Even HaEzer, Vilna, 1923.json` (status `locked`) | **3** | 3 |
| `Tur Orach Chaim, Vilna, 1923.json` | 0 | 0 |
| `Tur Yoreh Deah, Vilna, 1923.json` | 0 | 0 |
| `merged.json` (what the importer reads) | **261** | **119** |

= exactly the 261 `%` in 119 lines seen in the released DB (116 חו"מ + 3 אה"ע).

Raw export text (JSON-escaped, unchanged):

```
json/Halakhah/Tur/Commentary/Beit Yosef/Tur Choshen Mishpat Vilna, 1923.json
  text["Choshen Mishpat"][27][21][0]  (חו"מ כח, כב):  … ולא יאכל הלה וחדי עד כאן לשונו: (%כא וכן כתב רי\"ו). וכתב הרשב\"א בתשובה …
  text["Choshen Mishpat"][175][3][0]  (חו"מ קעו, ד):  … ודברי העיטור כתובים בהגהות מרדכי דבתרא: [%א] כתב הריב\"ש בסימן תע\"ו …
  text["Choshen Mishpat"][45][33][0]  (חו"מ מו, לד):  … וזה דעת מורי הרא\"ה וזה נראה לי (%טו ). ולענין מה שטוענת לאה …
json/Halakhah/Tur/Commentary/Beit Yosef/Tur Even HaEzer, Vilna, 1923.json
  text["Even HaEzer"][11][4][0]   (אה"ע יב, ה):  … וכן משמע בירושלמי ע\"כ [%א] ודע דאיתא תו במתניתין …
  text["Even HaEzer"][12][6][0]   (אה"ע יג, ז):  … וכן כתב הר\"ן בתשובה סימן ס\"פ: [%ג] שפחה שנשתחררה …
  text["Even HaEzer"][119][13][0] (אה"ע קכ, יד): … משום מאן דאמר כשר נקט לה: [(%מד\"ה נמצא עד תיבת פסול שייך לקמן בסמוך] נמצא …
```

Forms in the source (all 261): `[%<letters>]` 255 times (the printed marker letters), `(%<letters> …)` 5 times, `[(%מד"ה …]` once. Every one is a `%` directly after an opening `[` or `(` and directly before a Hebrew letter. By siman, Choshen Mishpat: 28, 46, 66, 154, 176 (55), 177–198, 202–285, 333–375, 416–417; Even HaEzer: 12, 13, 120.

### Our conversion does not add it and does not remove it

* SeforimLibrary @ `adb91b28`: `cleanSefariaLine` (`SefariaImportText.kt`) only strips newlines, legacy Otzar-HaChochma `@NN…}` markup, normalizes `<br>`, embeds images; nothing in `generator/sefariasqlite` touches `%` (the only `%` in that code is a SQL LIKE escape in `RenameCategoriesPostProcess.kt`). The importer copies the segment as is → the DB shows `%`.
* otzaria-library `sefariaToOtzaria/…/from_export` (export.py, utils.py): no `%` handling either, and not used for this book (see above).
* No ForDB file is a text-correction mechanism (ForDB holds metadata/renames/moves/banners/alt-toc/divine-name overrides only).

### What the `%` is

It is not Sefaria markup: Sefaria marks commentary anchors with `<i data-commentator=… data-order=…>` tags (which these same lines also carry) and footnotes with `<sup>/<i class="footnote">`; it has no `%` convention. A scan of the **whole** v41 export (3.6 GB of JSON, every version file) for `[%<Hebrew letter>` / `(%<Hebrew letter>` finds it in exactly two files — Beit Yosef Choshen Mishpat and Even HaEzer of the Vilna 1923 digitization — so no other Sefaria book has this pattern, and there is no case that the converter "handles differently". It is a digitizer's flag typed in front of one series of the printed bracketed marker letters (the 'מחודשים' markers identified in the issue). Orach Chaim and Yoreh Deah of the same digitization do not have it. The letters and brackets themselves are real printed text; only the `%` is noise.

The odd case אה"ע קכ, יד: `[(%מד"ה נמצא עד תיבת פסול שייך לקמן בסמוך] נמצא דבכל מקום … ובגיטין אמרי לה כשר ואמרי לה פסול) זו היא שיטת הר"ן`. The `(` is real: it opens the displaced passage that closes with `ואמרי לה פסול)` a few lines on (there is no other `(` in between, so without it the `)` is unbalanced), and the matching editor's note further down is `[*)כאן שייך ד"ה נמצא דלעיל]`. Decision: drop only the `%` → `[(מד"ה נמצא עד תיבת פסול שייך לקמן בסמוך]`.

### Is it fixed upstream at Sefaria?

Not verifiable from here: `www.sefaria.org` is blocked by this environment's network policy (HTTP 403 from the egress proxy), so the live API could not be queried. What is known: the export used by v41 is from 2026-11-26 (10 days ago) and still has all 261; both versions are `status: locked` at Sefaria (locked versions are not edited by the public, so a quick upstream fix is unlikely). A fresh export would fix it only if Sefaria edits the version; the importer fix below is harmless if they do (it becomes a no-op).

### Other `%` in the library — out of scope, not touched

| book | form | origin |
|---|---|---|
| בירת מגדל עוז | `(%%% יח)` | Otzaria txt source (`אוצריא/ספרי מוסר/אחרונים/בירת מגדל עוז/בירת מגדל עוז.txt`) |
| שערי תורת בבל | `[%]` | not found as a literal string in the Sefaria export nor in the Otzaria txt (likely an auxiliary source); unrelated form |
| פסקי הרא"ש מגילה | `(%יהודה)` | same as above; unrelated form |

None of them matches the fix's rule (book = `Beit Yosef` only), and the unit test pins that `(%%% יח)`, `[%]` and `(%יהודה)` stay as they are.
