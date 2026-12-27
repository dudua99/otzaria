READY
ענף: perf/laaz-at-need-load-tools @ 607ec27af (מעל upstream/dev 5d32e38bf). 2 קומיטים: b59d3115c בדיקה (2 מתוך 3 נכשלות על dev), 607ec27af תיקון.
כותרת PR: ביצוע: ספר לעזי רש"י אינו נקרא בהפעלה, אלא כשבלוק הלעז מוצג
מה: חימום המילונים בהפעלה (main.dart:1436) קרא בכל הפעלה את כל 3,916 השורות של "אוצר לעזי רש"י", פענח 3,838 ערכים והחזיק אותם בזיכרון. לערכים יש קורא אחד, _loadLaazLinksInternal, והוא ממתין להם בעצמו. אחרי התיקון הם נטענים רק כשבלוק הלעז של רש"י מוצג, ובמקביל לקישורי הלעז.
נחסך בכל הפעלה: ברגיל 35–37 ms ב-DbReadWorker ועוד 128–135 ms פענוח. בחלש 136–199 ms ועוד 422–503 ms. הפענוח נמדד ב-JIT. זו גם השורה שלא אותרה ב-load-launch ("whole book text 3,916 rows").
המחיר: בבלוק הלעז הראשון בהפעלה ההמתנה היא max(ערכים ~165, קישורים 118–215) במקום הקישורים לבדם, כלומר בערך ‎+15 ms ברגיל, פעם אחת בהפעלה.
יש להחליט: זה חיסכון ברקע של ההפעלה, לא פעולה של משתמש. סף "‎≥20% מפעולה" של round24 לא חל ישירות. לפי load27 ("שום דבר שרץ לחינם") זה UNUSED.
בדיקות: 22 קבצים קשורים (-j 1): ענף 703/0, בסיס 700/0. analyze, format ו-ui_lint נקיים. שורות lib: ‎+9 ‎−9.
התנגשויות: אין PR פתוח שנוגע ב-dictionary_lookup_repository.dart או ב-test/tools/dictionary. הקובץ לא מופיע ב-perf-avoid-files.
אין הגדרה, אין שינוי ממשק, אין pubspec. אין שינוי ויזואלי, ולכן אין צילומים.
טבלת מועמדים (LOADS.tsv):
1. לעזי רש"י בהפעלה: UNUSED. תוקן.
2. ראשי תיבות (280 ms, ‎+44MB RSS ב-JIT) וארמית (202 ms, ‎+27MB) בהפעלה: נשארים. תפריט ההקשר הראשון מציג אותם רק אם כבר נטענו, והעברה ללחיצה פוגעת באיכות. next: למדוד את הזיכרון שנשאר ב-AOT דרך ה-VM service. אם זה באמת עשרות MB, שווה אינדקס קטן יותר.
3. מסד אזורי הזמן: ‏37 ms (JIT) סינכרוני ב-main isolate לפני החשיפה (main.dart:768 ← _initializeTimeZonesOnly). רק הלוח וההתראות צריכים אותו, דרך כ-10 קריאות tz.getLocation. next: יחידה נפרדת עם בדיקה לכל נקודת כניסה. נקודה שתוחמץ תזרוק LocationNotFoundException.
4. שמור וזכור: טופל ב-load-launch. PersonalNotesBloc, הדפסה והגדרות: אין טעינה בהפעלה.
שחזור: dict_cost_test.dart (‏REAL_DB, ‏WHICH=laaz|acronyms|aramaic; ל-laaz צריך LD_LIBRARY_PATH עם libzstandard_linux_plugin.so → libzstd.so.1), ‏laaz_links_cost_test.dart, ‏tz_cost_test.dart, ‏weak2.sh (cgroup v1). כולם בתיקייה הזאת.
