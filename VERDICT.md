READY
בדיקה בלתי תלויה של fix/link-target-message-8279. לא נדחפו קומיטים: הענף נשאר @ 7c68ca45b5 (2 קומיטים מעל upstream/dev 29ee380c6).
כותרת ה-PR: תיקון issue #8279 — הודעת היעד המוצע: 2,000 הוא אורך הטקסט בשדה, לא "יעד בן 2000 תווים". ‏Fixes #8279 (ה-issue עדיין פתוח).
- נכשלת על הבסיס: העתקתי את test/reports/link_target_report_dialog_test.dart ל-worktree של 29ee380c6. שתי הבדיקות החדשות (he, en) נכשלות שם, ובענף הן עוברות.
- השורש: הנוסח מ-1ef96ef50 (#4614), וזה לא רגרסיה. התיקון הוא שינוי מחרוזת אחת (Dart + arb + הקטלוג שנוצר). ההתנהגות ו-_validTarget לא השתנו. 2000 = LinkTargetReportData.maxProposedTargetLength (packages/otzaria_report_contract), כלומר המספר בהודעה נכון.
- שלושת השימושים: errorText של השדה, שורת העזר והודעת snack בעריכת דיווח שמור (error_reports_panel.dart:370). הנוסח החדש מתאים לשלושתם. המחרוזת הישנה לא מופיעה בשום מקום אחר ב-repo.
- בדיקות (flutter test -j 1 על test/reports, ‏test/settings/l10n, ‏panels, ‏dialogs, ‏link_target_report_service_test ו-note_error_report_test): בענף 686 עוברות ו-0 נכשלות. בבסיס 684 עוברות ו-0 נכשלות. ההפרש הוא שתי הבדיקות החדשות.
- ‏analyze ו-format נקיים. generate_settings_l10n.dart לא משנה כלום (הקטלוג מסונכרן). ‏ui_lint: אין הפרות חדשות (exit 0).
- התנגשויות: מול dev נקי. מול ה-PR הפתוח שלנו #8079 יש התנגשות חדשה ב-report_messages.dart וב-settings_en.arb, כי שם נוספו שורות צמודות. פותרים בשמירת שני הצדדים ומריצים שוב את tool/generate_settings_l10n.dart. מול שאר 34 ה-PR הפתוחים אין התנגשות חדשה.
- סעיף 8 (snapshot, רצפים, חלון שני, אזהרה=פעולה, עלות, מצב סגור): לא רלוונטי, כי השינוי הוא טקסט בלבד ואין בו לוגיקה.
- הערה (קיים כבר ב-dev, לא חוסם): ל-errorText של השדה אין errorMaxLines, ולכן הוא שורה אחת עם "…". בבדיקה (גופן הבדיקות, רוחב 688) הוא נחתך גם ב-dev וגם בענף. ההודעה המלאה מוצגת ממילא בשורת העזר שמתחת לכפתורים. בחלון צר יוצג רק "יש לכתוב בשדה את היעד המדויק המוצע (אורך הטק…". אם רוצים לתקן: errorMaxLines: 3, כמו ב-text_correction_editor.dart:737.
- חזותי: שינוי טקסט. ב-BODY יש REAL SHOTS NEEDED עם המצבים (מתאים ל-shots-8279).
