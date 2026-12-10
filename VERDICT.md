READY
7067bs: צילומים אמיתיים לענף fix/tab-search-tooltip-shortcut-7067 @ 2b2346cf8 (בלי שינוי קוד בענף). BODY.md כאן = ה-BODY המלא של 7067b-fix: הסימון REAL SHOTS NEEDED הוחלף בסעיף "צילומים מהאפליקציה" (qa-shots/7067-real @ ea81cf04b). גם prbody/7067b-fix עודכן כך.
סביבה: Ubuntu 24.04 native, Flutter 3.50.1, WPE 2.48.7 + sonames של lunar, Xvfb 1920x1080 + openbox, he_IL.UTF-8, ספרייה v41 (DB בלבד), חלון 1280x800, DPR 1.
לפני = upstream/dev 2e78cbd90; אחרי = 7cbccfe06 + 2b2346cf8 ב-cherry-pick על אותו dev.
הוכחות מהלוג ([SHOTS], הדוח המלא ב-prbody/7067bs-shots): שני ספרים פתוחים, TabSearchButton אחד (rect 1143,4 32x32), ריחוף אמיתי ב-xdotool mousemove על מרכז הכפתור.
לפני: "tooltip texts: {חיפוש כרטיסיות}" (בהיר וכהה). אחרי: "tooltip texts: {חיפוש כרטיסיות (CTRL + SHIFT + A)}" (בהיר וכהה).
הפרש הפיקסלים בין לפני לאחרי מוגבל לאזור ה-tooltip: 247x31+1015+44 (בהיר), 243x29+1019+44 (כהה). אין הודעת אינדוקס בתמונות.
תמונות השוואה: compare_tooltip_light/dark (חיתוך 400x110, לפני למעלה ואחרי למטה) + 4 חלונות מלאים.
הערה טכנית: ב-LiveTestWidgetsFlutterBinding צריך binding.shouldPropagateDevicePointerEvents = true, אחרת אירועי העכבר מ-xdotool לא מגיעים לאפליקציה (מתועד ב-REPORT).
