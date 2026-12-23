READY
מאגר: Otzaria/flutter_inappwebview. בסיס: master @ 221e46ed214e6d37082b17771df943acf94c7e77, אותו commit ש-pubspec.yaml של otzaria (dev 5d9aabf7e) מצמיד אליו בכל חבילות flutter_inappwebview_*.
תיקון: commit אחד, 8634e5c4c38c0779d1fc6d56402fa53dea8349d2 (ענף מקומי fix/linux-unicode-keysym-74, מחבר dudua99). הקובץ: 0001-fix-linux-keysym-Latin-1-0x01000000.patch.
כותרת: fix(linux): keysym של תווים מחוץ ל-Latin-1 הוא 0x01000000 + נקודת הקוד
סוגר את Otzaria/flutter_inappwebview#74 (שורת "Fixes #74" בהודעה).

השינוי ב-key_mappings.dart: פונקציה אחת, _unicodeKeysym, משמשת גם לתו וגם ל-keyLabel. Latin-1 נשאר כמו שהוא. כל תו אחר מקבל 0x01000000 | codepoint, לפי runes כך שגם תו מחוץ ל-BMP נכון. המקשים בעלי השם לא השתנו.
בדיקות (Flutter 3.50.1): test/key_mappings_test.dart חדש עם 5 מבחנים. על הבסיס: 2 עוברים ו-3 נכשלים (עברית, קירילית/יוונית/אירו/אמוג'י, keyLabel). עם התיקון: 5/5. יחד עם custom_platform_view_keyboard_test.dart הקיים: 14/14.
dart analyze על שני הקבצים: הודעת info אחת שהייתה כבר בבסיס (dangling_library_doc_comments בשורה 1). dart format: הקוד החדש מפורמט. הקובץ בבסיס לא היה מפורמט (מפות ארוכות), ולא נגעתי בשורות האלה.
צד native (נבדק בקריאה): in_app_webview.cc מעביר את keyCode כמו שהוא ל-wpe_event_keyboard_new (WPEPlatform) ול-key_code (legacy). gtk_input_method_context.cc מעביר אותו כ-gdk keyval ל-IME. ב-GDK, keyval של Unicode הוא באותה שיטה (0x01000000+), ולכן גם ה-IME יקבל עכשיו עברית ולא ערבית.
ענפים פתוחים: אף ענף פתוח לא נוגע ב-key_mappings.dart (git log origin/master..<branch> על כל ענפי ה-remote). PR #90 עוסק ב-WPEBuffer ולא קשור.
לא נבדק: הקלדה אמיתית ב-WebView על לינוקס עם פריסה עברית (אין כאן תצוגה עם פריסת il). המדווח בדק את אותה המרה בדיוק דרך LD_PRELOAD על התקנה אמיתית, ועברית עבדה.
הערה, לא חלק מהתיקון: קיצורי Ctrl+C/X/V/A/Z/Y ב-SendKeyEvent בודקים keyCode 0x61..0x7a. כשהפריסה עברית, event.character הוא אות עברית ולכן keyCode לא ASCII. זה היה כך גם לפני התיקון (אז עם ערך ערבי). לא נבדק אם Flutter מעביר character בפריסה עברית כש-Ctrl לחוץ.
בקשה לעדכון האפליקציה: אחרי מיזוג, להעלות את ה-ref בכל 7 הצמדות flutter_inappwebview ב-pubspec.yaml + pubspec.lock.
