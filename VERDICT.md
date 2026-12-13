READY
מימוש של אפשרות 2 מ-7114s13, לפי הנחיית הבעלים ב-notes/7114b.md: מתקנים את בדיקת הפגיעה, לא את המראה. לחיצת עכבר בשוליים שבין האגודל לקצה, בגובה האגודל, היא עכשיו גרירת אגודל ולא דפדוף.
ענף: fix/scrollbar-edge-grabs-thumb-7114, ראש e507b294269e51271c324c74db82d36ee6b8ea21 (שני קומיטים מעל upstream/dev 6f0668b34: בדיקה ואחריה תיקון). נדחף.
כותרת PR: תיקון issue #7114 — לחיצה בקצה החלון בגובה האגודל תופסת את האגודל
שורש: RawScrollbar של Flutter. לעכבר, hitTestOnlyThumbInteractive בודק רק את _thumbRect, בזמן שהמסילה כוללת את crossAxisMargin=2 (AppTokens.scrollbarMargin, app_theme_data.dart:225) שבין האגודל לקצה. זו לא רגרסיה בקוד שלנו. זה המצב מאז שנקבע המרחק 2 (§850).
מקום התיקון: ScrollbarGutter (lib/widgets/feedback/app_scrollbar.dart), נקודת המעבר היחידה של כל פס אנכי. רק API ציבורי של ScrollbarPainter: hitTestInteractive, hitTestOnlyThumbInteractive, getThumbScrollOffset, getTrackToScroll, crossAxisMargin, thickness, scrollbarOrientation. אין fork של Flutter, אין שימוש ב-@protected, אין הגדרה חדשה ואין שינוי חזותי.
בדיקות: 5 חדשות. 3 נכשלות על הבסיס (0→480) ועוברות בענף. 2 מוודאות שמה שלא אמור להשתנות לא השתנה (מסילה מתחת לאגודל, מגע). test/widgets + design_system + library + 2 קבצים: בענף 5845/0/1, בבסיס 5840/0/1.
analyze ו-format נקיים. ui_lint בלי הפרות חדשות. לא הוסר ולא שונה שם של שום סמל.
קונפליקטים: merge-tree מול 50 ה-PRs הפתוחים, בלי קונפליקט חדש. אף PR פתוח לא נוגע ב-app_scrollbar.dart.
הבדל קטן שנשאר: בגרירה מהשוליים האגודל לא מקבל את צבע "נלחץ" של Material, כי ה-state הפנימי פרטי ב-Flutter. צבע הריחוף כן מופיע. הגלילה עצמה זהה.
השרשור: Y-PLONI סגר ("לא הבנתי"). אחרי ההבהרה של roeh-shorot ב-12.12 ה-issue נפתח מחדש, וכרגע הוא פתוח. כדאי לצרף ל-PR הסבר קצר עם המספרים.
צילומים: אין שינוי חזותי, ולכן לא נדרשים.
