READY
QA בלתי תלוי לסבב 3 של #7709 (#7664). אין קומיטים חדשים. הענף נשאר fix/settings-tile-narrow-stack-7664 @ b83714837 (שני קומיטים, fast-forward מעל 524371aa6).
כותרת PR: ללא שינוי (#7709 פתוח). ‏Closes #7664. ‏BODY.md הוא הגוף המלא של המפיק, בלי שינוי.
כשל על הבסיס: הבדיקות החדשות הועתקו ל-worktree של 524371aa6 (ראש סבב 2). 4 נכשלות: switch_settings_tile ×2 ו-page_shape_settings_panel_narrow ב-168 וב-200. בענף כולן עוברות.
בדיקות (281 קבצים, -j 1, ‏Flutter 3.50.1): test/settings, test/text_book/view/page_shape, test/design_system, test/tools/tikkun_korim, test/attached_libraries, וכל קובץ שמייבא את settings_card או את החלוניות שמשתמשות ב-stacked:
- ענף: 5401 עברו, 16 דולגו, 2 נכשלו.
- ‏524371aa6 עם הבדיקות החדשות: 5397 עברו, 16 דולגו, 6 נכשלו.
- ההבדל הוא בדיוק 4 הבדיקות החדשות. שני הכשלים המשותפים (personal_books_import_service, orphan_library_service) נובעים מהרצה כ-root.
‏analyze ו-format נקיים. ‏ui_lint: ‏0 חדשות, וה-baseline וה-docs לא השתנו.
‏merge-tree מול upstream/dev העדכני ‏82a2d5085 נקי. אין התנגשות חדשה מול 51 ה-PR הפתוחים האחרים. ‏#6147 ו-#7528 מתנגשים כבר עם dev עצמו, לא בגלל הענף.
קריאת הקוד:
- ‏stacked נבדק עכשיו לפני responsiveActions. ב-lib אין קורא שמעביר stacked:true יחד עם responsiveActions:false. ה-stacked היחידים הם page_shape:767 ו-tikkun_settings_panel ‏(70, 79, 165, דרך SettingsDropdownTile), וכולם עם responsiveActions ברירת מחדל.
- הצביעה באפור של שורה מושבתת חלה רק על הפריסה האנכית עם enabled:false. אף קורא קיים של stacked או columnBelowWidth לא מעביר enabled:false, ולכן השינוי פוגע רק בשורת המתג הצרה.
- ‏actionsUnderText נקבע רק מ-SettingsSwitchTile. בשאר הבנאים הוא false, וההתנהגות שם לא השתנתה.
- המיקוד והמקלדת: ‏_KeyboardFocusRow מקבל את אותו focusNode, והמתג ב-ExcludeFocus. הסמנטיקה עדיין ממוזגת לצומת אחד.
- צילום אמיתי sbs_w200_light: המתג מתחת לתיאור, והקצה הימני שלו (בערך 725) צמוד לקצה הטקסט (בערך 733), לא מתחת לאייקון. "גלובלי" בשורה משלו.
הערות למתאם:
- גם בצילומים של שני הסבבים ב-200, כותרת החלונית "הגדרות תצוגת טורים" (הכותרת של ContextOverlayPanel) נשברת באמצע מילה ("הגדרו/ת תצו/גת"). זה קיים לפני ה-PR ומחוץ לקבצים שלו. לא תוקן, וכדאי לשאול את המעצב אם זה רצוי בסבב הבא.
- הציטוט "מי עשה שהגלובלי ייה בשורה נפרדת" יכול להיקרא גם כתלונה. גם אני לא קראתי את השרשור (ה-API חסום). כדאי לוודא את הכוונה מול Nathaniel-260 לפני הדחיפה ל-PR.
בדיקה ויזואלית מקומית: לא נדרשת מעבר לצילומים האמיתיים שב-qa-shots/7664r3-real ‏(b00316fef).
