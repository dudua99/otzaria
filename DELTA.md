# lib7399 — delta v1 → v2 (v43 inputs; v2 = v1 + the fixed book file)

`producePatchAndVerify` (SeforimLibrary `beabce5f`): **✅ Patch apply verified: target hash matches new** (`d54a70cc…b8cb`). patch.db 1,622,016 B → 788,044 B zstd (L22). upserts 1349, deletes 1347.

## patch.db, rows per table (every non-empty table)
| table | rows | what |
|---|---|---|
| upsert_book | 1 | book 6016 `דרך המלך (ראפפורט)` (contentHash changes) |
| upsert_schema_meta | 1 | db_version 1→2 |
| delete_line / upsert_line | 336 / 336 | the 336 changed lines of book 6016: old ids 4251584…4252826 → new ids 8052627…8052962; bookId, lineIndex, heRef, tocEntryId, charCount identical |
| delete_line_content / upsert_line_content | 336 / 336 | same 336 lines; old/new content == the book file line before/after the fix (336/336), tag-stripped text identical (336/336) |
| delete_line_toc / upsert_line_toc | 336 / 336 | same tocEntryId under the new line id |
| delete_link / upsert_link | 336 / 336 | links from Mishneh Torah books 296–325 to those lines; identical after remapping the line id (336/336), new link ids |
| delete_link_range / upsert_link_range | 1 / 1 | one range link whose link id changed (endLineId 4251604 unchanged) |
| delete_link_coverage / upsert_link_coverage | 2 / 2 | the 2 coverage rows of that range link (lines 4251603/4251604) under the new link id |
| stat1_snapshot | 99 | standard sqlite_stat1 snapshot shipped with every patch |
| patch_meta | 4 | schema_version 4, from 1, to 2 |

Every other table: 0 rows. The patch's deleted/upserted line and link id sets equal exactly the ids found by the direct SQL comparison.

Why new ids: Otzaria lines are keyed on their content (SeforimLibrary DELTA_UPDATE_WORKFLOW.md §1.1, "If a row's content changes, only that row gets a new id"), so each edited line is a delete + insert, and the rows keyed on its id (line_toc, link, and through the link id link_range/link_coverage) follow. The other 915 lines of the book keep their ids.

## Direct SQL comparison of the uncompressed DBs (every table, every column)
`stageC/cmpdb_v1_v2.log` (counts), `stageC/analyze2.out` (row-by-row check): nothing unexpected. Besides the rows above, only `sqlite_stat4` ANALYZE samples differ (98 rows, indexes of line/link/link_range/link_coverage/book_acronym). They are not shipped (the patch carries stat1_snapshot).

