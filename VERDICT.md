NOT READY
ASSIGNED ONLY TO palmoni5: issue #7400 (פתוח, 15.12) משויך רק ל-palmoni5. לפי WORKER.md SWEEP 13.12 ("everything except issues assigned only to palmoni5") הוא לא נכלל. לא נכתב קוד.
גם בלי השיוך מדובר ב-LIBRARY ובהחלטת קטלוג. העובדות:
- המדווח מבקש שהמדרשים יוצגו לפי סדר התנ"ך ולא לפי א"ב, ו"בעוד הרבה מקומות".
- האפליקציה ממיינת לפי orderIndex מהמסד: lib/library/models/catalog_order.dart, ‏compareBooksByCatalog / compareCategoriesByCatalog. כשיש שוויון היא ממיינת לפי כותרת ואז לפי מזהה. ברוב המדפים orderIndex = 999, ולכן הסדר בפועל אלפביתי.
- התיקון שייך לנתוני הסדר שנכנסים לבניית seforim.db (Otzaria/otzaria-library ForDB / Otzaria/SeforimLibrary), ולא לקוד האפליקציה. מיפוי סדר קבוע בקוד, כמו talmudBavliPdfSederPlacement, לא יתאים לעשרות קטגוריות.
- MAINTAINER DECISION: מה הסדר הרצוי לכל קטגוריה, ומי מחזיק אותו (קטלוג). צריך לבקש מהמדווח לפרט את הקטגוריות הנוספות.
אין PR פתוח שמכסה את זה. לא נדחף שום ענף קוד.
