NOT READY
MAINTAINER DECISION + צריך מדידה: זו החלטת תכנון שהתקבלה במכוון ב-#6586 (מוזג 7.12 19:54Z), ואין עליה תגובת מתחזק.
- המנגנון כבר קיים: LibraryUpdatePipeline.chainVerification (lib/library_update/repository/library_update_pipeline.dart:16-20) — "הרשת מאמתת כל צעד; הכונן מאמת פעם אחת, בסוף השרשרת". המימוש עצמו הוא שינוי של שורה אחת (sequential → onceOnLastStep).
- הנחת היסוד של ה-issue ("כל אימות עובר על כל המסד המלא") אינה מדויקת. ב-everyStep (רשת) כל צעד מאמת רק את הטבלאות שהשתנו (partial:true, library_chain_verification.dart:53-59), ואחר כך יש מעבר אחד בסוף לטבלאות שנדחו. ב-onceOnLastStep (כונן) מאמתים את כל המסד פעם אחת (partial:false).
- לכן לא ברור שהמעבר מהיר יותר ברשת. זה תלוי במספר הצעדים ובגודל הטבלאות שהשתנו, ואין כאן נתוני זמנים: LibraryUpdateTimings נכתב ללוג רק במסלול overlapped (library_update_repository.dart:469).
- המחיר: ברשת, צעד פגום יתגלה רק בסוף השרשרת, אחרי שכל הצעדים נכתבו (PartiallyAppliedLibraryDeltaException עם appliedStepsUnverified, ואז הצעת הורדה מלאה).
- אין PR פתוח. בסיס: upstream/dev @ 7c1648432. לא נוצר ענף.
אם המתחזקים יאשרו: לשנות את המיפוי של sequential ל-onceOnLastStep, להוסיף בדיקה ב-library_update_pipeline_test, ולמדוד זמני עדכון אמיתיים בשרשרת של 3 צעדים ומעלה.
