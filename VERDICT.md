READY
מדידת ההמתנה למנוע לפני ריצת אינדוקס בשלב חדש engineWait של Work times (המשך #8045, Refs).
ענף: fix/index-run-engine-wait-8045 @ 89d0a06fc, מעל upstream/dev 4ba95a19d. שני קומיטים: בדיקה, ואז תיקון.
כותרת PR: תיקון issue #8045 — מדידת ההמתנה למנוע לפני ריצת אינדוקס ב-Work times
נמדדות: requiresManualReindex, _blockIndexingOnTempFallback ו-indexedBooksReady (כולן await engine) → engineWait. הקנרית ו-forgetIndexed → preparation.
לא הוספתי את ההמתנה ל-preparation, כי אז אי אפשר היה להבחין בדוח בין המתנה למנוע לבין הכנה. השלב החדש הוא שורה אחת בלוג ולא נראה בממשק.
בדיקות: test/indexing בענף 543/0, ב-dev 541/0. שתי הבדיקות החדשות נכשלות בלי התיקון (null).
קונפליקטים: אין קונפליקט עם #8117, #8109 ו-#8121. #6283 מתנגש באותם 4 קבצים גם מול dev, ולכן אין קונפליקט חדש.
אין שינוי חזותי ואין הגדרה חדשה.
