## מה היה שבור

ריחוף על הכרטיסייה **הפעילה** הציג חלונית עם תמונה ממוזערת של התוכן, אבל התוכן הזה כבר מוצג על המסך. המדווח השווה ל"זית", שם תמונה ממוזערת מוצגת רק לכרטיסיות אחרות.

## מקור (תשובה ל-palmoni5: "מי הוסיף, וזה כבד?")

- התמונות הממוזערות נוספו ב-66b60abbe (yom-chadash, 30.11.2026, "feat(tabs): prepare bounded thumbnail previews on mouse hover"), כחלק מ-#6370 (issue #6162), שמוזג ב-1.12.2026. כלומר הן קיימות כשבוע, לא חודשים. 884cb795f, באותו PR, קבע שבריחוף מוצג השם המלא גם כשהכותרת קצרה.
- `TabTitleTooltip` (`lib/navigation/view/tab_visuals.dart`) עוטף כל כרטיסייה ב-`TabThumbnailTooltip`, בלי לבדוק אם היא הפעילה.
- **מתי מצלמים:** (1) פעם אחת כשכרטיסייה מפסיקה להיות פעילה (`_refreshThumbnail(previous)` ב-`reading_tab_strip.dart`); (2) בכל פתיחה של חלונית ריחוף (`_TabThumbnailBody` קורא ל-`cache.refresh`). בכרטיסייה הפעילה, (2) היה צילום מיותר בכל ריחוף.
- **גודל:** עד 240×170 פיקסלים לוגיים × יחס פיקסלים של עד 2, כלומר עד 480×340 RGBA, כ-0.65MB לתמונה.
- **כמות:** `TabThumbnailCache` שומר עד 12 תמונות ועד 8MB בסך הכול, מצלם עד 2 תמונות במקביל, ומצלם רק כרטיסייה שהתוכן שלה כבר נבנה (`RenderTabContentBoundary.canCapture`). כרטיסייה שלא נפתחה מציגה רק את השם.

## התיקון

- `TabThumbnailScope` יודע אם הכרטיסייה פעילה (`selected`, מועבר מ-`ReadingTabStrip`).
- בכרטיסייה הפעילה, `TabThumbnailTooltip` מקבל מטמון `null`. החלונית עם השם המלא נשארת בדיוק כמו בשאר הכרטיסיות, כולל המיקום והעיגון בהתרחבות עמודת הכרטיסיות, אבל אין בה תמונה ולא מתבצע צילום.
- אחרי מעבר לכרטיסייה אחרת, הכרטיסייה שהייתה פעילה מציגה שוב תמונה ממוזערת כרגיל. גם זה נבדק.
- אין הגדרה חדשה.

## בדיקות

- בדיקת אימות (קומיט ראשון, `reading_tab_strip_thumbnail_test.dart`, "hovering the selected tab shows its title without a thumbnail"): נכשלת על הבסיס ועוברת עם התיקון. בבדיקות הקיימות של התמונה הממוזערת, הריחוף הוא עכשיו על כרטיסייה שאינה פעילה, כי על הפעילה כבר אין תמונה.
- 19 קבצי הבדיקה שמייבאים את `tab_thumbnail_tooltip.dart`, `tab_visuals.dart`, `reading_tab_strip.dart` או `tab_thumbnail_cache.dart`, `flutter test -j 1`: upstream/dev (80df44ceb) + התיקון — 450 עברו, 0 נכשלו; upstream/dev — 449 עברו, 0 נכשלו. ההפרש הוא הבדיקה החדשה. בגרסה הראשונה של התיקון (69dfe4f94) נכשלו 4 בדיקות קיימות של ריחוף עם השם המלא ושל עיגון בהתרחבות העמודה. הקומיט השלישי מתקן את זה, ושום בדיקה לא שונתה כדי שתעבור.
- `flutter analyze` — אין בעיות. `dart format --set-exit-if-changed` — נקי. `dart tool/ui_lint_cli.dart --check` — תקין, 0 חדשות.
- אין התנגשות עם upstream/dev, ואין התנגשות חדשה מול ה-PR-ים הפתוחים.

## צילומים מהאפליקציה

צילומים מהאפליקציה האמיתית (בניית Linux על Xvfb, ספרייה v41), ענף `qa-shots/6753-real`:
- ריחוף על הכרטיסייה הפעילה, לפני: ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6753-real/hover_active_before.png)
- ריחוף על כרטיסייה אחרת, לפני ואחרי (הקבצים זהים בייט לבייט): ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6753-real/hover_other_after.png)

<!-- REAL SHOTS NEEDED: AFTER = upstream/dev + 97a842595 + 69dfe4f94 + 671097647; ריחוף על הכרטיסייה הפעילה "שמות" (שתי כרטיסיות: בראשית, שמות פעילה) — צפוי: חלונית עם השם "שמות" בלבד, בלי תמונה. הצילום hover_active_after.png בענף qa-shots/6753-real צולם לפני הקומיט השלישי (אז לא הייתה חלונית כלל) ואינו תקף. -->

Closes #6753

<!-- SUITE -->
