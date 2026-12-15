READY
QA בלתי תלוי (worker 00-C, 15.12) של 7279d — issue #7279. לא נדחפו קומיטים; הענף נשאר כפי שהוא.
ענף: fix/keyboard-scroll-keeps-forward-7279 @ f10dc085d669aeb45786d367470395ce482cbeea (על upstream/dev 04dd3bb51).
כותרת PR: תיקון issue #7279 — גלילה במקלדת ובפס הגלילה אחרי חזרה אינה מוחקת את מסלול הקדימה
PR: מוכן לסקירה (לא טיוטה), "Refs #7279"; ההחלטה העקרונית בשורת "להחלטת המתחזקים" ב-BODY.
נכשל-בבסיס: הבדיקה החדשה על 04dd3bb51 נכשלת Expected <200> Actual <null>; קובץ בדיקת ה-PDF לא נטען בבסיס (אין keepForward). בענף שני הקבצים עוברים (+15).
חבילה קשורה (200 קבצי test, Flutter 3.50.1, -j 1): ענף +2400 ~1 -0; בסיס +2394 ~1 -2 (שני הכשלים = בדיקות התיקון בלבד).
dart analyze + dart format --set-exit-if-changed על 7 הקבצים: נקי. ui_lint --check: תקין (0 חדשות).
סקירה: תיקון שורש — f776d3ad7 גרם לכל _rememberPosition למחוק קדימה, כולל beginUserNavigation (7fc0322b8/7fbdb448d). השינוי מינימלי (פרמטר keepForward). כל הקוראים ל-beginUserNavigation נבדקו: פס גלילה/מסילה (combined + simple_text_viewer), ProgressiveScroll (חצים/PageUp/PageDown), PageUp/PageDown בצורת הדף, _revealCommentaryCardBelow. קפיצות (scrollToLine, קישור, תוכן, איתור, PDF go-to-page/חיפוש/הערה) ממשיכות למחוק — נבדק בקוד ובבדיקה.
_revealCommentaryCardBelow שומר עכשיו את הקדימה: לדעתי נכון ולא באג — זו גלילה קצרה אוטומטית אחרי לחיצה על שורה, ולחיצה על שורה כבר לא מוחקת קדימה ב-dev; כך ההתנהגות עקבית.
קונפליקטים: merge-tree מול upstream/dev 1b20b6096 נקי. מול 145 PR-ים (#7280 ומעלה) — קונפליקט חדש אחד: PR #7418 שלנו (7251d, 30bdebd73) ב-_rememberPosition ב-line_scroll_controller.dart. טקסטואלי בלבד: לשמור את בלוק ההחלפה של #7418 (_historyEntryOf / _backAnchors.last = anchor / else _push) ואת `if (!keepForward) _forwardAnchors.clear();` במקום השורה הלא-מותנית. מי שימוזג שני צריך merge פשוט.
issue: לא ניתן לקרוא את השרשור החי (api.github.com חסום, Otzaria/otzaria לא מצורף לסשן). לפי notes/in/7279.md (עד 14.12 15:27) אין החלטת מתחזק ואין PR אחר; ב-git אין קומיט/ענף upstream עם 7279. מומלץ שהמתאם יוודא לפני פתיחת PR.
צילומים: qa-shots/7279-real @ 64d2165894 — אומתו בלי לפתוח: before/after_after_back זהים בבתים (sha1 722a68daff0d); before/after_after_pagedown נבדלים רק במלבן (353,61)-(898,79) בשורת הכלים (PIL getbbox), תואם להופעת חץ הקדימה. מומלץ מבט אחד בצילומים לפני הפרסום.
