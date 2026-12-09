READY
7033q: כל 8 ממצאי ה-QA יושמו בשני קומיטים חדשים על אותו ענף (בלי rebase/force).
ענף: feat/workspace-name-top-bar-7033 @ a57ae35b21e907961532f416a4b8f0aa666445c2 (4 קומיטים על e44bc1dd6; merge-tree מול upstream/dev העדכני 57a7b0b0f נקי).
כותרת PR: תיקון issue #7033 — שם שולחן העבודה בסרגל העליון. Refs #7033.
1. השם רק מ-WindowClass.expanded (≥840). אושר שהחשש היה אמיתי: בגרסה הקודמת, 620 + 12 כרטיסיות + גלולה → RenderFlex overflowed by 10 pixels. בדיקה חדשה.
2. אזור הגרירה בגובה captionHeight (SizedBox + Center(widthFactor:1)). בדיקה חדשה (גובה = גובה הסרגל).
3. תוקנה הטענה על חלון משני (גם בהערה הישנה ליד ה-tooltip) וב-BODY; בדיקה זולה עם AppWindowRole.view + WorkspaceBloc משלו.
4. ההערה 2 שורות. 5. _kWorkspaceNameMaxWidth. 6. ExcludeSemantics + בדיקה (bySemanticsLabel → אין).
7. maxLines==1 + RenderParagraph (didExceedMaxLines, גובה שורה אחת); בדיקת מחיקה 2→1; קבוצות #5501/#7033 אוחדו לעזר אחד עם size/tabCount/workStatusCubit/role. מספרי issue בשמות בדיקות נפוצים בקובץ (מותר).
8. BODY מלא חדש: 44 PRים פתוחים, אף אחד אינו נוגע ב-custom_title_bar.dart; החלטה "רק בחלון רחב".
בדיקות: הקבוצה 9/9. על 519636ba0: 3 מהחדשות נכשלות (גלישה, גרירה, קורא מסך). סוויטה navigation+workspaces+responsive+multiview: ענף 2934/1, בסיס 2927/1 — אותו כישלון סביבתי (root).
analyze/format נקי; ui_lint זהה לבסיס.
צילומים אמיתיים (Linux/Xvfb, v41, עברית): qa-shots/7033-real2 @ ea7008765 — 1280 עיון/ספרייה (שם מוצג), 700 (אין שם), וחיתוכי הסרגל. לפני = upstream/dev 57a7b0b0f. דוח: prbody/7033q-shots.
לב: prbody/7033-qa (QA נוסף, על 519636ba0) נכתב במקביל — אינו מכסה את הקומיטים החדשים.
