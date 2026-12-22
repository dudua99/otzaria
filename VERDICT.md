READY
LIBRARY-PATCH: Otzaria/SeforimLibrary (branch otzaria, base dce4662 — לא זז). OWNER OK NEEDED לפני PR לספרייה. אין PR לאפליקציה.

QA בלתי תלוי של prbody/7850-fix (99-U1):
- הפאץ' (3 קומיטים, הקבצים 0001–0003 כאן): 0001 בדיקה, 0002 תיקון — ללא שינוי מהמתקן; 0003 (חדש, QA) תיקון תיעוד בלבד: ה-KDoc של applyBookBaseTexts אמר "a pair already present is left as it is", וזה כבר לא מדויק (קישורי הזוג מסומנים). ראש הענף המקומי f0550c61.
- סדר הצינור: seedAllMetadata אחרי appendOtzaria ולפני synthesizeSeifimAltToc/הצמצום (build.gradle.kts); ה-release מריץ generateSeforimDb מלא, ו-generateLinkerLinks אחריו (קישורי LINKER לא רלוונטיים לכלל באפליקציה).
- נכשל בבסיס: BookBaseTextsTest בלי התיקון 6/1 נכשלת (expected {1=[2,2,2],4=[0]} but was {1=[0,0,0],4=[0]}); עם התיקון 6/6. :sefariasqlite:jvmTest מלא: 1,386 עברו, 0 נכשלו (JDK 25 + מעקפי בנייה מקומיים בלבד: local_workarounds.diff של lib7315r + stub ל-Stable; LANG=C.UTF-8 נדרש לקומפילציה).
- נתונים אמיתיים (v44-20261218123905, sha ok): book_base_texts.csv הנוכחי (otzaria-library main) = 2 שורות בלבד (חוות דעת ביאורים/חדושים → שו"ע יו"ד). ב-v44 אלה שני הזוגות היחידים שאינם מספריא; כל זוגות ספריא כבר 2 (חוץ מקישור LINKER אחד 804→1318, שנכתב אחרי השלב).
- applyBookBaseTexts האמיתי על עותק v44: בדיוק +1,878 (1,181+697), הרצה חוזרת 0 שינוי, 76 מ"ש (יש אינדקס idx_link_target_book).
- תקינות: כל 1,878 הקישורים — הסימן בשו"ע == הסימן ב-Seifim של המפרש (113 בסימן המשולב קסח-קסט, תואם). narrowDeclaredBasesToSeif על העותק המעודכן: 0 שורות עמומות בשני הספרים, 0 הורדות. check7_provenance.py: PASS לפני ואחרי.
- מסלול האפליקציה (dev f4a5074dc, probe מ-wip/7850, הרצה שלי): לפני 0 → אחרי 1181/1181, 697/697; ביקורת 3870 ללא שינוי (2534/2488).
- באפליקציה baseProvenance משמש גם ב-companion_book_sync ובמיון SOURCE ב-commentary_service — בשני הספרים שו"ע הוא המקור היחיד, כך שאין שינוי מעבר לקישור התוויות. declaredBase כבר היה true דרך משפחת book_base_text.
- DCO: לא נדרש (30 הקומיטים האחרונים ב-otzaria בלי Signed-off-by; אין בדיקת DCO ב-workflows).
- לא נבדק: טעינת הסמנים עצמם (getInlineSectionMarksByLineIndex — חסר libzstandard_linux_plugin.so ב-flutter test), ולא נבנתה ספרייה מלאה. מומלץ בדיקה חזותית באפליקציה אחרי הבנייה הבאה של הספרייה (חוות דעת חדושים, למשל שורה 4 → סט, א).
