READY
QA בלתי תלוי של prbody/perf30-join-fix. ענף perf/join-3012 @ f39c6a127 (לא נוספו קומיטים), מעל upstream/dev bcaafd11b (dev לא זז).
כותרת PR: ביצועים 29-30.12: חלונית הספרייה לא בונה מחדש את התוצאות באות נוספת. Refs #1692 (עבודת מהירות חלקית).
הוכחה: הבדיקה החדשה נכשלת על dev (Expected 0, Actual 46) ועוברת בענף.
בדיקות: 64 קבצים (test/library + מייבאי library_panel), -j 1: ענף 942/0; dev 941 + נכשלת רק הבדיקה החדשה.
סקירה (שורה בשורה): כל emit שמחליף את selectedMatchFilters בקבוצה שווה בתוכן: 704 (const {} כשהשאילתה השתנתה) משנה רק searchQuery/authorFilter, ש-builder לא קורא בלי שינוי אחר ב-buildWhen (במצב מחבר המסננים כבר const {} גם ב-dev); 786 משנה גם searchResults; 864 משנה searchResults; 924 משנה topics או תוכן. searchMatchKinds משתנה רק יחד עם searchResults. LibraryResultFilters.didUpdateWidget לא תלוי בזהות הקבוצה.
בדיקת QA שלי (לא בענף): צ'יפ מחבר on/off, אותה בחירה כקבוצה חדשה, אות אחרי בחירה — הרשימה מתעדכנת נכון (12/3/3/12/3/12/12).
סעיפי 8: אין החלטה שמוסקת מרשימה, אין חלון שני / DB / הגדרה חדשה; העלות לאחרים רק יורדת (פחות בנייה).
analyze/format נקיים, ui_lint 0 חדשות. merge-tree: dev נקי; #8306/#8419/#8509 (נוגעים בקובץ) בלי התנגשות חדשה.
אין שינוי חזותי; בדיקה חזותית מקומית לא נחוצה.
