NOT READY
הסיבה: החלק שאפשר לתקן בקוד כבר תוקן ב-upstream/dev. שאר הנפח לא מוסבר בלי פרטים נוספים מהמדווח.
1. כבר תוקן: PR #6217 (codex/clean-installer-staging-5619) מוזג ל-dev בקומיט 9ea355752. הקומיט שלו הוא 9c3e1a33d, "fix(installer): clean staging after failed extraction (#5619)". המתקין מנקה עכשיו את תיקיות ה-staging (.otzaria-library-install, .otzaria-index-install) גם כשמשהו נכשל.
2. השארית הישנה .otzaria-indexed-install: בבדיקה test/installer/support/full_installer_semantic_model_probe.pas שב-dev יש בדיקה מפורשת שהמתקין לא נוגע בה ("unowned legacy staging changed"). כלומר המתחזקים החליטו במכוון לא למחוק אותה, ואני לא משנה את ההחלטה הזאת. אצל המדווח היא כבר נמחקה ידנית.
3. הנפח שנשאר (17.2GB): כדי לדעת אם יש בו בעיה צריך את גודל כל תת-תיקייה מהמדווח: books, index, vectors, semantic-import, library_update_cache והספריות האישיות. בלי המידע הזה כל הסבר יהיה ניחוש, וזה אסור לפי הכלל NO GUESSING.
NEEDS REPORT: גודל של כל תת-תיקייה ב-Roaming\otzaria במצב הנוכחי (17.2GB), ובפרט התוכן של vectors (CURRENT/PREVIOUS/segments) ושל library_update_cache. נוסף על זה, לוג המתקין, אם נשמר.
ההמלצה: לבדוק אם אפשר לסגור את #5619 בעקבות PR #6217, או לחכות לפירוט הגדלים מהמדווח.
לא נוצר ענף, ולא נדחף קוד. upstream/dev הוא 9f63ecafc.
