READY
WINDOWS-LOCAL-CHECK: ב-Windows 10/11 עם אוצריא פתוחה: (1) הגדרות > נגישות > אפקטים חזותיים > "אפקטי הנפשה" כבוי. בלי להפעיל מחדש, פתיחה/סגירה של חלונית צד ומעבר לשונית קורים בלי תנועה. מדליקים בחזרה, והתנועה חוזרת. (2) "סגור הודעות לאחר" = 15 שניות; הודעה קצרה (למשל "הועתק") נשארת 15 שניות. ב-5 שניות לא משתנה דבר. (3) גם בחלון שני.
winmotion30 (חלק B של notes/winacc30.md). ענף fix/windows-reduced-motion-3012 @ 9ef3f2174 על upstream/dev a86a2b2a5, ‏3 קומיטים: בדיקות, תיקון, ו-'read' קורא את הערכים מחדש.
כותרת ה-PR: Windows: "אפקטי הנפשה" כבויים ומשך הצגת הודעות מגיעים לאפליקציה (winmotion30)
אין issue: זו בקשת בעל המזלג, ולכן אין Fixes. אין הגדרה חדשה.
מה נעשה: ה-runner קורא SPI_GETCLIENTAREAANIMATION ו-SPI_GETMESSAGEDURATION (ערוץ otzaria/system_motion; ‏'changed' ב-WM_SETTINGCHANGE). ‏SystemMotion מזין את AppMotion.reducedByPlatform. ‏SystemMotionScope מזין את MediaQuery.disableAnimations של כל חלון, בלי לבנות מחדש את העץ. ‏UiSnack מקבל לפחות את משך ההודעות של Windows, ורק מעל 5 שניות.
Windows אמיתי (windows-2025, ריצות 52815657201 ו-52817999873): הקריאה בעלייה עובדת, 1.8–3.1ms. ב-VM האנימציות כבויות כברירת מחדל, ובענף reducedByPlatform ו-MediaQuery.disableAnimations הם true. עם ה-runner של dev הם false. את המעבר החי לא אפשר היה לאמת: SystemParametersInfo(SET) לא שינה את הערך ב-VM, גם קריאה טרייה החזירה את הישן. לכן נשאר WINDOWS-LOCAL-CHECK.
בדיקות: test/theme/system_motion_test.dart ‏6/6, ב-dev לא מתקמפל. 111 קבצים קשורים: בענף 1895 עוברות ו-2 מדולגות, ב-dev ‏1889 ו-2, ‏0 כישלונות.
analyze, format ו-ui_lint נקיים. ה-merge-tree מול dev ומול PRs פתוחים #8342 #8464 #8465 #8516 #8536 נקי (על #8536 עבר הקוד ב-runner לראש ה-MessageHandler).
ממצאים שלא שונו (מפורטים ב-BODY): סמן הטקסט (עובי/הבהוב) כרוך בשינוי בניהול ההבהוב של RtlTextField, לא קטן. שתי אנימציות עוקפות את AppMotion: reading_tab_strip.dart:248 ו-pane_drag_handle.dart:268.
להחלטת המתחזקים: הודעה קצרה (800ms או 3s) נשארת לפחות כמו משך Windows, וזה רק כשהמשתמש האריך אותו מעבר ל-5 שניות.
ניקוי: מחיקת ענפים נחסמת כאן (403). צריך למחוק את tmp/winmotion30-1798655148, ‏-1798656142 ו-‏-1798656943 (ענפי הבדיקה הזמניים, עם workflow).
צילומים: אין שינוי חזותי בברירת המחדל, ולכן אין צילומים.
