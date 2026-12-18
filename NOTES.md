# 7671r2: מחקר (upstream/dev a30fecf4d, 0.9.98.3+809)

## מה ידוע
- דוח 8010d24f (0.9.98+99803): ספרייה v43 (12.12 21:46Z), ריצה "Indexing run 2026-12-12T23:47:53, Completed true, Processed 669/669, Indexed 669, Failures 0". אין "כשל חיפוש".
- 18.12: אחרי אינדוקס מחדש (5 שגיאות) "וסת המורכב" מחזיר יותר מ-100 תוצאות. כלומר התוכן לא היה באינדקס לפני כן, או שהיה ישן. הסבר הדירוג (prbody/7671r-fix, מנוע <7.3.0) לא מסביר חיפוש מדויק שמחזיר 0.

## איפה מוצגות השגיאות (שאלה ב)
| מקום | מה מוצג |
|---|---|
| הגדרות > ספרייה > אינדקס חיפוש | "האינדוקס הושלם עם {count} בעיות; הפרטים נשמרו ביומן השגיאות" (רק מספר) |
| הודעה בסוף הריצה | dev: "האינדוקס הושלם, מלבד N ספרים שלא אונדקסו (כגון "X" — קובץ לא קריא או מוגן). לחץ לפרטים." / 0.9.98.3: "האינדוקס הסתיים עם N בעיות; הספר "X" לא אונדקס. לחץ לפרטים." הלחיצה פותחת את errors.txt |
| errors.txt | "=== Indexing failures <UTC> ===" ולכל כשל Kind, Retryable, Book, Path, Error, Stack |

- ניסיון חוזר: timeout, engineWrite ו-unknown נשארים לא מאונדקסים, ולכן hasUnindexedBooks=true וההפעלה הבאה מנסה שוב.
- קבוע: passwordProtected, pdfUnsupported, permissionDenied, unreadableDocument ו-crashedApp. הספר מקבל מסמך ריק (_markPermanentFailure → _writeEmptyBookMarker), נחשב מאונדקס ולא נבדק שוב עד איפוס. partialPdf היא אזהרה בלבד: הספר מאונדקס, ורק חלק מהעמודים נשמטו.

## מסלולים שנבדקו לאינדקס חסר בלי הודעה (שאלה א)
1. בחירת ספרים (_runIndexing / buildWorkList): ספר נכנס לעבודה כשהוא !isBookIndexed, או כשהוא ממתין להחלפה (PendingReindexStore, נשמר לפני תחילת הכתיבה). דילוג קורה רק כשהספר כבר ברשימת indexedFilePaths.
2. זיהוי שינוי אחרי עדכון ספרייה (StampChangeDetector): ספר שה-sourceHash שלו שונה, או שה-metadataHash/textHash שלו אפס, מסומן כשינוי. חותם אפס פירושו "אנדקס מחדש".
3. אצוות ספרייה (_indexLibraryBatch): ספר שהמנוע החזיר עבורו missing/unavailable/failed עובר למסלול ספר-ספר. שם כשל נרשם כ-IndexingFailure.
4. קריסה: IndexingCrashCanary. אחרי קריסה האינדוקס עובר ספר-ספר, ורק הספר האשם מקבל crashedApp, שהוא כשל קבוע עם סמן ריק.
5. רשימת הספרים לא נקראה: #7676 / PR #7788 על אותו פרופיל מחשב (allUsers, ProgramData, Build 26300). שם, כשל בקריאה הפך ל"אינדקס לא קיים" או למצב לא עקבי.
אף אחד מהמסלולים לא מוכח אצל המדווח. 4 ו-5 משאירים עקבות ב-errors.txt ("Indexing failures" עם crashedApp, או "Search Index Books Read Failure" ב-dev).

## מה יכריע
- errors.txt מהדוח החדש (5 הכשלים: Kind/Book) וכל רשומות האינדוקס מ-12.12.
- אם אחד מ-5 הכשלים הוא ספר רשמי ש-Kind שלו קבוע, זה מסלול "סמן ריק", ואז כדאי לדון בניסיון חוזר לכשלים קבועים אחרי עדכון גרסה.
