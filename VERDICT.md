READY
QA עצמאי ל-re8230 (PR חוזר ל-#8230), ענף perf/unpack-from-parts-size-unpack-v3 @ 18775936fea2d1192fe784a53d167ed2755eea1c — ללא קומיטים נוספים מה-QA.
כותרת PR: ביצועים: התקנת הספרייה נפרסת ישר מחלקי ההורדה, בלי עותק מחובר של 2.17GB (Refs #1692)
Refs #1692 (כמו #8230; לא תיקון מלא של ה-issue).
שתי הרגרסיות מסקירת Y-PLONI תוקנו יחד, בשורש (additionalDownloadSpace):
1. הערכת חסר: השיא כולל עכשיו segmentAssemblyOverhead של אותו PatchDownloader שמוריד בפועל (ההתקנה: _createDownloader משותף לאומדן ולהורדה; העדכון: ה-downloader של ה-repository, אותם maxConnections/threshold). נבדק בקוד הספרייה @4abff0017: התכנית השמורה/החדשה זהה לזו של downloadToFile.
2. הערכת יתר: חלק בגודל מלא נספר כקיים גם בלי sidecar; אומת בקוד: _downloadToFileLocked → _adoptSameContent מגבב ומאמץ בלי רשת; חלק חלקי בלי validator נמחק — והאומדן לא סופר אותו (עקבי).
fail-before: 5 הבדיקות החדשות ב-download_space_test נכשלות כששתי השורות מנוטרלות (assembly=0, בלי _reusablePartBytes); בענף 98/98 בארבעת קבצי הבדיקה הקשורים.
רוחבי test/empty_library + test/library_update + test/utils (-j 1): ענף 3683/50/5, dev 29ee380c6 3670/50/6 — אותן 5 (הרשאות root); ה-6 בבסיס היא plain_text_book (תלויה בזמן, עוברת לבד 9/9).
dart analyze נקי, dart format נקי (13 קבצים), ui_lint --check: 0 חדשות, pubspec.lock לא נגע.
קונפליקטים: merge-tree מול dev נקי; מבין PR פתוחים >=7800 שנוגעים באותם קבצים: #8213 — אין קונפליקט חדש; #8230 (הסגור, הקודם) — מתנגש, צפוי.
נקודות QA (סעיף 8): לא UI, אין החלטה מתוך snapshot; עלות לאחרים — stat לכל חלק בזמן האומדן בלבד.
שארית (נכתב ב-BODY תחת להחלטת המתחזקים): חלק בגודל מלא שנפגם בדיסק אחרי אימות נספר כקיים, ובהורדה החוזרת חסר עותק הצירוף שלו (~רבע חלק). כך גם LibraryMirrorExporter._ensureSpaceForPlan של הספרייה. אותו דבר לחלק בגודל מלא שנשאר מגרסה קודמת (אותו נתיב seforim.db.zst.part-N): נספר כקיים, המוריד מגבב, מוחק ומוריד; ההפרש הוא רק עותק הצירוף. לא חסם.
בדיקה חזותית מקומית: לא נדרשת (לא חזותי). לא נבדק: Windows, הסוויטה המלאה (CI).
