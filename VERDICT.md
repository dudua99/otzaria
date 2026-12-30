NOT READY
REPORT ONLY (topbar30: מתחת ל-1% שמוכח או יותר מ-~30 שורות → דיווח בלבד). אין ענף perf/topbar-3012.
הסרגל לא נפרס "בכל פריים": הוא נפרס בכל בנייה מחדש של הקורא (BlocBuilder עם shouldRebuildReader ב-text_book_screen.dart:987), גם כשהכותרת והמיקום לא השתנו.
בגלילה הקורא נבנה מחדש בגלל שדות שהסרגל לא מציג: linksLoading/links/awaitingInitialLinks (טעינת קישורי החלון, text_book_bloc.dart:3880) ו-contentVersion (טעינת קטע תוכן, text_book_bloc.dart:2724). currentTitle משתנה רק במעבר כותרת (זה פריסה נדרשת).
מי מסמן: שלושה LayoutBuilder בתוך הסרגל. כל עדכון ווידג'ט של LayoutBuilder מריץ markNeedsLayout (_LayoutBuilderElement.update, layout_builder.dart:186), והאילוצים רופפים, ולכן זה עולה עד _RenderAdaptiveTopBar:
1. ReaderNavCenter (reader_nav_center.dart:116)  2. ReaderBookTitle (reader_book_title.dart:36, מודד את הכותרת ב-TextPainter עד 4 פעמים)  3. ResponsiveActionBar של פעולות הסיום (דרך Row אחד).
הוכחה: בדיקה ב-wip/fix-topbar30 @ fc3f06b0d (test/text_book/view/text_book_toolbar_overflow_test.dart, "גלילה שלא משנה את הכותרת..."): 3 מצבי גלילה עם linksLoading מתחלף והכותרת זהה → 3 פריסות של הסרגל ב-dev (נכשלת; ציפייה 0). שינוי כותרת → פריסה (בקרה חיובית).
ניסוי @ 65034ba05 (+35 שורות): שמירת מרכז הסרגל כשכל מה שהוא מציג זהה (הכותרת והחיצים לא נבנים ולא נמדדים מחדש). עדיין 3 פריסות: ResponsiveActionBar נבנה מחדש עם closures חדשות של state ואי אפשר לדלג עליו בלי להשאיר פעולות עם state ישן.
משקל: בפרופיל של perf30-shape (wip/fix-perf30-shape @ 06d457885, גלילת תצוגת טורים) _AdaptiveTopBarLayout.performLayout כולל ילדיו = 3.1%-3.7%, וזה כולל גם את מעברי הכותרת שנדרשים. הרווח האמיתי קטן מזה ולא נמדד באפליקציה.
PDF: הסרגל נבנה מחדש רק בטעינה, בחלונית הצד, בהיסטוריה ובמתאר (pdf_book_screen.dart:4755-4765), לא בגלילה. תצוגת טורים: אותו סרגל של הקורא, אותו ממצא.
אפשרויות (להחלטה):
א. השורש, רווח גדול יותר: הקורא כולו (לא רק הסרגל) נבנה מחדש בכל טעינת חלון קישורים (פעמיים: linksLoading true/false) ובכל קטע תוכן. לבדוק אם עץ הקורא צריך linksLoading / awaitingInitialLinks (simple_text_viewer.dart:2904 קורא state.linksLoading, ויש לו PRs פתוחים) ולסנן אותם ב-shouldRebuildReader. יחידה נפרדת עם מדידה באפליקציה.
ב. רק הסרגל: הניסוי + להפוך את ResponsiveActionBar לגבול פריסה (רוחב קבוע מהסרגל). יותר מ-30 שורות, רווח מתחת ל-3%.
ג. להשאיר.
