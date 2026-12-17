NOT READY
LIBRARY: Otzaria/SeforimLibrary (generator/sefariasqlite, Sefaria text import): inline Sefaria anchors <a data-ref="…" href="/Talmud_Eser_HaSefirot,…"> are copied verbatim into line_content. The app colors every <a href> and handleLink ignores a relative "/" href → brown dead word. v43: 6,403 such links in 5 books (תלמוד עשר הספירות 6,252; כף החיים או"ח 77, יו"ד 72; תוספות ב"ק 1; דרשות מהר"ל 1).
בדקתי ב-seforim.db v43 (v43-20261212161059). לספר 7502 אין אף קישור לעצמו בטבלת link, ולשורות 616 ו-618 אין קישורים בכלל. ההשערה שבהערות ("יעד באותו ספר ובאותו מקום דרך openLinkTarget") לא נכונה: אין כאן קישור LINKER.
בדקתי ב-upstream/dev e0293da15. inline_html_document.dart צובע כל <a href>. HtmlLinkHandler.handleLink מחזיר false לנתיב יחסי, ו-isPreviewHoverableUrl מחזיר false. זו לא רגרסיה, כי קישורים כאלה מעולם לא נתמכו.
במסד אין כותרות או הפניות באנגלית, ולכן האפליקציה לא יכולה לפתור data-ref של ספריא. מקום התיקון הוא בייבוא בספרייה, שם כבר יש מיפוי בין ref של ספריא לשורה.
אפשרויות לספרייה: להמיר לקישור פנימי (שורת link + link_anchor, או otzaria://inline-link), או להסיר את <a> ולהשאיר את הטקסט. הפירוט ב-BODY.md.
אפשרות לאפליקציה (להחלטת המתחזקים, לא מומשה): להציג <a> עם href שלא נתמך כטקסט רגיל, בלי עיצוב קישור.
את התצוגה המקדימה בריחוף שהמדווח תיאר אי אפשר להסביר מהנתונים. השאלות למדווח (16.12) עדיין פתוחות.
אין ענף תיקון ואין שינוי קוד. תוכן מהמאגר הפרטי לא צוטט: SeforimLibrary מתואר במילים בלבד.
