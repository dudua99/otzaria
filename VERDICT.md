READY
QA בלתי תלוי ל-6964r (worker 99-U6). לא נדרשו תיקונים; לא נדחפו קומיטים.
ענף: fix/remove-single-commentator-item-6964 @ 3035fbe782 (2 קומיטים מעל upstream/dev aa2dcb38d; dev לא זז מאז, merge-tree נקי).
כותרת PR: הסרת הפריט 'הצג רק מפרש אחד' מתפריט המפרשים (לפי Y-PLONI ו-Nathaniel). נושא קומיט התיקון: "תיקון issue #6964 — הסרת הפריט 'הצג רק מפרש אחד' מתפריט המפרשים".
Closes #6964, Refs #6183. ההחלטות מצוטטות לפי notes/6964r.md (דפי GitHub חסומים כאן, 403). #6964 פתוח, #7234 סגור.
הוכחת כישלון על dev: 7 קובצי הבדיקה של הענף הועתקו ל-worktree של dev. 5 נכשלים: pdf_toggle +5 -1, commentators_context_menu +34 -5, combined_view_context_menu +5 -2, simple_text_viewer_context_menu +15 -1, simple_text_viewer_menu_entries +7 -2. 2 עוברים, כי מהם רק נמחקו בדיקות. בענף: כולם עוברים.
סקירת diff: הוסר רק מה שהיה קיים בשביל הפריט: selectOnlyLabel, onSelectOnlyCommentator, exclusiveChoices, והמסלול ב-PDF (expand, _expandCommentatorRequest, expandCommentatorRequest בחלונית). git grep: אין שאריות. שאר השינויים של 8b2977c43 נשארו, כי הם כלליים: שמירת בחירה גם בספר אישי, וביטול ניווט ב-pan-zoom. חישוב grouped/ungrouped חזר למקומו שלפני 8b2977c43.
בדיקות: test/pdf_book + test/text_book + test/book_common + test/settings/l10n. בענף 5788 עברו, 1 דולגה, 0 נכשלו. בבסיס 5792 עברו, 1 דולגה, 0 נכשלו. ההפרש של 4 הוא הבדיקות שהוסרו.
flutter analyze על כל הפרויקט: נקי. dart format: נקי. ui_lint: 0 חדשות. generate_settings_l10n: הקטלוג מעודכן.
התנגשויות: נבדקו 53 PR פתוחים. התנגשות חדשה אחת, ב-#7262 של ypl, ב-4 קבצים: pdf_book_screen, combined_book_screen, simple_text_viewer ו-pdf_toggle_commentators_pane_test. היא כבר מתועדת אצל המפיק. הפתרון הוא למחוק את שורות selectOnly ואת keepOpen על הפריט שהוסר.
צילומים אמיתיים: qa-shots/6964r-real @ a1e157d59 (לפני/אחרי/השוואה). לא פתחתי את התמונות.
אין הגדרה חדשה. אין צורך בבדיקה חזותית מקומית נוספת.
