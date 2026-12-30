READY
הענף של PR #8446 הועבר מעל upstream/dev אחרי מיזוג #8157 (הסרה מרוכזת). ענף חדש, -v3 לא נגעתי בו.
ענף: fix/close-disabled-plugin-tabs-7883-v4 @ ab539bdafe79cb82be9815aa49854d8c6950bf6b (8 קומיטים מעל upstream/dev 283ae3762; כולל הקומיט של ypl מ-v3).
כותרת: תיקון issue #7883 — השבתה או הסרה של תוסף סוגרת את הכרטיסיות שלו, גם בחלונות האחרים ובשולחנות העבודה השמורים (ללא שינוי). Fixes #7883 נשאר.
ההתנגשויות: #8157 החליף את UninstallPluginRequested ב-UninstallPluginsRequested ואת uninstallPlugin(onDeleted) ב-uninstallPlugin(onRemoved, sync). הפתרון: הכתיבה ליומן עברה ל-finally של _uninstall בבלוק (רק כשהשורה נמחקה, גם כש-PluginRemovalUnfinished) ול-_detachDevelopment. החתימה של uninstallPlugin ב-dev לא השתנתה. האזהרה על כרטיסיות נוספה ל-showDeletePluginsDialog (הדיאלוג האחד של #8157), ולכן מופיעה גם בהסרת תוספים שאינם בשימוש. הסרת תוסף ישן באותו שם שולחת UninstallPluginsRequested. לא אבד דבר מ-#8157 (installer, onlyIfUnused, דוחות הסרה, resumeRemovals נשארו כמו ב-dev).
בדיקה ראשונה: הסרה מרוכזת של 2 תוספים באישור אחד סוגרת את שתיהן בחלון ב׳. במוטציה (בלי הכתיבה ב-_uninstall) נכשלות 3 בדיקות, עם — עוברות.
בדיקות test/plugins test/tools test/workspaces test/settings/panels test/settings/services, -j 1: ענף 8289/38 מדולגות/3 נכשלות, dev 8226/38/3 — אותן 3 (הרשאות קבצים כ-root).
הותאמו בדיקות: QA 7883w סופרת עד 2 קריאות בחלון ב׳ (ב-dev, #8157 מוסיף בדיקת מלאי + טעינה; נמדד 3=1+2 גם בלי הטעינה של ה-watcher, ולכן ה-watcher נשאר כמו שאושר). בדיקת new_tab_page של dev קיבלה יומן בזיכרון (רצה חלקית נכשלה 1/3 בגלל כתיבה למסד בתיקיית בדיקה שנמחקת).
analyze נקי (כל הפרויקט), dart format נקי, ui_lint בלי הפרות חדשות, הקטלוג תואם ל-arb. בלי pubspec.
merge-tree מול 81 PRs פתוחים: אין התנגשות חדשה חוץ מ-#8446 עצמו. מיזוג נקי גם עם dev העדכני 1276864e5.
לממשק אין שינוי בסבב הזה; הצילומים מהסבב הקודם נשארו ב-BODY.
המלצה: לעדכן את PR #8446 לענף -v4 (או PR חדש שמחליף אותו), BODY.md המלא מצורף.
