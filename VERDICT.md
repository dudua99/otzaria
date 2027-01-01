READY
QA בלתי תלוי של prbody/split42-fix. ענף refactor/split42 @ c7d073dfd, בלי שינוי שלי (לא נמצא מה לתקן). בסיס 67d89cdf4 = refactor/func44 @ 9bd3c5dee + מיזוג refactor/split41 @ 01c44dd3c.
הוכחה 1, split_check ‏(67d89cdf4 מול HEAD) בעיניים שלי: ‏MISSING code 14 = רק שלושת שינויי השם (_isPlainTextRange ×6, ‏_IcsSubscriptionDialog ×5, ‏_pickGoogleCalendars ×3). ‏ADDED code 22 = אותן 14 עם השם החדש (כולל {super.key} ב-IcsSubscriptionDialog) + 8 שורות של רשימות export show. ‏MISSING imports 0. ‏NAMES 36→36. עברתי על כל שורת ADDED: אין קוד חדש, אין כפילות של קבוע פרטי.
הוכחה 2: ספרתי בעצמי 16 שמות (11 המיוצאים + ‎_lcsDiff, ‏_renderCorrectionDiffHtml, ‏_targetTag, ‏_CalendarMultiSelectionDialog, ‏_IcsSubscriptionDialogState) ב-lib/test/integration_test/tool בלי שורות import/export: זהה, ולכל מיוצא +1 = השורה שלו ב-show. השמות החדשים מוגדרים פעם אחת בלבד בכל lib. אין part, אין בדיקה שקוראת את הקבצים כטקסט. baseline.json: הרשומות (_CalendarSettingsTabState.build, ‏_TextCorrectionEditorState.build ב-UIL-0xx ו-UIL-027) נשארו בקבצים המקוריים. docs מזכירים רק text_correction_editor.dart עם הרשומה שלו, וזה עדיין נכון.
הוכחה 3: ‏flutter analyze על כל הפרויקט נקי בכל אחד מחמשת ה-commits לחוד (d4fad15c8, ‏cbb3728a8, ‏e594f3858, ‏8106e0e28, ‏c7d073dfd), כך שכל commit עומד בפני עצמו. ‏dart format על 7 הקבצים: 0 שינויים. ‏ui_lint --check: 0 חדשות.
הוכחה 4 (סט משלי, גדול יותר מזה של המחבר): 293 קבצי בדיקה = מייבאים של 7 הקבצים + משתמשים בשמות שעברו + כל test/text_book/view, ‏test/settings/panels, ‏test/reports. כמשתמש tester (לא root), flutter test -j 2:
- ענף: +3594 ~8 -0
- בסיס: +3594 ~8 -0
התנגשויות: merge-tree מול upstream/dev 32216a1b2: נקי. מול 82 ה-PR הפתוחים: 0 חדשות לעומת הבסיס. 6 PRים ישנים (6220, 6283, 6319, 7528, 7644, 7951) על היסטוריה אחרת: merge-tree מסרב גם בבסיס וגם בראש, כמו קודם.
ענף tmp/split42-base (67d89cdf4) עדיין קיים: גם אצלי המחיקה נדחתה (the remote end hung up unexpectedly). צריך למחוק ידנית.
אין שינוי חזותי ואין הגדרה חדשה. אין צורך בצילומים.
