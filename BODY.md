<!-- NOT READY: no app PR. Data analysis for #6975, for the coordinator. -->
## Result
#6975 is a data issue, not an app issue. In the side pane the Havruta (חברותא) shows only lines that are linked to the Gemara.

### Example (b): Berakhot 40b, the line between "ומן היין" and "ורבי יוחנן"
| lineIndex | id | link | text |
|---|---|---|---|
| 3816 | 5197264 | ברכות, מ:, ב | אתמר: רב הונא אמר… חוץ מן הפת ומן היין, |
| 3817 | 9924603 | none | שאם בירך עליהם ברכת שהכל לא יצא… |
| 3818 | 5197266 | ברכות, מ:, ב | ורבי יוחנן אמר: אפילו פת ויין… |

This is exactly the "sandwich" from #6604. The 6604g logic classifies run [3817] as `extended`, so the patch prepared in prbody/6604g-fix covers it. This makes it a duplicate of #6604.

### Example (a): Gittin
The report does not say where. In v42, 6604g covers 576 runs in "חברותא על גיטין". Another 1064 runs (1285 lines) stay unlinked because their neighbours link to different Gemara lines. Telling whether (a) is covered needs the exact place.

Refs #6975, #6604
