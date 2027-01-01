READY
QA של cnt0101 (עצמאי). ענף fix/index-build-counts-0101 @ 8dd0216e8, בלי commit של QA.
כותרת PR: אינדוקס: ספרי הבנייה המלאה של הספרייה נספרים בתוצאת הריצה (cnt0101). שורת קישור: Refs #8213 (אין issue).
נכשל על הבסיס: library_build_counts_test נכשלת על dev 0f5df3b1c ("Processed: 0/0") ועוברת בענף.
ספירה כפולה: אין. בספרייה של 4 ספרים התוצאה 4/4 ו-Indexed: 4 (הדפסה זמנית, לא נשמרה). הלולאה שאחרי הבנייה מדלגת על הספרים שכבר בנויים.
מסלולים נוספים: בנייה שבוטלה או נכשלה (indexing.value=false) לא מדווחת. ‏HeldForExternalWrite חוזר ל-waitForIndex עם built=0. ההשמה ל-total מחוץ ל-?.call לא משנה דבר כשיש מאזין.
מי קורא את הספירות: רק IndexingFailureReporter.formatReport (errors.txt). ‏IndexingBloc קורא completed ו-failures, ו-isClean לא תלוי בספירות. הבאנר, פס ההתקדמות ו-dock_progress_listener מקבלים onProgress/state, והם לא השתנו.
בדיקות (Flutter 3.50.4, ‏-j 2): test/indexing + library_index_life_test + library_refresh_during_indexing_test. בענף ‎+612 -2, ב-dev עם הבדיקה החדשה ‎+611 -3. שני הכישלונות המשותפים: library_index_life_test, בדיקות chmod שנכשלות כשרצים כ-root.
analyze ו-format נקיים על הקבצים שנגעו בהם.
התנגשויות: merge-tree מול upstream/dev 0f5df3b1c נקי. ‏#8719 ו-#8735 נוגעים באותם קבצים, ואין התנגשות חדשה.
להחלטת המתחזקים (כמו אצל המחבר): indexedBooks סופר עכשיו גם ספרים שהמנוע בנה. רק הדוח קורא את הערך.
אין הגדרה חדשה, אין שינוי נראה, ואין צורך בבדיקה ויזואלית.
