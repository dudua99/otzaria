READY
QA בלתי תלוי של 7617b (worker 00-G). לא נדרשו קומיטים נוספים. הענף fix/unsupported-link-plain-text-7617 @ adf14a45c, מעל upstream/dev e9d50c3de (ה-dev הנוכחי).
כותרת ה-PR: "תיקון issue #7617 — קישור שהאפליקציה לא יכולה לפתוח מוצג כטקסט רגיל". בגוף: Refs #7617, כי תיקון הנתונים בספרייה (lib7617) נפרד.
שחזור: הבדיקה החדשה, unfollowable_link_plain_text_test, הועתקה ל-dev. שם נכשלות 3 מתוך 4, ובענף כל ה-4 עוברות.
סיבת השורש: לא רגרסיה. InlineHtmlDocument ו-fwfh צבעו כל <a href>, ו-handleLink אף פעם לא פתח נתיב יחסי. התיאור ב-BODY נכון.
קוד: canFollow מכסה בדיוק את הענפים של handleLink ואת סכימות otzaria:// שהקורא מזריק (anchor, note, note-marker, book-note, inline-link).
בדקתי כל href שהאפליקציה מייצרת: link_anchor_markers, inline_notes_utils, numbered_note_markers, note_inline_render, ו-section_source_links (ב-HtmlEscape, מפוענח לפני הבדיקה). כולם עוברים.
המחיקה רק מוחקת מאפיין בתוך התגית, ולכן הטקסט הגלוי לא משתנה. text_source_map, selected_text_restore וההערות האישיות קוראים כולם ל-processText, ולכן הם עקביים.
safeLinkTarget מתיר נתיב יחסי, ולכן לא היה אפשר להשתמש בו במקום canFollow. התנאי המוקדם ב-handleLink מיותר מבחינת ההתנהגות, אבל זו שורה אחת ששומרת על מקור אחד לכלל. לא שיניתי אותו.
מסלולי רינדור (בדקתי את הטבלה ב-BODY): כל מקום שמשתמש ב-HtmlWidget/InlineHtmlText מקבל קלט מ-processText. החריגים הם book_versions_dialog ו-text_correction_editor, כמו שכתוב בטבלה, ו-plugin_correction (זה לא טקסט ספרייה).
שינוי לוואי (מתועד ב-BODY): קישורי file:, ftp:, tel:, javascript: ופעולות otzaria:// אחרות מתוך תוכן ספר כבר לא מוצגים כקישור. קודם fwfh/InlineHtmlText ניסו לפתוח אותם דרך מערכת ההפעלה.
המרת HTML/Word/ODT ממילא מגבילה את הקישורים לאותה רשימה. נתיב יחסי בספר אישי מומר לא נפתח גם קודם.
בדיקות: 124 קבצים קשורים. בענף 2004 עברו, 0 נכשלו, 0 דולגו. ב-dev, בלי הקובץ החדש, 1999 עברו, 0 נכשלו, 0 דולגו.
dart analyze ו-dart format --set-exit-if-changed על 5 הקבצים: נקיים. ui_lint --check תקין, וה-baseline לא השתנה.
התנגשויות: merge-tree מול dev נקי. בדקתי את כל 72 ה-PR הפתוחים: 18 מתנגשים כבר עם dev, ואין אף התנגשות חדשה.
issue #7617 פתוח, ואין PR פתוח אחר עליו.
צילומים: qa-shots/7617-real @ 829dfdc55 (9 קבצים, ההשוואות קיימות). להחלטת המתחזקים: אין.
בדיקה מקומית ב-Windows (מומלצת, לא חובה): לפתוח את תלמוד עשר הספירות סביב שורה 616 ולוודא ש"לשאלה" בצבע טקסט רגיל ולא לחיץ, ושקישורי מפתחות ב"שמירת שבת כהלכתה" עדיין עובדים.
