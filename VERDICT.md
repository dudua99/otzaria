READY
ענף: refactor/func35 @ 756c624e1c (בסיס upstream/dev 7c7efc06c), 3 commits, אחד לכל מתודה:
- 4c7e9a2a16 ExternalUriRouter._parseOpen: 225 → 68 (_parseTab, _parseSingleSegment, _parseBook, _parsePdf)
- e477a92e1e UserSidecarSync._applyFile: 208 → 145 (_applyVersions)
- 756c624e1c PluginStartupContributionsService._syncInternal: 206 → 51 (_applyRegistrations, _syncActivation)
העברה בלבד, בלי שינוי בסדר. כל המתודות החדשות פרטיות; אין שם ציבורי חדש ואין שם ציבורי שנעלם.
split_check: שמות 35 → 35. MISSING: ‏continue ×2 שהפכו ל-return בסוף _syncActivation (סוף גוף הלולאה, אותה התנהגות) ו-3 ביטויים ש-dart format איחד לשורה אחת. ADDED: חתימות, קריאות, הערות תיעוד. הפלט ב-SPLIT_CHECK.txt.
analyze של כל הפרויקט נקי, format נקי, ui_lint בלי שינוי (הקבצים אינם ב-baseline.json).
חבילה מלאה בענף (-j 4): ‏42,337 עברו / 372 דולגו / 20 נכשלו. 15 קובצי הבדיקה של 20 הכשלים הורצו על dev 7c7efc06c: אותם 20 כשלים בדיוק (הרשאות כשרצים כ-root בקונטיינר, סקריפטי שחרור). ריצה מקבילה מלאה של dev לא הסתיימה (נעצרה במגבלת זמן של 30 דקות): עד שם, ב-13,126 בדיקות, dev והענף זהים (אותם 13 כשלים). func32 מדד את dev באותו בסיס: 27 כשלים, כולם מאותו סוג.
בדיקות קשורות, ענף = dev: external_uri_router ‏374, user_content_import ‏286, plugin_startup_contributions ‏149.
קונפליקטים: מול 86 ה-PR הפתוחים, רק #756 #2487 #3925 #5515 #6540 (כולם מתנגשים כבר עם dev עצמו); #3036 מתמזג נקי.
את האפליקציה לא הרצתי תחת Xvfb: אף מסך לא השתנה. מתאים ל-PR המאוחד של ארגון הקוד.
