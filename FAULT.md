# libupd-2: אחרי עדכון, ריצת אינדוקס של 210 שניות על 4,291 ספרים, ורשומה "איטית" ב-errors.txt

צעדים: כמו libupd-1, שלב upd (libupd0101/log-upd.txt ו-run-upd.txt).
- העדכון החזיר changedBookIds=4404 ו-requiresFullIndexRefresh=true. בפועל רק 772 ספרים שינו טקסט, נוספו 62 ונמחקו 113 (libupd0101/changed.txt, השוואה של v44.db מול v45.db).
- המנוע (SeforimBackend) כתב נכון רק 835 ספרים: booksToWrite=835, וסיים אחרי כ-324 שניות.
- ובמקביל IndexingRepository.runIndexing קיבל את כל 4,291 הספרים ("📚 התחלת אינדוקס: 4291 ספרים (4291 מוחלפים)"). הוא העביר אותם באצוות ספרייה של 1ms כל אחת, ובכל זאת רץ 210 שניות. ב-errors.txt נכתב:
  Duration: 210s / Processed: 4291/4291 / Indexed: 4291, ובזמני העבודה: engine 78ms, preparation 132ms, commit 0.9ms.
- הזמן הולך על yieldToIndexingForeground() (lib/indexing/utils/indexing_yield.dart), שממתין עד 50ms לסוף פריים. הלולאה בספר-ספר (indexing_repository.dart, בסביבות שורה 1202) עוברת בו גם על ספר שכבר טופל באצוות ספרייה (libraryBatches.handled.remove). 4291 × 50ms ≈ 214s.
  הערה: המדידה נעשתה ב-integration test עם framePolicy fullyLive, שבו תמיד מתוזמן פריים. באפליקציה רגילה צריך למדוד את אותו הדבר (שורת idxtime0101).
- ההשפעה: אחרי כל עדכון ספרייה נכתבת ב-errors.txt רשומת "Indexing run" איטית, שסופרת 4,291 ספרים "מאונדקסים". אם אותו מנגנון פועל גם בבנייה המלאה, הוא חלק מ-1470s מול 299s (idxtime0101).
