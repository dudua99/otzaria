READY
QA לפי notes/testaudit.md סעיף 4, לענף test/audit-calendar-toplevel-ta4-17 @ 3d870135a. לא נוספו קומיטים ב-QA.
כותרת PR: בדיקות tools/calendar: הסרת כפילות (1)
1. הסרה אחת: 'מסך רחב: הפאנלים מופרדים אופקית' (‎|mainLeft-sideLeft|>100‎). הבדיקה המקבילה ':170' מרנדרת את אותה פריסה, 1200×800. היא בודקת findsOneWidget לשני הפאנלים ומלבנים זרים אופקית, וזו טענה שווה או חזקה יותר. במוטציה sideBySideMinWidth=9000 הבדיקה שנשארה נכשלת: ‎+6 -1‎.
2. אין שורות FIX-WEAK.
3. "מי משתמש היום" נבדק: CalendarWidget נטען מ-lib/tools/tool_page_factory.dart. ההפניה לבדיקה המקבילה נכונה.
4. השינוי רק ב-test/. הקובץ לא מופיע ב-testaudit-openprs.txt. לבדיקה שהוסרה לא היה תג issue. ספירה 8→7 שוחזרה. analyze ו-format נקיים. האיחוד משתמש ב-support/calendar_cubit_fakes.dart הקיים, שתוכנו זהה.
test/tools/calendar: ענף 598/0/12, dev 599/0/12.
התנגשויות: מתמזג נקי עם upstream/dev העדכני. אין התנגשות חדשה מול ה-PR-ים הפתוחים: ‏7418, 7396 ו-6316 מתנגשים כבר עם dev, גם בלי הענף.
אין צורך בבדיקה חזותית.
