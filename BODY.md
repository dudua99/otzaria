## מה נבדק
`test/text_book/bloc/` — 38 קבצים (חלקם ברשימת PR פתוחים ודולגו: commentary_links_no_not_found_flash, hidden_commentator_visibility, inline_notes_commentator, links_load_failure_retry, per_book_settings_reload (תחת bloc), text_book_bloc). נסקרו כ-250 בדיקות. KEEP ברובן. פסקי דין: חיזוק בדיקה חלשה: 1; איחוד בדיקות חוזרות: 6→1 (5 פחות); הסרת כפילות: 2; הסרת NOOP: 0.

| # | קומיט | בדיקה (קובץ, שם) | הקוד הנבדק — מי משתמש בו היום | למה מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 93811d5c4 | update_links_sequential_test.dart: "אצוות UpdateLinks סמוכות אינן דורסות זו את זו … (issue #1095)" | טיפול UpdateLinks ב-TextBookBloc + buildLinksByLineMap; הבלוק נטען בכל ספר טקסט | `await Future.delayed(2s)` (שינה ושקט) ואז `linksByLine[400]`/`[1]` רק `isNotNull` — מפה עם כפילויות/קישור שגוי היתה עוברת | אין | FIX-WEAK: המתנה ל-301 קישורים דרך הזרם, בדיקת תוכן השורות ומספר המפתחות. מוטציה: ב-`_LinksByLineMap` הוספת כל קישור פעמיים — הישנה עוברת, החדשה נכשלת. תג issue נשמר בשם |
| 2 | cde2e6ea1 | visible_indices_throttle_test.dart: שש בדיקות shouldDispatchVisibleIndicesNow (שידור ראשון / מיד אחרי / מעט לפני תום החלון / בדיוק בתום / אחרי תום / חלון ארוך) | TextBookBloc.shouldDispatchVisibleIndicesNow — קריאה אחת מ-bloc בטיפול בעדכון הגלילה | ששת המקרים זהים במבנה, רק הקלטים שונים | — | REFACTOR: בדיקה אחת מונחית טבלה, כל זוג נשמר עם שמו כ-reason (שש בדיקות הפכו לאחת) |
| 3 | 91847c8c5 | visible_indices_throttle_test.dart: "המיקום הסופי תמיד מגיע גם כשהשידור המיידי דולג" | אותו קוד (גלילה במצב לא-רציף) | דוחפת 12 ואז 20 ומחכה ל-20 — חלשה יותר מהמקבילה, והנחת השם (דילוג) אינה נכונה במצב רגיל | visible_indices_throttle_test.dart "גלילה רגילה מעדכנת גם בתוך חלון ההגבלה" | REMOVE-DUP |
| 4 | 91847c8c5 | visible_indices_throttle_test.dart: "גלילה איטית מהחלון לא נחסמת כלל" | אותו קוד | אותו נתיב (מצב רגיל אינו חסום) בקצב איטי; כבר נבדק | "רצף מהיר של אירועי גלילה רגילה משדר כל שינוי" (30 עדכונים כולם משודרים) ו"גלילה רגילה מעדכנת גם בתוך חלון ההגבלה" | REMOVE-DUP. מוטציה לאימות: `!continuousReadingMode`→`false` — 4 בדיקות שנותרו נכשלות |

## קוד מת (לא שונה ב-PR הזה)
אין.

## בדיקות
- `flutter test -j 4 test/text_book/bloc` — בסיס (upstream/dev): 333 עוברות / 0 נכשלות / 0 דולגו; ענף: 326 / 0 / 0. ההפרש (7) = בדיוק 5 מהאיחוד + 2 הסרות.
- כיסוי (`--coverage` על התיקייה, בסיס מול ענף): 8373 שורות מכוסות בבסיס, 8377 בענף; אפס שורות lib שכוסו בבסיס ואינן מכוסות בענף.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים על 2 הקבצים. הדיף מכיל רק קבצים תחת test/, ללא קבצים מרשימת ה-PR הפתוחים; לא הוסר שום תג issue (תג #1095 נשמר).
<!-- SUITE -->
