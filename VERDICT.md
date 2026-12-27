READY
ענף: perf/linux-protocol-registration-load-plugins @ 887a396fa (על upstream/dev 2eb9b4caa), 2 קומיטים: בדיקה (941d7d0fa), תיקון (887a396fa).
כותרת PR: ביצועים: רישום הפרוטוקול בלינוקס אינו כותב ואינו מריץ את כלי המערכת בכל הפעלה
מה: ‏otzaria.desktop נכתב דרך writeIfChanged. ‏update-desktop-database רץ רק כשהקובץ השתנה או ש-mimeinfo.cache חסר. ‏xdg-mime רץ רק כשהקובץ השתנה או ש-mimeapps.list עדיין לא קובע את otzaria.desktop כברירת מחדל. אותו דפוס כמו קובץ ה-MIME (38b707bfb) והרג'יסטרי (b2f8d33cc).
מי נפגע: לינוקס בלי otzaria.desktop של המערכת, כלומר החבילה המלאה ובנייה עצמית. ‏deb/rpm ומצב נייד לא עוברים בנתיב הזה.
מספרים (כל הפעלה אחרי הראשונה): רגיל 92-101 ms -> 6-7 ms, ‏CPU של האפליקציה 51-55 -> 8-10, ‏CPU של תהליכי בן 47-49 -> 0. חלש (ליבה אחת) 90-93 -> 7-9 ms. הרצות תהליך: 6 -> 0. ‏lib: ‏+85/-7.
בדיקות: הבדיקה החדשה נכשלת ב-dev ‏2/4. בענף: ‏278 עברו, ‏1 דולגה (קובץ חדש + 3 קובצי בדיקה קשורים). ‏analyze ו-format נקיים. ‏ui_lint: ‏88 = 88.
התנגשויות: אף PR לא ממוזג מ-#7600 ואילך (358 refs) לא נוגע בקובץ.
שאר התחום: LOADS.tsv. אירועי הלוח של תוספים בכל החלפת ספר הם 1.3 ms, מתחת לסף. החימום של Windows/Android וחילוץ הארכיונים אחרי עדכון לא נמדדו, כי בענן אין ארכיונים (otzaria.org חסום) ואין Windows.
ל-QA: (1) flutter test test/plugins/services/plugin_protocol_linux_launch_cost_test.dart, ובקומיט 941d7d0fa לוודא שנכשלות 2. (2) בדיקה ידנית עם הכלים האמיתיים: HOME זמני, להריץ ensureRegistered פעמיים (הכלי ב-wip/fix-load-plugins: test/zz_probe/protocol_registration_cost_test.dart, עם PUB_CACHE ו-GIT_CONFIG_GLOBAL כדי ש-flutter יעבוד עם HOME אחר). (3) לוודא שאחרי `xdg-mime default other.desktop x-scheme-handler/otzaria` ההפעלה הבאה מחזירה את otzaria.desktop, כמו ב-dev.
לא נבדק באפליקציה אמיתית מותקנת מהחבילה המלאה. אין שינוי בממשק, ולכן אין צורך בצילומים. אין issue מקושר: יוזמת load27 של הבעלים.
