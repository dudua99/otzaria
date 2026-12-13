READY
צילומי אפליקציה אמיתית ל-7100s13 (#7100). קוד לא השתנה, ואין PR מכאן.
BEFORE = upstream/dev 6f0668b34c. AFTER = local shots-after f4995d62b8 = upstream/dev + cherry-pick נקי של f25c90c160 ו-a8a036794f (הענף fix/commentary-search-snippet-partial-7100 @ a8a036794). הענף המקומי לא נדחף.
סביבה: Ubuntu 24.04 native, Flutter 3.50.1, WPE SDK 2.48.7 עם ספריות bookworm (lunar icu72/avif15/dav1d6 ו-libjpeg62 מקומפל), Xvfb :99 עם openbox, he_IL.UTF-8, ספרייה v41 (בלי אינדקס חיפוש; אין טוסט "אינדוקס" בצילומים: indexing texts=[]).
תרחיש: "משנה סוכה" שורה 24, ואז כרטיסיית מפרשים, חלונית "חיפוש" (כפתור החיפוש בסרגל), והשאילתה "אתרוג". total=3, snippets=2.
לפני: קטע תוספות יום טוב, partial=false, containsMatch=false, מתחיל ב"לולב. הוא כפת תמרים". זה הבאג.
אחרי: partial=true, containsMatch=true, מתחיל ב"... מפרש להו ברישא".
URLs (200):
https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7100-real/snippets_before_after.png (808x340, crop 400x340+880+200 של כל חלון; אזור השינוי לפי diff ‏292x224+899+306)
https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7100-real/before_commentary_search.png (1280x800)
https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7100-real/after_commentary_search.png (1280x800)
qa-shots/7100-real @ 208889a669
