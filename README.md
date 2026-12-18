# #7771: תמונת גרירת טקסט נבחר, לפני ואחרי

old_* = הקוד של dev 1ac6201a7 (`_preview`: כרטיס 240x44, שורה אחת, Rubik 14, toImage ב-1x בלי devicePixelRatio).
new_* = הענף fix/drag-preview-follows-cursor-7771 (`buildSelectedTextDragPreview`), FrankRuhlCLM 22, אותו טקסט (בראשית א, א–ה).
בכל קובץ התמונה מצוירת בגודל הפיקסלים שלה, כמו ש-Windows מציג אותה (SHDRAGIMAGE.sizeDragImage), על רקע דף. הצלב האדום = מקום הסמן (ptOffset).
1x / 2x = devicePixelRatio של המסך. ב-old התמונה זהה ב-1x וב-2x, ולכן במסך 2x היא נראית בחצי הגודל.
הרינדור נעשה עם הפונקציות עצמן ועם קובצי הגופנים של האפליקציה, על Linux (flutter test, ‏render_7771_test.dart.txt). זה לא צילום של גרירה חיה: את הגרירה ב-Windows צריך לבדוק במחשב.
