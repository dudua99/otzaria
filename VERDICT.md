READY
#3640 — הענף שעבר QA ‏(v3, prbody/3640c-qa) נבנה מחדש על upstream/dev העדכני כענף חדש -v4, בלי מיזוג (לפי הכלל של Y-PLONI: rebase, לא merge).
ענף: fix/plugin-horizontal-scroll-tab-swipe-3640-v4, ראש 93fe5c318 (בסיס upstream/dev a61eb1476). v3 לא שונה ולא נדחף מחדש בכוח.
Commits (4, cherry-pick לפי הסדר; מיזוג ה-dev הישן cac92cfb9 הושמט): 6124b9276 בדיקה, 4478507b0 תיקון, de42fc577 בדיקת מרוץ, 93fe5c318 תיקון.
כותרת ה-PR: "תיקון issue #3640 — החלקת הכרטיסיות ממתינה לתשובת הדף על המחווה הנוכחית". Closes #3640.
שלושת הקונפליקטים נפתרו כך:
- plugin_tab_page.dart: נשמר creationDelayed + הודעת העיכוב מ-dev (ec502b282/d861126c0), ו-releaseBookContentPage ב-onLoadStart; נוספו scrollsHorizontallyAt ו-_document++.
- trackpad_tab_swipe_recognizer.dart: נשמר axisDominanceRatio 1.5 מ-#6618 (3d6402cfd); הבדיקה hold?.holds(_pointer) נוספה לפני super ולפני בדיקת הדומיננטיות; _pointer נקבע ב-addAllowedPointerPanZoom.
- tab_swipe_detector.dart: נשמר ה-Listener של PointerPanZoom מ-#6618; נוספו _hold, maybeHoldOf ו-hold ל-Trackpad/Touch.
בדיקות: הענף ‎+1640 ~4 -0 (126 קבצים); dev ‎+1619 ~4 -0 (123 קבצים, בלי 3 החדשים; ההפרש = 21 הבדיקות החדשות).
כישלון לפני התיקון: בדיקת המרוץ ‎+0 -10 על 4478507b0. שתי הבדיקות הראשונות לא מתקמפלות על dev (API חדש), כמו ב-v3.
analyze/format נקיים; ui_lint זהה ל-dev. merge-tree מול dev נקי; אין קונפליקט חדש מול 70 ה-PRים הפתוחים (אף אחד לא נוגע בקבצים).
ה-issue פתוח (עודכן 3.12 00:45, 5 תגובות; את התגובה החמישית לא ניתן היה לקרוא — ה-API חסום). #6618 של palmoni5 מוזג באותו זמן ואינו מטפל בגלילה בתוסף. כדאי לרכז לבדוק את התגובה לפני פתיחת ה-PR.
פתוח: אימות חי ב-WebView2/WPE (אי אפשר בענן). התגובה של dudua99 מ-23.11 ("לא מגיש ניסיון שלישי") — לרכז להחליט אם לפתוח.
בדיקה חזותית: אין שינוי מראה; אין צילומים.
