READY
ANDROID-LOCAL-CHECK: Android (API 34, emulator or device), RTL, Hebrew UI, regular and compact density. Open a PDF and go 3→5→7→9. Tap at the edges of the back button (start edge, top, bottom, next to the divider) and at the edges of its arrow: every tap must act (back / list). Do the same in a text book (reader-back-location). Look at the bar width and the pill height (48) next to the 40/36 circles of plain icon buttons.
צילומי אמת ל-Linux (re8307s): qa-shots/re8307s-real @ 5bb730023. לפני = dev 8a2758fb2, אחרי = 10 הקומיטים של fix/pdf-back-touch-targets-re8307 (5ce5ea96a) ב-cherry-pick נקי על אותו dev. הענף עצמו לא השתנה, אין קומיטים חדשים.
מה נבדק: הסרגל (44 לפני, 67 עם חץ אחרי), התפריט פתוח (עמוד 7/5/3, בחירה בעמוד 5 עובדת), חלונית של 321 ושל 266 עם "קדימה". הצילומים לא מראים תקלה.
אין הודעת אינדוקס, דיאלוגים או snackbars בצילומים. הממשק בעברית. אין FLUTTER ERROR. הריצה הראשונה של לפני הייתה ההפעלה הראשונה (היה בה אינדוקס) ולכן לא נלקחה ממנה אף תמונה. כל שאר השלבים רצו פעם אחת.
ההערה REAL SHOTS NEEDED הוסרה מ-BODY. במקומה יש סעיף "צילומים מהאפליקציה" עם קישורים קבועים. Android לא צולם (אין KVM), ראו שורה 2.
להערת התור (notes/new29b.md, re8307 qa): הבחירה ברשומה מיושנת ו-PageDown לא נבדקו בריצה הזו. זה עניין של QA, ולא היה חלק משורת הצילומים.
