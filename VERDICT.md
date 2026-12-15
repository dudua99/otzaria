READY
QA לפי notes/testaudit.md סעיף 4, לענף test/audit-plugins-services-ta12-3 @ c8f1ba6a6. לא נוספו קומיטים לענף. ב-BODY.md תוקן תא אחד בטבלה: ל-validateManifest יש 5 קוראים, לא 2.
כותרת PR: בדיקות plugins/services: חיזוק בדיקות חלשות והסרת כפילויות (חלק ב)
1. שתי ההסרות נקראו מול הבדיקות המקבילות. normalization ‏:56 מריצה אותו נתיב strict על קלט רחב יותר, עם קביעה נוספת על גבולות הסוף. ignore ‏:171 בודקת את אותה צורת כללים, עם קביעה נוספת על reIncludes. המוטציות לשתיהן (3) הורצו: הסריקה מההתחלה מפילה 7 בדיקות שנשארו, source.length מפיל 3, וגבולות סוף שגויים מפילים 3.
2. כל 13 החיזוקים: 9 מוטציות הורצו (הודעות path_safety ×3, bookUid, hash, manifest, report ×2). בכולן הקובץ הישן עובר והחדש נכשל. במוטציה של webview2 (השהיה של 100ms) הישן נכשל (2) והחדש עובר. המתנה של עד 2 שניות לא מאטה את הבדיקה כשהיא עוברת.
3. בדיקה נקודתית של "מי משתמש היום" עם git grep: PluginIgnore, pluginFolderRejectionReason ‏(5685, 7598), recordSnapshot ו-recordCreationFailure נכונים. ל-validateManifest יש 5 קוראים, וזה תוקן ב-BODY.
4. השינוי רק ב-test/. אין קובץ מ-testaudit-openprs.txt. לבדיקות שהוסרו לא היה תג issue. analyze ו-format נקיים. crypto הוא תלות ישירה ב-pubspec.
test/plugins/services (-j 1): ענף 2262/0/12, בסיס 04dd3bb51 ‏2264/0/12. ההפרש הוא 2 הבדיקות שהוסרו.
התנגשויות: מתמזג נקי עם upstream/dev העדכני. אין התנגשות חדשה מול 61 ה-PR-ים הפתוחים.
אין צורך בבדיקה חזותית.
