NOT READY
MAINTAINER DECISION: צביטה בלוח מגע מעל חלונית המפרשים משנה את גודל המקור — בדיוק כמו Ctrl+גלגלת וכפתורי הזום באותו מקום. האם מעל המפרשים שלושתם (צביטה + Ctrl+גלגלת) צריכים לשנות את גודל המפרשים (commentatorsFontSize של הספר) במקום את גודל המקור?

עובדות (dev 68c5cad04, נבדק בבדיקת ווידג'ט אמיתית של TextBookScreen בתצוגה מפוצלת, 1200x800, חלונית מפרשים פתוחה ב-838..1188):
- Ctrl+גלגלת (100 פיקסלים למעלה) במרכז חלונית המפרשים → האירוע היחיד: UpdateFontSize(21.0) = גודל המקור.
- צביטת trackpad (PointerPanZoom, scale 1.3 → 1.6) במרכז חלונית המפרשים → UpdateFontSize(23.4), UpdateFontSize(28.8) = גודל המקור.
- כלומר הצביטה עושה בדיוק מה ש-Ctrl+גלגלת עושה באותו מקום. לפי notes/new28.md (סעיף 8351): "If Ctrl+wheel also changes only the main text: NOT READY, MAINTAINER DECISION".

הקוד:
- text_book_screen.dart _buildBody: CtrlWheelZoom(onZoom: _zoomFromWheel) + TrackpadPinchListener עוטפים את כל mainContent (מקור + חלונית המפרשים). _buildHTMLViewer מוסיף TouchPinchScaleRecognizer לאותו אזור. כולם → _stepFontSize / UpdateFontSize (המקור בלבד).
  מקור: 1dd2ddd61 (Ctrl+wheel, 19.10), b285c16a7 (צביטת מגע, 22.10), 31e33ad74 (#3975). זו לא רגרסיה — מעולם לא היה טיפול נפרד למפרשים.
- גודל המפרשים עצמאי: SettingsState.commentatorsFontSizeForBook(bookValue ?? commentatorsFontSize), ברירת מחדל 22. משתנה רק מהגדרות, ובכרטיסיית "מפרשים" הנפרדת (commentators_tab_screen.dart _changeCommentaryFontSize — מקלדת + סרגל עליון), דרך setBookFontSize(target: TextTarget.commentary).
- tabbed_commentary_panel.dart / commentary_list_base.dart: אין שום טיפול בזום (רק onPointerPanZoomStart שמבטל ניווט ממתין).

אפשרויות לבחירת המתחזקים (אין הגדרה חדשה בשום אפשרות):
א. מעל חלונית המפרשים (בתצוגה מפוצלת ובכרטיסיית המפרשים) צביטה + Ctrl+גלגלת משנים את גודל המפרשים של הספר (setBookFontSize target: commentary, טווח 10–40 כמו _changeCommentaryFontSize), ומעל המקור — את המקור כמו היום. שינוי קטן: CtrlWheelZoomOptOut + מאזין זום משלה בחלונית המפרשים, וגבול hit-test לצביטה.
ב. להשאיר כמו היום (זום אחד לקורא כולו, כמו כפתורי הזום בסרגל) ולסגור את ה-issue.

ענף: אין (לא נכתב קוד תיקון). בדיקת העובדות: FACTCHECK_test.dart בענף הזה (מודבק כ-testWidgets בתוך main() של test/text_book/view/text_book_screen_actions_test.dart; עבר, הפלט למעלה).
אין PR פתוח שמכסה (חיפוש "צביטה"/8351: רק #8324 — PDF, לא קשור).