## Sample rows (line / line_content)
| lineIndex | heRef | line id v1 → v2 | before (first 160 chars) | after (first 160 chars) |
|---|---|---|---|---|
| 7 | דרך המלך (ראפפורט) 8 | 4251584 → 8052627 | `<b>[א] </b><b>יעבור ואל יהרג.</b><b> עי' בס' משנת חכמים אות ב' מהל' עכו"ם שהעלה דלמאי דקיי"ל חייבי מיתות שוגגין פטורים מן התשלומין ואם גנב וטבח ומכר בשבת פטור מ` | `<b>[א] יעבור ואל יהרג.</b> עי' בס' משנת חכמים אות ב' מהל' עכו"ם שהעלה דלמאי דקיי"ל חייבי מיתות שוגגין פטורים מן התשלומין ואם גנב וטבח ומכר בשבת פטור מד' וה' אם ` |
| 10 | דרך המלך (ראפפורט) 11 | 4251587 → 8052628 | `<b>[א] </b><b>וג"ע.</b><b> בקצר הבאתי שיטת התוס' דאף דאשה חשיבא קרקע עולם מ"מ אם אנסה האונס שתבעל לו ע"י מעשה מחוייבת למסור עצמה, וכ"ה דעת התוס' יבמות דף נ"ג ד"` | `<b>[א] וג"ע.</b> בקצר הבאתי שיטת התוס' דאף דאשה חשיבא קרקע עולם מ"מ אם אנסה האונס שתבעל לו ע"י מעשה מחוייבת למסור עצמה, וכ"ה דעת התוס' יבמות דף נ"ג ד"ה אין אונס` |
| 13 | דרך המלך (ראפפורט) 14 | 4251590 → 8052629 | `<b>[א] </b><b>אפי' על אחת משאר מצוות.</b><b> בקצר הבאתי דברי הר"ן שבת דהא דמחוייב בשעת הגזירה למסור עצמו דוקא אם אנסוהו לעבור על ל"ת אבל אם גזרו לעבור על מ"ע כי` | `<b>[א] אפי' על אחת משאר מצוות.</b> בקצר הבאתי דברי הר"ן שבת דהא דמחוייב בשעת הגזירה למסור עצמו דוקא אם אנסוהו לעבור על ל"ת אבל אם גזרו לעבור על מ"ע כיון שאינו ע` |
| 16 | דרך המלך (ראפפורט) 17 | 4251593 → 8052630 | `<b>[א] </b><b>ונהרג ולא עבר.</b><b> בפי' הקצר הבאתי דשיטת התוס' דאף בעבירה שאין מחוייב למסור נפשו אם העכו"ם מכוין להעבירו על דת ואפי' בצנעא אם ברצונו לקדש השם ל` | `<b>[א] ונהרג ולא עבר.</b> בפי' הקצר הבאתי דשיטת התוס' דאף בעבירה שאין מחוייב למסור נפשו אם העכו"ם מכוין להעבירו על דת ואפי' בצנעא אם ברצונו לקדש השם למסור נפשו ` |
| 19 | דרך המלך (ראפפורט) 20 | 4251596 → 8052631 | `<b>[א] </b><b>יטמאו כולן ואל ימסרו להם נפש אחת מישראל.</b><b> בפי' הקצר הבאתי דברי הנוב"י שמביא דברי הירושלמי שחולק על הרשב"א דאם כבר א' מהן טמאה רשאי למסור אות` | `<b>[א] יטמאו כולן ואל ימסרו להם נפש אחת מישראל.</b> בפי' הקצר הבאתי דברי הנוב"י שמביא דברי הירושלמי שחולק על הרשב"א דאם כבר א' מהן טמאה רשאי למסור אותה. וכ"ה לפ` |
| 22 | דרך המלך (ראפפורט) 23 | 4251599 → 8052632 | `<b>[א] </b><b>ומתרפאין בכל איסורין שבתורה במקום סכנה.</b><b> במל"מ הביא תשו' הרדב"ז לענין חולה שאב"ס ובעלה רופא שמשיג על הרשב"א שכתב שלא התירו גבי' חולה רק שבות` | `<b>[א] ומתרפאין בכל איסורין שבתורה במקום סכנה.</b> במל"מ הביא תשו' הרדב"ז לענין חולה שאב"ס ובעלה רופא שמשיג על הרשב"א שכתב שלא התירו גבי' חולה רק שבות דאמירה לע` |

link samples (v1 → v2):
- (3955669, 296, 6016, 236241, 4251584, 7, 999, 1, 0)
- (3955671, 296, 6016, 236242, 4251587, 10, 999, 1, 0)
- (3955673, 296, 6016, 236243, 4251590, 13, 999, 1, 0)
+ (4470285, 296, 6016, 236241, 8052627, 7, 999, 1, 0)
+ (4470286, 296, 6016, 236242, 8052628, 10, 999, 1, 0)
+ (4470287, 296, 6016, 236243, 8052629, 13, 999, 1, 0)
link_range: [(3955681, 1, 4251604, 27)] → [(4470291, 1, 4251604, 27)]
link_coverage: [(4251603, 3955681, 1), (4251604, 3955681, 1)] → [(4251603, 4470291, 1), (4251604, 4470291, 1)]
