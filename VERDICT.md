NOT READY
MAINTAINER DECISION: ניסוח חדש לפריט התפריט "הצג רק מפרש אחד (נשמר לספר)". Nathaniel-260 (9.12 23:21Z) העביר את הניסוח ל-Bshlomecha; Bshlomecha (9.12 23:40Z) הציע בתנאי ("אם רוצים") שתי חלופות: "הצג מפרש יחידי" או "הצג בספר זה מפרש יחיד". אף מתחזק לא בחר, ולא אישר שמשנים.
מה הפריט עושה (dudua99 בשרשור, נבדק שוב על upstream/dev 6f0668b34): תת-תפריט בלחצן הימני > מפרשים (3f21f242dc, #6183) — בחירת מפרש מחליפה את כל בחירת המפרשים בספר במפרש הזה בלבד ונשמרת לספר.
אם תיבחר חלופה — שינוי מחרוזת בלבד, 5 מקומות: lib/book_common/utils/commentators_menu.dart:48 (ברירת המחדל), pdf_book_screen.dart:1154, combined_book_screen.dart:1622, simple_text_viewer.dart:2720, ומפתח ה-l10n (settings_en.arb:687 + settings_catalogs.g.dart:789, באנגלית "Show only this commentator in this book"). הערה: "הצג בספר זה מפרש יחיד" כבר אומר שהבחירה נשמרת לספר, ולכן אפשר להוריד את "(נשמר לספר)"; עם "הצג מפרש יחידי" כדאי להשאיר אותו.
לא נגעתי בקוד ולא נדחף ענף.
