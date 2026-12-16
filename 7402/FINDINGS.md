# 7402 — NOT READY: the Tur → Turei Zahav (Choshen Mishpat) COMMENTARY links are correct; no generator change is proposed

## What the release has (v43-20261212161059, seforim-schema7.db, sha256 a571e895…b99a)
| source → target | connection | baseProvenance | links |
|---|---|---|---|
| טור (380) → טורי זהב על שו"ע חושן משפט (3842) | COMMENTARY | 0 | 316 |
| טור → הגהות רבי עקיבא איגר על שו"ע חו"מ (3852) | COMMENTARY | 0 | 4 |
| טור → הגהות אמרי ברוך על שו"ע חו"מ (3861) | COMMENTARY | 0 | 3 |
| טור → ט"ז יו"ד (3841) | OTHER 5, QUOTATION 1 | 0 | 6 |
| טור → ט"ז אבה"ע (3840) | OTHER | 0 | 5 |

The YD/EH links that were COMMENTARY in v41 are already OTHER in v43 (they are blank-typed Sefaria rows; nothing to do).
`book_base_text` of 3842 = only 385 (שו"ע חו"מ).

## Where the 316 come from
Sefaria's own `links*.csv` of the pinned export (`2026-12-11_03-13-48688316753-1`) types exactly 316 rows
`"Tur, Choshen Mishpat N:s" ↔ "Turei Zahav on Shulchan Arukh, Choshen Mishpat N:k"` as `commentary`.
The generator keeps the type; the Taz declares only the SA as base, so step (1) of `resolveDirectionalConnectionTypesForMeta` does not fire,
and step (2) (dependence asymmetry: Tur has none, Taz is `Commentary`) orients Tur → Taz. Step (2) dates from 521838d6 (2026-05-20) — not a recent regression.

## Why these links are right (the content)
The Turei Zahav on **Choshen Mishpat** comments on the Tur and the Beit Yosef as well as on the Shulchan Arukh, and Sefaria's 316 rows point exactly at those comments:
* Of the 316 Taz lines linked from the Tur, **152 (48 %)** open with a lemma that names the Tur / רבינו / ב"י / השמטות
  (`(עוד כ' הטור ס"ח)` ↔ טור חו"מ לט, ח; `(בטור סי"ג)` ↔ טור קכו, יג; `[דבטור כ' רבינו] בסי"ב` ↔ טור קנג, יב; `(בהשמטות סעיף ז' בטור)` ↔ טור יג, ז).
  Of the other 1,581 Taz CM lines only **19 (1 %)** do.
* **266 of the 316** Taz lines have **no** COMMENTARY link from the Shulchan Arukh at all: the Tur link is their only anchor.
* The RAE (4) and Imrei Barukh (3) rows are glosses on exactly those Taz-on-Tur comments (`[ט"ז ד"ה בטור כתב]`, `(ט"ז) סל"ח בד"ה בטור`).
* The maintainers' own current code says the same: `demoteOtherBavliTractateLinks` (8e705f64, on `otzaria` after the release) — "Do not extend this to Tanakh/Halakha … (e.g. Turei Zahav directly explains the Tur)".

Scripts: `scripts/lemma2.py`, `scripts/sample7402.py` (read-only queries on the release DB).

## The rule that was written and measured (kept only for the record)
`fix-7402-NOT-RECOMMENDED.patch` (2 commits, test first; applies cleanly on `otzaria` 1ccca151): a `commentary` row between the Tur and a dependant that declares its own bases without the Tur
is stored RELATED. Measured on the release DB before building: exactly 3 pairs / 323 links (the table above), nothing else.
Broader rules were measured and rejected: "COMMENTARY only if source ∈ book_base_text" = 470 pairs / 72,762 links (Mizrachi, Gur Aryeh, Siftei Chachamim, Maharam Schiff… all legitimate, density-chained);
"primary source oriented only by dependence" = 324 pairs / 15,839 links (incl. Sifra → Malbim, kept on purpose by 744e1517).
Applying even the narrow rule would remove the Taz from the Tur's commentator panel for 316 comments that really are on the Tur, and leave 266 of them with no base anchor. **So it is not proposed, and v2 was built without it.**

## What remains for the issue
The issue is a presentation question, not bad data: the Taz on Choshen Mishpat legitimately appears among the Tur's commentators. If the maintainers want it shown differently
(e.g. only the comments whose lemma names the Tur), that needs a decision by them; the data supports the current behaviour.
