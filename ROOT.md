# 7399 — where the bold comes from, and whether a re-conversion brings it back

Book: `National-LibraryToOtzaria/ספרים/אוצריא/הלכה/משנה תורה/מפרשים/דרך המלך (ראפפורט).txt`.
Fix under test: `dudua99/otzaria-library` `fix/derech-hamelech-bold-7399` @ `19800ed7` (one commit on `Otzaria/otzaria-library` main `4aedbcb8`).

## The fix itself (checked here)
* One file, 1250 lines before and after, 336 lines changed. sha256 before `b92f0f1c…7654` (= the file in v43's packaged tree and its `files_manifest.json` hash), after `47231fc0…f637e`.
* Tags stripped (`s/<[^>]*>//g`), both versions are byte-identical (sha256 `4857f67c…60f5`). Only `<b>`/`</b>` moved: 2115 → 1326 pairs; `<span>` 41 = 41; no other tag changes.
* 386 long-commentary entries `<b>[א] </b><b>ד"ה.</b><b> body</b>` → `<b>[א] ד"ה.</b> body` (several entries can share one line), 19 bold gray glosses `<span style="color:#999"><b>הג"ה. gloss</b></span>` → `<b>הג"ה.</b> gloss` (all marker forms: `הג"ה.`, `* הג"ה.`, `הג"ה.*`, `הג"ה*`, `הג"ה *`), 17 `</span><b> body</b>` → `</span> body`. The 22 glosses that were never bold and the short commentary (`<b>וחי בהם.</b> …`) are untouched.
* The two `post_convert_fixes.tsv` rows of this book (author line, `\\נשאת`) are still applied (`post_convert_fixes.py --check`: 0 problems for this book; the 4 problems it reports are other books and are the same on `4aedbcb`).

## Where the bold comes from, and the converter side
The converter lives in a private repository, so its details and the converter-side fix were removed from this public branch; the coordinator keeps them locally.

In short: the bold is already in the source site's markup, and the conversion passes it through. The bold body was there in the book's first conversion (otzaria-library `a155adb0`, 2026-06-30), so it is not a side effect of `e7a1f8b4` ("ציטוטי הרמב"ם מודגשים ולא נטויים"), which only turned the dibbur hamatchil's `<i>` into `<b>` and so made the whole passage read as one bold block. A re-conversion would bring the bold back, so a converter-side fix is needed in addition to this library fix.

## The same leak in other NLI books (scan of all 271 books in `National-LibraryToOtzaria/ספרים`)
`stageA/three_span_pattern.tsv`: count of `<b>marker</b><b>dh ≤150</b><b>body ≥300 chars</b>` and of fully bold gray glosses ≥300 chars, per book. `stageA/long_bold_scan.tsv` / `long_bold_classified.tsv`: every bold run > 500 chars of text, by shape.

| book | 3-span bold body | note |
|---|---|---|
| דרך המלך (ראפפורט) before the fix | 380 (+10 gray glosses ≥300) | this issue; 47.9% of the book's text was bold |
| הר בשן | 64 | same leak: `<b>א') </b><b>dh.</b><b> עיין במהר"י קורקוס…</b>` (24.5% bold) |
| תמר שלמה | 29 | same leak: `<b>א) </b><b>dh.</b><b> יש לעיין…</b>` (30.9% bold) |
| תבונה | 20 | mixed: `<b>וז"ל </b><b>Rambam quote</b>` (legit) and commentary in bold after it |
| משנה כסף | 19 | first word + Rambam quote; needs review |
| מעשה רב (הכהן) 9, שלל דוד 8, טורי אבן רוקח 7, טהרת ישראל 7, הלכה למשה 6, ביאור חדש מספיק 6, … 18 more with 1–4 | | mostly `וז"ל`/`ומ"ש`/`השגת הראב"ד` + a long quote; needs review |

No other book has the bold gray gloss. Recommendation: fix 7399 now. Treat הר בשן and תמר שלמה as separate follow-ups (markers `א')` / `א)`).
