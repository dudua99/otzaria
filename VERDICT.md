READY
7003xs: צילומים אמיתיים לענף fix/remove-free-report-7003x @ dc4727049 (ללא שינוי קוד בענף). BODY.md כאן = ה-BODY המלא של 7003xq-fix, הסמן REAL SHOTS NEEDED הוחלף בפרק צילומים (qa-shots/7003x-real2 @ 48cf195bc).
סביבה: Ubuntu 24.04 native, Flutter 3.50.1, rustc 1.100.1, WPE 2.48.7 + sonames של lunar, Xvfb 1920x1080 + openbox, he_IL.UTF-8, ספריית v41-20261126162443 (DB+אינדקס, sha256 אומתו), חלון 1536x864 DPR 1, מצב מקוון.
לפני = upstream/dev 2e70e551494f (נוכחי), אחרי = ראש הענף dc4727049b94 (40 קומיטים מאחורי dev; בלי cherry-pick, לפי notes/7003xs.md).
הוכחות מהלוג ([SHOTS], log_before.txt / log_after.txt בענף הצילומים):
1 dicta_note (שו״ת רבי משולם איגרא, DictaToOtzaria, הערה line=25 note=0, דרך תפריט חלונית ההערה): לפני reportDialog=1 + באנר "לחץ כאן על מנת לתקן את הספר בעצמך"; אחרי reportDialog=0, ההודעה "לא ניתן לדווח על קטע זה: ..." + הכפתור "לחץ כאן על מנת לתקן את הספר בעצמך" (rect 631,772-877,792).
2 plain_menu (חברותא על ביצה, ToratEmetToOtzaria, line=7): לפני menu reportItem=1 copy=1; אחרי reportItem=0 copy=1. dicta_menu: reportItem=1 בשניהם (התמונות זהות בבייטים).
3 old_draft (טיוטת freeText שנזרעה ב-BookReportDraftCubit כמו בבדיקת 7003xq, נפתחה בלחיצה על "המשך עריכה" בהגדרות←מערכת←דיווחים): לפני — טופס חופשי ("סמנו בציטוט..."), passageBox=0; אחרי — "טיוטה זו נשמרה בלי הצעת תיקון, ולכן אי אפשר לשלוח אותה...", passageBox=1 (הקטע מוצג), הפירוט, "השלך טיוטה". (מצב הכפתור "שלח" המושבת לא נרשם בלוג; מכוסה בבדיקה.)
4 note_message (אותה הערה בחברותא על ביצה דרך showErrorReportDialog עם reportNote — מסלול טור ההערות/המפרשים): לפני reportDialog=1 (טופס חופשי); אחרי reportDialog=0, unavailable = הנוסח החדש "לא ניתן לדווח על קטע זה: דיווח על טעות נשלח רק כהצעת תיקון לשורה מזוהה במאגר הספרייה."
בכל צילום: indexText=0 linear=0, ללא דיאלוגים מלבד הנדרש. ניווט בעברית (ספרייה/עיון/חיפוש/הגדרות).
מה לא אמיתי לגמרי: חלונית ההערה נפתחה בקריאה ישירה ל-LinkPreviewOverlay.showContent עם אותם ארגומנטים כמו combined_book_screen._showUrlPreview (בצד "אחרי" כולל prepareBookNotePreviewReport), לא בריחוף עכבר על הסימן; התפריט נפתח בלחיצה ימנית אמיתית. מסלול 4 נקרא ישירות (כמו בצילומי 7003x-real).
דיאלוג הדיווח ממלא את כל החלון ב-1536x864, לכן ההשוואות הן מסך מלא + הגדלה (crop_*). הצילומים הישנים בגוף (otzaria_book/sefaria_book מ-7003x-real) נשארו; תמונת compare_note_fallback בנוסח הישן הוסרה והוחלפה ב-4.
כותרת PR (ללא שינוי): תיקון issue #7003 — ביטול הדיווח החופשי בדיווח טעויות. Fixes #7003. בדיקות: ללא שינוי מ-7003xq (ענף 1648/0/0, dev 1650/0/0).
הצעה: מבט מקומי חטוף בצילום 1 (מיקום ההודעה+הכפתור בתחתית) לפני פתיחת ה-PR.
