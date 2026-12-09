NOT READY
כבר תוקן ב־upstream/dev. המדווח רץ על גרסה שלפני התיקון.
- הגרסה בדיווח: 0.9.98+99803. זה התג 0.9.98.3+809 ‏(6be9c0acd, ‏2.11.2026), שבו pubspec.yaml הוא version: 0.9.98+99803.
- בגרסה הזו נושא ה־tooltip היה TextStyle(color: cs.onSurface), בלי fontFamily. ה־Tooltip של Material מחליף את סגנון ברירת המחדל כולו ב־textStyle של הנושא, ולכן הטקסט קיבל את גופן ברירת המחדל של המנוע ולא את Segoe UI. בגופן כזה התקנת גופנים חדשים ב־Windows יכולה לשנות את התצוגה, וזה בדיוק התסמין שתואר.
- התיקון d1ff52ab6, ‏"fix(theme): preserve UI font for tooltip shortcuts (#5331)", ‏19.11.2026. ‏#5331 סגור, ועסק באותה סיבה ("הפונט אנגלית שלי מציג סמלים משונים"). התיקון קבע ב־_tooltipTheme את fontFamily: uiFontFamily ‏(Segoe UI ב־Windows) ואת fontFamilyFallback, ‏lib/theme/app_theme_data.dart:406-410 ב־abb5a3b41.
- אף תג 0.9.9x שפורסם לא מכיל את d1ff52ab6, שנבדק עם merge-base --is-ancestor. גרסת 0.9.99 תכיל אותו.
- אימות: הוספתי זמנית את theme.tooltipTheme.textStyle לרשימת הסגנונות בבדיקת החוזה test/design_system/contracts/theme_contract_test.dart ("גופן הממשק של הפלטפורמה", Windows), והבדיקה עוברת על upstream/dev. כלומר ל־tooltip יש Segoe UI והרשימה האחידה. השינוי לא נשמר.
הצעה (לא חובה): שורה אחת, theme.tooltipTheme.textStyle, ברשימה שבבדיקת החוזה, כשמירה מפני חזרה. אפשר לבקש כפריט נפרד.
המלצה: להגיב ב־issue שהתיקון ייכנס בגרסה הבאה (0.9.99), ולסגור.
לא נוצר ענף קוד.
