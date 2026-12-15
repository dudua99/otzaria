READY
QA בלתי תלוי ל-7246fd. ענף feat/tab-preview-clickable-7246 @ 64835725130b (לא נדחפו קומיטים. אין צורך, כי המיזוג עם upstream/dev נקי).
כותרת ה-PR: תיקון issue #7246 — החלונית הממוזערת של הכרטיסייה נשארת בריחוף ולחיצה עליה עוברת לכרטיסייה
פתוח כטיוטה (feature-default), ו-BODY.md מסתיים ב-"Refs #7246". אין הגדרה חדשה.
בדיקה חוזרת של ה-issue: לפי notes/in/7246.md אין החלטת מתחזק ואין PR אחר. api.github.com חסום כאן. ב-upstream/dev אין קומיט עם #7246.
נכשל על הבסיס: הבדיקה ב-custom_title_bar נכשלת על upstream/dev 04dd3bb51 ("נשארת כשהעכבר עליה", 0 חלוניות). tab_thumbnail_tooltip_test לא מתקמפל על הבסיס, כי onActivate לא קיים שם.
בדיקות ב-22 קבצים קשורים: הענף ממוזג עם dev עבר 745/0, ו-upstream/dev עבר 742/0 (‎+3 בדיקות חדשות).
analyze נקי. format נקי בראש הענף ובמיזוג. ui_lint זהה לבסיס.
סקירת קוד: התיקון בשורש. RawTooltip ב-Flutter 3.50.1 עוטף את החלונית ב-_ExclusiveMouseRegion שמשאיר אותה פתוחה בריחוף, אבל רק כש-ignorePointer=false. הלחיצה נקלטת ב-pointer down, כי RawTooltip נסגר בכל down. העמודה הצדדית לא השתנתה.
הערה קטנה שלא תיקנתי: onActivate הוא closure חדש בכל build, ולכן updateShouldNotify תמיד true. אין לזה השפעה מעשית, כי tabBuilder בונה ממילא ווידג'טים חדשים, ו-title_bar_tab_hover_rebuild_test עובר.
צילומי אפליקציה אמיתית (Linux, ספרייה v41, 1280x800) נמצאים ב-qa-shots/7246fd-real @ 95f72652f: before/after_{hover_tab,on_preview,after_click}.png ו-compare_on_preview.png (למעלה לפני, למטה אחרי).
הלוג של הצילומים: לפני, on_preview previews=0, ואחרי הלחיצה current=0. אחרי התיקון, on_preview previews=1, ואחרי הלחיצה current=2 (שמות).
קונפליקטים: מול upstream/dev נקי. מול 145 ה-PR האחרונים (‎#7150 ומעלה) אף אחד לא נוגע בקבצים. קונפליקט טקסטואלי קטן מול הענף שלנו feat/tab-drag-chrome-like-7121 (#7121), ב-reading_tab_strip.dart סביב TabThumbnailScope: שם נוסף עטיפת Transform, וכאן onActivate. הפתרון טריוויאלי ואינו קונפליקט לוגי. מי שימוזג שני יצטרך לפתור.
החלטה פתוחה למתחזקים: האם לקבל את ההתנהגות (כמו שורת המשימות), או להשאיר את החלונית שקופה.
