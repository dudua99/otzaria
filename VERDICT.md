READY
QA בלתי תלוי של prbody/8296r-fix. ענף: fix/shared-book-title-8296r @ 925b9b9069fbdb6f44663627c9236d341bae2992 (3 קומיטים מעל 51519e9ca). לא נדחפו קומיטים של QA: לא נמצא מה לתקן.
כותרת ה-PR: תיקון issue #8235 — כותרת ספר אחת לסרגל של ספר טקסט ושל ספר PDF, בלי בחירה בשניהם
Fixes #8235 (ה-issue פתוח; ה-PR היחיד שמכסה אותו הוא #8296 שלנו, שזה מחליף אותו לבקשת Y-PLONI — צריך לסגור את #8296).
כשל על הבסיס: test/pdf_book/pdf_toolbar_book_title_test.dart מראש הענף, מועתק ל-worktree של upstream/dev: ‏0/5 עוברים, כולם Expected <0> Actual <1> (SelectableRegion מעל הכותרת). בענף 5/5.
סיבת השורש אומתה: 8baf01c39 (PR #6824) הסיר את הבחירה רק ב-_buildTitleContent של קורא הטקסט; ב-_buildPdfCenter נשאר AppSelectionArea.
קריאת ה-diff: ReaderBookTitle הוא העתקה מדויקת של הכותרת של קורא הטקסט. textAlign הוסר — שני הקוראים לקורא הטקסט העבירו center תמיד, ולכן אין שינוי. namePrefix היה hideHolyNames('$title, ') ועכשיו hideHolyNames(title) + ', ' — זהה, כי ה-RegExp של שם הקודש (_holyName) לא תלוי במה שבא אחריו. startTruncatedTitle עבר קובץ; git grep: המשתמש היחיד הוא text_book_title_overflow_test, והוא עודכן.
שינוי התנהגות ב-PDF (כתוב ב-BODY תחת להחלטת המתחזקים): שורה אחת (כמו קודם, כי ellipsis בלי maxLines כבר חותך בשורה הראשונה), פיצול שם/מיקום כשלא נכנס (#891), tooltip כשנחתך, line-height 1.1. זה המחיר של כותרת אחת, וזה מה שהמתחזק ביקש.
§8: אין מצב, DB, חלון שני או אישור — ווידג'ט תצוגה בלבד. עלות: אותו LayoutBuilder+TextPainter שכבר רץ בקורא הטקסט, עכשיו גם בכל שינוי כותרת ב-PDF (מדידה של שורה אחת) — זניח.
בדיקות: 171 קבצים (test/pdf_book וכל מי שמייבא את text_book_screen / pdf_book_screen / reader_book_title), flutter test -j 1: בענף 1900 עברו / 0 נכשלו / 0 דולגו; ב-upstream/dev 51519e9ca (עם הבדיקות המקוריות) 1900 / 0 / 0.
flutter analyze על כל הפרויקט: No issues found. dart format --set-exit-if-changed על 6 הקבצים: נקי. dart tool/ui_lint_cli.dart: יציאה 0, ה-baseline לא השתנה.
קונפליקטים: merge-tree מול upstream/dev הנוכחי (d9be5e5e5) נקי. מול 40 ה-PRs הפתוחים: קונפליקט חדש רק עם #8296, שזה מחליף.
צילומים: לא צולמו מהאפליקציה האמיתית. ב-BODY נשארה ההערה REAL SHOTS NEEDED (סרגל PDF ברוחב רגיל ובחלון צר, לפני ואחרי, וספר טקסט באותם רוחבים). מומלץ shots-8296r לפני ה-PR.
