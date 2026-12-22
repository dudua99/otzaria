NOT READY
NEEDS REPORTER: הדוח e3b5a7f2 נשלח מ-0.9.98+99803 = התג 0.9.98.3, שאין בו אבחון תקיעת חיפוש שמות (book_title_search_diagnostics.dart נוסף ב-b4df750a1 ב-19.11, אחרי התג). לכן השורה 'Library title search stall' שביקש 7877-fix לא יכולה להופיע בדוח הזה. מה שכן אפשר לבדוק בדוח (מנהל): רשומת 'AppHang: UI thread not responding' של hang_monitor.cpp, שקיים ב-0.9.98.3 (סף 5 שנ', זמן ערות בלבד). לפי הטריאז' אין ברשומות תקיעה. אם כך, ה-thread של הממשק לא נחסם 5 שנ' רצופות.
שלוש מדידות חדשות על upstream/dev f4a5074dc עם ספרייה v44 ו-DataRepository.findBooksAndCategories (המסלול של חיפוש הספרייה). כולן על 2 ליבות (taskset), ואף אחת לא שחזרה תקיעה:
1. התהליך הוקפא 5 דק' (SIGSTOP) ואז הופשר (SIGCONT), כמו שינה: החיפושים הראשונים אחרי ההתעוררות 45/43/23/15/16ms. לפני כן 11-19ms.
2. אותו דבר, ובזמן ההקפאה גם drop_caches (מטמון קבצים קר): 14/11/16/14/17ms.
3. כל זיכרון התהליך הוצא ל-swap דרך memory cgroup (RSS ‏28MB, anon ‏40kB, swap ‏337MB) ואז הופשר: החיפוש הראשון 348ms, אחריו 41/154/27/25ms. מיד אחר כך חיפוש כל 5 שנ' במשך אינדוקס מלא (cgroup ‏4GB): n=89 (עד 4500/8372 ספרים), חציון 45ms, p95 ‏73ms, מקס' 216ms.
לא מצאתי במסלול ההתעוררות קוד שחוסם את חיפוש השמות. נבדקו my_update_widget onResume, SqliteMemoryPressureObserver, TalmudDafAvailability.refreshIfChanged ו-DataRepository.library. המייל למדווח נשלח 21.12, ועד 22.12 15:00Z אין תשובה. אין קוד ואין ענף.
