NOT READY
כבר מכוסה ב-PR פתוח: #6541 (dudua99) קיבל היום את הקומיט 577f4701e של Y-Ploni ‏(3.12 22:00 +0200, "test: control monotonic time in app report diagnostics"),
שמזריק monotonicElapsed בדיוק בבדיקה "אבחון: ניסיונות פתיחת הספרים האחרונים" ב-app_report_collector_test, ואף מקדם את השעון ל-25ms ובודק durationMs: 25 — תיקון חזק יותר משלי.
שורש הבעיה אומת: 8c164f27f עבר ל-Stopwatch אמיתי כשאין monotonicElapsed; recent_book_opens_test עודכן ובדיקת האוסף לא.
הוכחת ה-flake (הבדיקה הבודדת, 50 הרצות, בלי עומס): על upstream/dev a61eb1476 — 46 עברו / 4 נכשלו (durationMs: 1); עם הזרקת Duration.zero — 50/0, ועוד 30/0 תחת עומס CPU.
חבילה קשורה (test/app_report + book_load_diagnostics + pdf_book_load_diagnostics, ‏-j 1): בענף 474/0/0; על dev ‏473/1/0 — הכשל היחיד הוא ה-flake הזה.
בדיקות אחרות שבונות RecentBookOpens בלי שעון (recent_book_opens_test שורות 221/252/263, book_load_diagnostics_test, pdf_book_load_diagnostics_test) אינן בודקות משכים — לא מושפעות.
התיקון שלי (קומיט יחיד, שורה אחת: monotonicElapsed: () => Duration.zero) נמצא מקומית בענף fix/fixed-monotonic-clock-report-tests (838635c5c0908102990e8ee397f481948c9a533a) ולא נדחף, כי הוא מתנגש עם #6541 באותן שורות.
המלצה: למזג את #6541 (או לפצל ממנו את 577f4701e ל-PR נפרד אם #6541 מתעכב — CI של PRs אחרים, למשל #6678, ייכשל לסירוגין עד אז).
אין הגדרה חדשה, אין שינוי ויזואלי.
