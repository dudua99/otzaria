READY
re8027n: PR המשך אחרי ש-#8027 מוזג בגרסת הכרטיסים הישנה. מחליף את הכרטיסים שב-dev בשורות CompactListRow/CompactListHeader של #8306 — המסך זהה למסך של wip/re-8027 @ b8dbcc251 (QA READY ב-prbody/re8027-qa).
- ענף: feat/notes-screen-compact-rows-7982 @ 0b82ef457, מעל upstream/dev 2f553ff46. 6 התחייבויות (cherry-pick נקי של 415f8a528..b8dbcc251: הקבצים ב-dev זהים ל-ae0605f2a, הבסיס של אותן התחייבויות), הבדיקה הנכשלת ראשונה. git diff מול wip/re-8027 על 7 הקבצים: ריק.
- כותרת PR מוצעת: "פיצ'ר המשך ל-#8027 — מסך ההערות: שורות צפופות כמו בהיסטוריה ובסימניות (issue #7982)". ‏Refs #7982 (ה-issue כבר נסגר במיזוג של #8027).
- נכשל על dev: 5 בדיקות המסך + 6 בדיקות החיפוש החזותיות נכשלות, בדיקות החוזה של body לא מתקמפלות; בענף עוברות.
- סוויטה (personal_notes, bookmarks, history, workspaces, design_system, widgets/lists, title_bar_flyout, ‏-j 1): ענף 4168/3/0, ‏dev 4167/3/0.
- dart analyze + dart format על 5 קובצי ה-Dart: נקי. ui_lint --check תקין; baseline 490→487 ו-CI_ENFORCEMENT.md תואם. pubspec.lock לא נגע.
- merge-tree: מול #8419 (Nathaniel, חלוניות הצד) נקי גם מול dev וגם מול הענף. שאר ה-PR הפתוחים שנוגעים באותם קבצים (#3036 #8046 #8156 #8337): אותן התנגשויות בדיוק כמו מול dev (CI_ENFORCEMENT.md ועוד), אין חדשה.
- צילומים אמיתיים חדשים: qa-shots/re8027n-real @ dcf5134fa (לפני = dev עם הכרטיסים, אחרי = הענף; בהיר, כהה, ריחוף + "פתח" על ההערה הארוכה). בלוג: ממשק עברי, בלי אינדוקס/toast/דיאלוג בזמן הצילום, 0 FLUTTER ERROR. ההרנס בענף ה-shots.
- להחלטת המתחזקים (ב-BODY): "פתח" מוסתר עד ריחוף כמו כל פעולות השורה; פרמטר body חדש ברכיב המשותף; לחלופין revert של #8027 ואותו תוכן כ-PR אחד.
- QA בלתי תלוי של הקוד כבר נעשה על אותם קבצים בדיוק (prbody/re8027-qa). בדיקה מקומית ב-Windows לריחוף ולמגע מומלצת, לא חובה.
