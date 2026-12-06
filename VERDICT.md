READY
QA בלתי תלוי ל-#6760 (פיצ'ר, milestone 0.9.99): `reader.openBook` עם `reader: 'plugin'` ו-`PluginTextReaderRegistry.usePlugin(tab)`.
ענף: feat/plugin-reader-use-plugin-6760, head ‏118d80ab8bfe60e536eb841e9bccb58134f2b607 (ללא קומיטים חדשים מה-QA; עדכני מול upstream/dev).
כותרת PR: תיקון issue #6760 — החזרת כרטיסיית ספר בודדת לקורא התוסף (reader: 'plugin')
Closes #6760. הסוגייה פתוחה, אין PR פתוח אחר עליה (חיפוש).
הוכחה: שתי הבדיקות החדשות נכשלות על upstream/dev (usePlugin לא קיים; openBook עם 'plugin' לא מחזיר את הכרטיסייה) ועוברות בענף.
קוד: מראה מדויקת של מסלול 'native' (אותו כלל uid לכל הכרטיסיות של הספר), usePlugin מינימלי ולא מודיע כשאין שינוי. אין הגדרה חדשה, 'native' לא השתנה.
בדיקות, 306 קבצים (כל test/plugins + מייבאים), -j 1: ענף ‎+5040 ~17 -1, בסיס ‎+5038 ~17 -1; הכישלון היחיד זהה בשניהם (fs user files, הרצה כ-root).
analyze נקי; format: ממצאים קיימים בלבד בקבצי הבדיקה (זהים בבסיס, לא בשורות החדשות); ui_lint ללא הפרות חדשות.
merge-tree: נקי מול upstream/dev; 67 PR פתוחים — אין קונפליקט חדש.
נקודה פתוחה (לא חוסמת): ספר שנפתח עם `external` ו-'plugin' הולך במסלול openUnique הרגיל ולכן לא מחזיר כרטיסייה מובנית לתוסף (ב-'native' זה כן נתמך). לא שיניתי, כי הוספת 'plugin' לתנאי הזה תעביר גם ExternalLibraryBook/PDF למסלול הכללי. אם המתחזקים ירצו — הרחבה קטנה בהמשך.
אין שינוי חזותי; אין צורך בצילומים.
