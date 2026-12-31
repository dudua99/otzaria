READY
QA בלתי תלויה של fix/daf-note-hover-8605 @ bb4abae50 (על dev aa70ad07f). לא נדרשו תיקונים: הענף נשאר כמו שהוא, בלי commits של QA.
כותרת PR: תיקון issue #8605 — ריחוף על הערה אישית בצורת הדף מציג אותה. Fixes #8605 (תיקון מלא של מה שדווח).
כשל על הבסיס: שני קבצי הבדיקה, שהועתקו ל-worktree של upstream/dev, לא מתקמפלים (אין hasNotes/noteIdsAt/onNoteHover/noteId). זה צפוי: הריחוף לא נבנה מעולם. אימתתי: git log -S onNoteHover / showPersonalNotesPreview על lib/tzurat_hadaf ב-dev ריק, והסימון נוסף ב-fc0c3f11f עם לחיצה בלבד.
בדיקות (‏-j 1, ‏test/tzurat_hadaf + text_book_bloc_test + fixed_page_reader_responsive_test): בענף 748 עברו, 8 דולגו, 0 נכשלו. ב-dev ‏745 עברו, 8 דולגו, 0 נכשלו. שתי הריצות שלי.
analyze ו-dart format על 5 הקבצים נקיים. ui_lint: 0 חדשות, baseline.json לא השתנה. אין הגדרה חדשה.
קריאת הקוד: אותה חלונית (showPersonalNotesPreview), אותה השהיה (hoverPreviewDelay 280ms), ואותה סגירה ומעבר אל החלונית (scheduleHide/cancelScheduledHide, onEnter של החלונית מבטל, וחלונית מקובעת לא נסגרת). הניווט בקישור שבתוך ההערה זהה לחלונית ההערות של אותו מסך (tab.lines.scrollToLine).
רצפים מהירים: יציאה לפני 280ms מבטלת את הטיימר. הערה שנמחקה עד שהטיימר רץ מסוננת לפי bloc.state.locatedNotes, ואז אין חלונית. מעבר מהערה A ל-B מחליף את החלונית. dispose מבטל את הטיימר וסוגר את החלונית רק בחלון שבו היא הוצגה.
מגע: בלי onHover. pointerDown רק מאפס. גרירת בחירה: אין hover בזמן שהכפתור לחוץ. בלחיצה הרגילה ההערה נפתחת בחלונית הצד כמו קודם.
עלות: בעמוד בלי הערות אין שום עבודה (hasNotes). בעמוד עם הערות כל תנועת עכבר מבצעת את אותו חיפוש שהלחיצה מבצעת: סריקת הקטעים של העמוד לכל הערה. בלי קריאות DB ובלי setState. אין שינוי למאזינים אחרים.
שינוי ה-spec (עמוד חדש, הערות, תוספים) סוגר את החלונית. מקרה קצה: אם העכבר בתוך החלונית בזמן שהספר מתעדכן (נניח שהערה נשמרה בחלונית הצד), החלונית נסגרת ונפתחת שוב בתנועה הבאה מעל ההערה. לדעתי זה לא חוסם.
התנגשויות: merge-tree מול dev נקי. מתוך 63 PRs פתוחים, 7 נוגעים באותם קבצים. התנגשות חדשה אחת: #8510 שלנו (פיצול talmud_daf_view.dart). #8337 ו-#3036 מתנגשים כבר מול dev, וכל השאר נקיים.
פתרון מוכן להתנגשות עם #8510: הענף fix/daf-note-hover-8605-on8510 @ b12768322 = #8510 ממוזג עם הענף הזה. השדות ו-_highlightsChanged עברו ל-talmud_daf_pager.dart, ו-_cursorAt/_menuArea/_hoverNotes ל-talmud_daf_pager_context_menu.dart. analyze נקי, ו-daf_target/daf_highlights/talmud_daf_view עברו 105/105. מי שנכנס שני יכול להעתיק משם.
REAL SHOTS NEEDED (כמו אצל הכותב): ב-v44 אין fixed_page_*, וצורת הדף לא נפתחת על המכונה הזו. מומלצת בדיקה ידנית/צילום עם v45 לפי ההערה ב-BODY.md.
