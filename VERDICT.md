NOT READY
NOT A BUG: works as designed. Turning off the markers is remembered only when the existing setting "שמירת התאמות לכל ספר בנפרד" is on (default off), exactly like nikud/teamim/punctuation. The panel footer already says "השינויים חלים על כרטיסייה זו בלבד". MAINTAINER DECISION: should a panel choice be saved per book even when that setting is off?
בדקתי על upstream/dev e0293da15. השמירה לספר עוברת דרך persistToBook=enablePerBookSettings (text_display_bar_button.dart → _onApplyDisplayPatch → persistPerBookDisplayPatch). הטעינה ב-LoadContent קוראת את קובץ הספר רק כשההגדרה דלוקה.
אין רגרסיה: ההתנהגות קיימת מאז a780332ef (3.9.2026, המודל המאוחד של תצוגת הטקסט). שום קוד אחר לא מדליק את הציונים מחדש.
אימתתי בבדיקת bloc של פתיחה מחדש אמיתית (ApplyDisplayPatch, סגירה, bloc חדש, LoadContent), Flutter 3.50.1, 2/2 עוברות: עם ההגדרה דלוקה הציונים נשארים כבויים, ובלעדיה הם חוזרים. הבדיקה ב-wip/fix-7663 512e7cd7e, לא ל-PR.
אין ענף תיקון ואין שינוי קוד.
"ספרים מקבילים": אין היקף קיים כזה, יש רק ספר בודד או ברירת מחדל כללית. הוספת היקף = הגדרה חדשה, ולכן לא נעשה.
חלק ב' (כיבוי ברירת מחדל לפי סטטיסטיקה) = החלטת מתחזקים, קשור ל-#7152. לא מומש.
הצעה לתגובה למדווח: להפעיל "שמירת התאמות לכל ספר בנפרד" (הגדרות ← טקסט ← הגדרות לפי ספר), או לכבות את ציוני המפרשים בכל הספרים בהגדרות ← טקסט ← תצוגת הטקסט.
