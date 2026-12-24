READY
סקירה בלתי תלויה (99-U9, סשן שלא כתב אף אחד מהשלושה) של #7417, #7669, #8079 מול upstream/dev ce68e5272. בשלושתם לא נמצא ממצא אמיתי, ולכן לא נדחף שום קומיט. נוסח ה-PR נשאר כמו שהוא (אין BODY-<N>.md).

#7417 (feat/tab-preview-clickable-7246 @ 4111d70c5): READY, אין שינוי.
- נבדק לפי סעיף 8 של QA.md: ההצצה לא נוגעת ב-TabsBloc, בהיסטוריה או בשמירה. currentTabIndex משתנה רק בלחיצה. כרטיסייה רדומה או כרטיסיית תוסף לא מתעוררות (בודקים את currentContext ואת paneShowsPlugin). כשהחלונית נסגרת מתחת לעכבר, dispose מסיים את ההצצה.
- רצף מהיר: כניסה ויציאה באותו פריים, או SetCurrentTab ואחריו סיום ההצצה. שתי קריאות ה-post-frame קוראות את הערך העדכני, ולכן אין קפיצה. אם כרטיסייה נסגרת בזמן הצצה, indexWhere מחזיר ‎-1 והתצוגה חוזרת לכרטיסייה הנוכחית.
- חלון שני: tabPeek שייך ל-AppWindowKeys של החלון עצמו, ו-of(context) מחזיר את החלון הנכון.
- עלות לשאר המשתמשים: listener אחד בלבד שקורא ל-_syncPageController. בלי ריחוף אין שום עבודה נוספת.
- הערה קטנה, לא חוסמת: unregister לא קורא ל-dispose על tabPeek. ReadingScreen מסיר את ה-listener שלו, כך שאין דליפה.
- בדיקות test/navigation + test/tabs: בענף 1772 עוברות ונכשלת 1; ב-dev ‏1769 עוברות ונכשלת 1. הכישלון הוא navigation_repository_test "מסד שאינו קריא", שנכשל גם ב-dev כי הבדיקה רצה כ-root.

#7669 (feat/commentary-marker-spacing-4394f @ 829dd9c8e): READY, אין שינוי. העיצוב לא נבדק מחדש (אושר בידי Bshlomecha, ממתין ל-Nathaniel-260).
- עלות לשאר הספרים: markTurSeifTags ו-turSeifLettersOnly יוצאים מיד אם html.contains(<b data-otzaria-tur-seif) לא מתקיים. ב-SelectionFillText, ‏_fitTurSeifGaps שומר את הטקסט שנסרק (_gapFreeText), כך שפסקה בלי U+00A0 נסרקת פעם אחת בלבד. withTurSeifSpaces בהעתקה יוצא מיד בלי U+00A0.
- הקונפליקט הידוע עם #8140 (רק lib/printing/view/printing_screen.dart, בלולאת השורות של הבלוקים): לוקחים את הגרסה של #8140 ומחילים את turSeifLettersOnly על כל שורה לפני החיבור לפסקה:
      final text = keepHtml
          ? line
          : stripHtmlIfNeeded(
              turSeifLettersOnly(stripBookNotesForExport(line, notes)),
            );
  שאר הבלוק נשאר כמו ב-#8140, וגם שני ה-imports נשארים (inline_section_markers מ-#7669, ו-reading_layout + reader_line_spec מ-#8140).
- בדיקות (book_common/utils, printing, text_book/view/page_shape, text_book/view/selection, widgets/commentary, widgets/smart_text): בענף 2190 עוברות ו-0 נכשלות; ב-dev ‏2077 עוברות ו-0 נכשלות (113 בדיקות חדשות בענף).

#8079 (feat/link-report-no-target-7976 @ 7bef47e73): READY, אין שינוי.
- נבדקו: לולאת הנפילה לשרת ישן (_legacyLinkProblemReport מחזיר null לדיווח target, ולכן אין רקורסיה); שרת חדש שמקבל את הדיווח בלי link_problem_supported מוביל ל-permanentFailure; עריכת דיווח שמור (מצב "dirty", null ל-proposedTarget, ArgumentError שמגיע ל-snack). דיווחים שמורים מגרסה קודמת נטענים עם ברירת המחדל target.
- הערה קטנה, לא חוסמת: ב-_legacyLinkProblemReport הענף 'typed ?? …' של wrongTarget לא נגיש מהאפליקציה, כי LinkProblem.data שולח יעד רק ב-correctTarget. אפשר להשאיר אותו כהגנה על החוזה.
- בדיקות test/reports + test/services + test/settings: בענף 1760 עוברות, 17 מדולגות, 2 נכשלות; ב-dev ‏1749 עוברות, 17 מדולגות, 2 נכשלות. שני הכישלונות (orphan_library_service ו-personal_books_import, בדיקות הרשאה) נכשלים גם ב-dev בהרצה כ-root. בחבילת otzaria_report_contract ‏(dart test) עוברות כל 107 הבדיקות.

בשלושת ה-PRים: dart analyze על הקבצים שנגעו בהם נקי, dart format --set-exit-if-changed נקי, ui_lint בלי הפרות חדשות. merge-tree מול upstream/dev נקי. מול ה-PRים הפתוחים שנוגעים באותם קבצים (#8104, #8140, #3036, #8072, #7911, #6283, #6220) אין קונפליקט חדש, חוץ מ-#7669 מול #8140 שתואר למעלה. כל השלושה מאחורי dev ב-15 קומיטים, בלי קונפליקט.
