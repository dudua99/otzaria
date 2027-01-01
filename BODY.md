# wait0101 — כל סימני ה-WAIT בתור, 01.01.2027

נבדקו 133 שורות של QUEUE.md שהסימון הראשון שלהן הוא WAIT-MAINT / WAIT-REPORTER / WAIT-USER (cloud-notes של 01.01 ~02:35Z; שורות שמתחילות ב-DONE/DECIDED עם WAIT ישן בתוכן לא נספרו). הטבלה המלאה: TABLE.tsv.

**מגבלה חשובה:** בסביבה הזו אי אפשר לקרוא תגובות ב-Otzaria/otzaria (issues/comments ו-github.com חסומים ב-403, ו-add_repo לא אפשרי כי dudua99/otzaria עם אותו שם כבר מחובר). מה שכן זמין: search API (מצב ה-issue, מספר התגובות עכשיו, זמן העדכון האחרון, מי הגיב אי-פעם דרך commenter:, ו-PRs שמזכירים את המספר) ו-git log של upstream/dev (cc6608c2c). לכן אין כאן ציטוטים. ANSWERED לא נקבע בלי לקרוא: מה שזז אחרי הסימון מסומן ACTIVITY, כדי שהמתאם יקרא.

## סיכום
- SOLVED (נסגר completed או שה-PR מוזג): 30
- CLOSED-NOT-PLANNED (המתחזקים סגרו): 17
- PR-CLOSED (שורת rework על PR שנסגר בלי מיזוג): 4
- CHECK-SOLVED (פתוח, אבל ב-dev יש commit או PR ממוזג שמזכיר אותו, ביום הסימון או אחריו): 8
- ACTIVITY (עודכן אחרי יום הסימון, לא בעדכון המוני): 14
- STILL WAITING? (העדכון היחיד אחרי הסימון הוא עדכון המוני באותה דקה על 3 issues ומעלה: תווית או אבן דרך, לא תגובה): 13
- STILL WAITING (אין עדכון אחרי יום הסימון): 43
- NO-ISSUE (שורות size/lib בלי מספר issue): 4

## ACTIVITY — לקרוא את השרשור (אולי יש שם תשובה)
- שורה 26 `pad8413` #8413 (WAIT-REPORTER): updated 2026-12-30T11:31 after mark 2026-12-29, 3 comments; PRs: #8676 open upd 2027-01-01 dudua99 — הגיבו אי-פעם: dudua99 — הסימון בתור: "answered 11:31Z: HP Pavilion, happens also in a build with the new side-panel library; question 3 still open. asked laptop model + build after 29.12; sparse tou"
- שורה 307 `8489` #8489 (WAIT-MAINT): updated 2026-12-30T18:11 after mark 2026-12-29, 1 comments — הגיבו אי-פעם: Nathaniel-260 — הסימון בתור: "29.12 library data: the marker at the start of chapters in the Bavli is not uniform; team decides add/remove"
- שורה 379 `8413` #8413 (WAIT-REPORTER): updated 2026-12-30T11:31 after mark 2026-12-29, 3 comments; PRs: #8676 open upd 2027-01-01 dudua99 — הגיבו אי-פעם: dudua99 — הסימון בתור: "no measurable difference in the app layer; #8324 fits if it is a trackpad"
- שורה 451 `8257-app` #8257 (WAIT-MAINT): updated 2026-12-31T01:03 after mark 2026-12-27, 1 comments; PRs: #8598 open upd 2026-12-31 dudua99 — הסימון בתור: "27.12: only after Otzaria/flutter_inappwebview#92 is merged"
- שורה 511 `8257` #8257 (WAIT-REPORTER): updated 2026-12-31T01:03 after mark 2026-12-27, 1 comments; PRs: #8598 open upd 2026-12-31 dudua99
- שורה 559 `8197` #8197 (WAIT-MAINT): updated 2026-12-29T07:04 after mark 2026-12-25, 1 comments — הגיבו אי-פעם: Y-PLONI
- שורה 673 `lib8137` #8137 (WAIT-MAINT): updated 2026-12-29T19:10 after mark 2026-12-24, 4 comments — הגיבו אי-פעם: Y-PLONI,dudua99,Nathaniel-260 — הסימון בתור: "24.12 question on #8137: which layout for the two poems"
- שורה 739 `8085` #8085 (WAIT-MAINT): updated 2027-01-01T01:56 after mark 2026-12-23, 9 comments — הגיבו אי-פעם: Y-PLONI,palmoni5 — הסימון בתור: "23.12 policy question about a book in the library; palmoni5 asked Y-PLONI; do not touch, do not assign"
- שורה 757 `lib8043` #8043 (WAIT-MAINT): updated 2026-12-24T18:35 after mark 2026-12-23, 6 comments — הגיבו אי-פעם: dudua99,reporter — הסימון בתור: "23.12 counts + question to Y-PLONI on #8043: where are the markers created"
- שורה 824 `7036z` #7036 (WAIT-REPORTER): updated 2026-12-26T18:39 after mark 2026-12-22, 6 comments — הגיבו אי-פעם: palmoni5,reporter — הסימון בתור: "22.12 no app bug proven; mail 21.12, 120h rule 26.12"
- שורה 896 `lib7975` #7975 (WAIT-MAINT): updated 2026-12-28T09:34 after mark 2026-12-22, 4 comments — הגיבו אי-פעם: Y-PLONI — הסימון בתור: "22.12 owner rule: no work, no self-assign until the library owners decide. LIBRARY: פאץ' לשדה המחבר ב-otzaria-library metadata.json מוכן; צריך אישור בעלי הספריי"
- שורה 915 `lib7988` #7988 (WAIT-MAINT): updated 2026-12-27T13:25 after mark 2026-12-22, 2 comments — הגיבו אי-פעם: dudua99 — הסימון בתור: "22.12 patch ready, prbody/lib7988-fix; owners decide, commented + unassigned"
- שורה 953 `7929` #7929 (WAIT-MAINT): updated 2027-01-01T01:56 after mark 2026-12-21, 9 comments — הגיבו אי-פעם: Y-PLONI,palmoni5 — הסימון בתור: "21.12 palmoni5 11:27Z tagged Y-PLONI; library catalog structure"
- שורה 1267 `7947` #7947 (WAIT-MAINT): updated 2026-12-29T17:51 after mark 2026-12-21, 8 comments — הגיבו אי-פעם: Y-PLONI,palmoni5,reporter — הסימון בתור: "21.12 library CONTENT — Josephus Antiquities mostly missing; palmoni5 tagged Y-PLONI; library repo = owner OK only"

הערה: ב-pad8413 / 8413 העדכון של 30.12 11:31Z הוא התשובה שכבר רשומה בתור ("answered 11:31Z"). אין עדכון אחריה, כך ששאלה 3 עדיין פתוחה.

## CHECK-SOLVED — פתוחים, אבל אולי כבר נפתרו ב-dev
- שורה 766 `8060a` #8060 (WAIT-USER): open, but dev/PR after the mark: #8069 merged 2026-12-22 upd 2026-12-23 dudua99 — הגיבו אי-פעם: dudua99 — הסימון בתור: "23.12 facts + options posted on #8060"
- שורה 816 `7261z` #7261 (WAIT-MAINT): open, but dev/PR after the mark: ee56fe397 2026-12-22 Merge pull request #7995 from dudua99/fix/alt-arrow-landed-s;0ee00c75b 2026-12-22 תיקון issue #7261 — הקטע ש-Alt+חץ נחת בו נשאר מיקום הקריאה ג;c73e395df 2026-12-22 בדיקת אימות: — הגיבו אי-פעם: dudua99,reporter — הסימון בתור: "22.12 two design questions; reporter checks after release"
- שורה 817 `7881z` #7881 (WAIT-REPORTER): open, but dev/PR after the mark: #8219 merged 2026-12-25 upd 2026-12-25 Y-PLONI — הגיבו אי-פעם: Y-PLONI,dudua99,reporter — הסימון בתור: "22.12 checked on Windows: F11, Esc, Ctrl+L, normal+max = no mismatch; mail 21.12"
- שורה 850 `7625t` #7625 (WAIT-USER): open, but dev/PR after the mark: e86298eae 2026-12-30 Merge pull request #8445 from dudua99/feat/search-nav-jump-7;b53dc456e 2026-12-30 QA: לחיצה חדשה על קטגוריה מחליפה לחיצה שעוד מחכה למנוע (#762;6d16e0f2e 2026-12-30 בדיקת QA: שת — הגיבו אי-פעם: palmoni5,dudua99,Nathaniel-260 — הסימון בתור: "22.12 NEEDS ENGINE: library PR needs the owner OK; work continues in 7625e"
- שורה 918 `7254b` #7254 (WAIT-REPORTER): open, but dev/PR after the mark: #7256 merged 2026-12-14 upd 2026-12-14 Y-PLONI; #8499 merged 2026-12-30 upd 2026-12-30 dudua99; #8335 merged 2026-12-30 upd 2026-12-30 mmichaelush — הגיבו אי-פעם: dudua99,reporter — הסימון בתור: "22.12 not reproduced; reporter replied 21.12 "will check and send"; do not auto-close on 26.12"
- שורה 964 `7881` #7881 (WAIT-REPORTER): open, but dev/PR after the mark: #8219 merged 2026-12-25 upd 2026-12-25 Y-PLONI — הגיבו אי-פעם: Y-PLONI,dudua99,reporter — הסימון בתור: "21.12 NOT READY; report read, no stall/frame record — email needs owner approval"
- שורה 968 `7876` #7876 (WAIT-REPORTER): open, but dev/PR after the mark: ff49c79f1 2026-12-23 Merge pull request #8121 from dudua99/fix/leave-wal-findref-;963d994bf 2026-12-23 תיקון issue #7876 — עדכון שנשמר אינו נכשל כשאיתור המקורות לא;2639f9212 2026-12-23 בדיקת אימות: — הגיבו אי-פעם: dudua99,reporter — הסימון בתור: "22.12 mail sent; Moreh Nevuchim LINKER links lost in v44 = library data, noted on the issue"
- שורה 969 `7887` #7887 (WAIT-REPORTER): open, but dev/PR after the mark: 4cadac8d8 2026-12-29 Merge pull request #8324 from dudua99/fix/pdf-trackpad-scale;889285a19 2026-12-29 צביטה איטית אחרי גלילה מקבלת את כל ה-scale של המחווה (#7887);0b0129536 2026-12-29 תיקון issue  — הגיבו אי-פעם: reporter — הסימון בתור: "22.12 mail sent; likely fixed by #7683 + #7936"

## SOLVED — אפשר לסמן DONE בתור
- שורה 254 `opentab8461` #8461 (WAIT-MAINT): PR merged 2026-12-30
- שורה 302 `8497` #8497 (WAIT-MAINT): closed completed
- שורה 337 `8443` #8443 (WAIT-REPORTER): closed completed
- שורה 393 `load-panels` #8306 (WAIT-MAINT): PR merged 2026-12-28
- שורה 461 `8138b` #8138 (WAIT-MAINT): closed completed; dev: 8e38201b7 2026-12-30 Merge pull request #8437 from dudua99/fix/find-ref-tractate-;ab0a1c3b6 2026-12-30 איתור: ראשי תיבות של section חוסמים ספר אחר רק כשאפשר לקרוא ;99f0703c0 2026-12-30 תיקון issue #8138 — אי
- שורה 563 `8172` #8172 (WAIT-MAINT): closed completed
- שורה 564 `8134` #8134 (WAIT-MAINT): closed completed; dev: 1b47fb5b1 2026-12-30 Merge pull request #8259 from Otzaria/fix/8134-sent-report-i;48dc80335 2026-12-30 דיווחים שנשלחו: השלמת הקישור ל-issue שנפתח אחרי הבדיקה (#813; PRs: #8259 merged 2026-12-30 upd 2026-12-3
- שורה 579 `8191` #8191 (WAIT-MAINT): closed completed; dev: 486fd4ace 2026-12-30 Merge pull request #8270 from mmichaelush/feature/note-hover;62d234951 2026-12-30 הערה אישית בריחוף: אותה חלונית של הקישורים, עם כותרת ובגובה ; PRs: #8620 open upd 2026-12-31 dudua99; #8
- שורה 745 `lib1366` #1366 (WAIT-MAINT): closed completed
- שורה 773 `7948y` #7948 (WAIT-MAINT): closed completed; dev: 8060ec21e 2027-01-01 Merge pull request #8614 from dudua99/fix/smart-search-tree-;d62ba8b24 2027-01-01 הערות: קיצור תיעוד הספירות בעץ החיפוש החכם לשתי שורות (#7948;845f44dc8 2027-01-01 תיקון issue #7948 — עץ
- שורה 779 `7050v` #7050 (WAIT-REPORTER): closed completed
- שורה 815 `7892z` #7892 (WAIT-MAINT): closed completed
- שורה 876 `7847w` #7847 (WAIT-MAINT): closed completed; dev: a51c2af6b 2026-12-22 Merge pull request #7956 from dudua99/fix/hide-open-commenta;18479524c 2026-12-22 תיקון issue #7847 — הסתרת "פתח כרטיסיית מפרשים" בספר בלי מפר;d671cf4e2 2026-12-22 בדיקת אימות: "פתח כרטי
- שורה 910 `lib7989` #7989 (WAIT-MAINT): closed completed
- שורה 941 `7948` #7948 (WAIT-REPORTER): closed completed; dev: 8060ec21e 2027-01-01 Merge pull request #8614 from dudua99/fix/smart-search-tree-;d62ba8b24 2027-01-01 הערות: קיצור תיעוד הספירות בעץ החיפוש החכם לשתי שורות (#7948;845f44dc8 2027-01-01 תיקון issue #7948 — עץ
- שורה 946 `7933` #7933 (WAIT-MAINT): closed completed; dev: 6b1dc3edf 2026-12-22 Merge pull request #7937 from Otzaria/fix/7933-jumplist-open;f51f85067 2026-12-22 Jump List: החזרת הכרטיסיות הפתוחות, קטגוריה לכל חלון (#7933); PRs: #7937 merged 2026-12-22 upd 2026-12-2
- שורה 1012 `7829` #7829 (WAIT-MAINT): closed completed; dev: 8c7f2bfee 2026-12-30 Merge pull request #8315 from Rivka-Or/fix/status-chip-calme;cbac58e89 2026-12-30 גלולת המצב בשורת הכותרת: גוון רגוע בלי מסגרת כהה (#7829); PRs: #8315 merged 2026-12-30 upd 2026-12-30 Ri
- שורה 1014 `7834` #7834 (WAIT-MAINT): closed completed; dev: 018f83437 2026-12-22 Merge pull request #8069 from dudua99/fix/category-settings-;589959834 2026-12-22 תיקון issue #7834 — ההעברה מפצלת רק את "תנ״ך"/"שו״ת" בגרשיים;72aff3811 2026-12-22 בדיקת אימות: בחירה של 
- שורה 1183 `7068` #7068 (WAIT-MAINT): closed completed; dev: 93cfff35b 2026-12-11 Merge pull request #7140 from Otzaria/fix/7068-copy-checkmar;530952199 2026-12-11 תיקון issue #7068 — אחרי העתקה, אייקון ההעתקה מתחלף ל־V באני; PRs: #7140 merged 2026-12-11 upd 2026-12-1
- שורה 1186 `7050r` #7050 (WAIT-REPORTER): closed completed
- שורה 1206 `6996v5` #6996 (WAIT-MAINT): closed completed; dev: 93f7f925c 2026-12-20 Merge pull request #7020 from dudua99/feat/rename-script-set;e35d66cc9 2026-12-20 תיקון issue #6996 — אחידות במונח 'כתב' בהגדרות (לפי Bshlomec;4af2c8fe4 2026-12-20 בדיקת אימות: גודל התוצ
- שורה 1209 `6990` #6990 (WAIT-MAINT): closed completed; dev: c1b82e28c 2026-12-13 Merge pull request #7213 from dudua99/fix/print-export-book-;b6fea7113 2026-12-13 שמור תוכן, עיצוב וסימני הערות ספר בייצוא ובהדפסה (#6990);af3cce982 2026-12-13 בדיקות: הבדיקה של issue #6
- שורה 1218 `7029r` #7029 (WAIT-REPORTER): closed completed; dev: 908e2e3ec 2026-12-16 תיקון issue #7029 — כרטיסיית PDF בלי צפיין (קובץ חסר) מקבלת ;f68fd2651 2026-12-16 בדיקת אימות: PDF שהקובץ שלו חסר לא מקבל מיקוד במעבר לכרטיסיי; PRs: #7594 merged 2026-12-16 upd 2026-12-2
- שורה 1240 `6985` #6985 (WAIT-MAINT): closed completed; dev: 3690f992a 2026-12-13 Merge pull request #7212 from Otzaria/fix/6985-pdf-short-tra;5439acd26 2026-12-13 PDF: עצור החלקה מלוח מגע כשהמחווה נקטעה או נעצרה (#6985);9a71d359d 2026-12-13 PDF: החלקה בלוח מגע גם במח
- שורה 1241 `6604g` #6604 (WAIT-MAINT): closed completed
- שורה 1245 `6610` #6610 (WAIT-MAINT): closed completed; dev: ee777cf8b 2026-12-29 בדיקות #6610: הטעינה המוקדמת בלי יעדים מופעלת בפתיחת החלונית;5f7ea61ed 2026-12-25 תיקון issue #8036 — אחרי ההמתנה לציוני המפרשים הפוקוס עובר ל;d4c2615e4 2026-12-13 Merge pull request #72
- שורה 1260 `7775` #7775 (WAIT-MAINT): closed completed; dev: 1abbbbf53 2026-12-29 תיקון issue #8453 — "צלם מסך" בפס הדיווח לא סוגר רשימות פתוח;f25feaa3b 2026-12-22 Merge pull request #7843 from Otzaria/codex/7775-capture-lif;de68b28ba 2026-12-22 דיווח על התוכנה: הוספת
- שורה 1261 `7794` #7794 (WAIT-MAINT): closed completed
- שורה 1262 `7786-decision` #7786 (WAIT-MAINT): closed completed; dev: c151be248 2026-12-20 Merge pull request #7796 from dudua99/fix/find-ref-keep-sele;238270f0d 2026-12-20 תיקון: האיתור משחזר רק בחירה ששמר בעצמו (issue #7786);0b8fd238c 2026-12-20 בדיקה: איתור שנפתח ממסך הספרי
- שורה 1265 `7836` #7836 (WAIT-MAINT): closed completed

## CLOSED-NOT-PLANNED — אפשר לסגור את השורה
- שורה 205 `8609` #8609 (WAIT-MAINT): closed not_planned, updated 2026-12-31
- שורה 279 `8520` #8520 (WAIT-MAINT): closed not_planned, updated 2026-12-30
- שורה 284 `8515` #8515 (WAIT-MAINT): closed not_planned, updated 2026-12-30
- שורה 764 `lib7997` #7997 (WAIT-USER): closed not_planned, updated 2026-12-23
- שורה 812 `7777z` #7777 (WAIT-REPORTER): closed not_planned, updated 2026-12-28
- שורה 813 `7789z` #7789 (WAIT-REPORTER): closed not_planned, updated 2026-12-23
- שורה 819 `7877z` #7877 (WAIT-REPORTER): closed not_planned, updated 2026-12-26
- שורה 823 `7084z` #7084 (WAIT-REPORTER): closed not_planned, updated 2026-12-26
- שורה 890 `7950` #7950 (WAIT-MAINT): closed not_planned, updated 2026-12-22
- שורה 917 `7676s` #7676 (WAIT-USER): closed not_planned, updated 2026-12-27
- שורה 928 `7983` #7983 (WAIT-MAINT): closed not_planned, updated 2026-12-22
- שורה 936 `7935` #7935 (WAIT-MAINT): closed not_planned, updated 2026-12-27
- שורה 956 `7866` #7866 (WAIT-MAINT): closed not_planned, updated 2026-12-26
- שורה 960 `7877` #7877 (WAIT-REPORTER): closed not_planned, updated 2026-12-26
- שורה 1005 `7865` #7865 (WAIT-MAINT): closed not_planned, updated 2026-12-20
- שורה 1030 `7822` #7822 (WAIT-MAINT): closed not_planned, updated 2026-12-19
- שורה 1259 `7789` #7789 (WAIT-USER): closed not_planned, updated 2026-12-23

## PR-CLOSED
- שורה 366 `re7669` #7669 (WAIT-MAINT): the PR was closed without merge 2026-12-28
- שורה 496 `re8253c` #8253 (WAIT-USER): the PR was closed without merge 2026-12-25
- שורה 551 `re8217` #8217 (WAIT-MAINT): the PR was closed without merge 2026-12-25
- שורה 772 `7421s` #7421 (WAIT-MAINT): the PR was closed without merge 2026-12-23

## STILL WAITING? (רק עדכון המוני)
- שורה 524 `7679+7881` #7679 (WAIT-REPORTER): only a batch update 2026-12-30T07:46 (same minute on 8 issues: label/milestone, not a comment), 5 comments
- שורה 729 `8066c` #8066 (WAIT-MAINT): only a batch update 2026-12-30T07:46 (same minute on 8 issues: label/milestone, not a comment), 2 comments
- שורה 814 `7397z` #7397 (WAIT-MAINT): only a batch update 2026-12-30T07:46 (same minute on 8 issues: label/milestone, not a comment), 6 comments
- שורה 822 `7560z` #7560 (WAIT-REPORTER): only a batch update 2026-12-25T01:03 (same minute on 3 issues: label/milestone, not a comment), 3 comments
- שורה 825 `7642z` #7642 (WAIT-MAINT): only a batch update 2026-12-25T01:03 (same minute on 3 issues: label/milestone, not a comment), 2 comments
- שורה 826 `6778z` #6778 (WAIT-MAINT): only a batch update 2026-12-30T07:46 (same minute on 8 issues: label/milestone, not a comment), 8 comments
- שורה 929 `7979` #7979 (WAIT-MAINT): only a batch update 2026-12-24T18:26 (same minute on 3 issues: label/milestone, not a comment), 2 comments
- שורה 939 `7944` #7944 (WAIT-REPORTER): only a batch update 2026-12-29T01:08 (same minute on 3 issues: label/milestone, not a comment), 3 comments
- שורה 943 `5303s` #5303 (WAIT-MAINT): only a batch update 2026-12-30T07:46 (same minute on 8 issues: label/milestone, not a comment), 14 comments
- שורה 959 `7874` #7874 (WAIT-MAINT): only a batch update 2026-12-24T18:26 (same minute on 3 issues: label/milestone, not a comment), 0 comments
- שורה 1029 `7671r2` #7671 (WAIT-MAINT): only a batch update 2026-12-30T07:47 (same minute on 7 issues: label/milestone, not a comment), 12 comments
- שורה 1233 `6980` #6980 (WAIT-MAINT): only a batch update 2026-12-30T07:46 (same minute on 8 issues: label/milestone, not a comment), 6 comments
- שורה 1266 `7942` #7942 (WAIT-MAINT): only a batch update 2026-12-24T18:26 (same minute on 3 issues: label/milestone, not a comment), 7 comments

## STILL WAITING
- שורה 9 `lib29c` #8454 (WAIT-MAINT): no update after the mark day (2026-12-29T13:08), 0 comments
- שורה 10 `font8449` #8449 (WAIT-MAINT): no update after the mark day (2026-12-29T12:24), 0 comments
- שורה 27 `hang8498` #8498 (WAIT-MAINT): no update after the mark day (2026-12-30T23:31), 0 comments
- שורה 52 `text8422` #8422 (WAIT-MAINT): no update after the mark day (2026-12-30T13:59), 3 comments
- שורה 56 `plug8531` #8531 (WAIT-MAINT): no update after the mark day (2026-12-30T12:14), 0 comments
- שורה 59 `8527` #8527 (WAIT-MAINT): no update after the mark day (2026-12-30T11:28), 0 comments
- שורה 60 `8530` #8530 (WAIT-MAINT): no update after the mark day (2026-12-30T12:14), 0 comments
- שורה 102 `8665` #8665 (WAIT-MAINT): no update after the mark day (2026-12-31T22:08), 0 comments
- שורה 108 `rep8645` #8645 (WAIT-MAINT): no update after the mark day (2026-12-31T20:29), 1 comments
- שורה 113 `pdfw8652` #8652 (WAIT-MAINT): no update after the mark day (2026-12-31T21:01), 1 comments
- שורה 114 `out8656` #8656 (WAIT-REPORTER): no update after the mark day (2026-12-31T21:29), 2 comments
- שורה 115 `com8658` #8658 (WAIT-MAINT): no update after the mark day (2026-12-31T21:01), 1 comments
- שורה 121 `com8663` #8663 (WAIT-MAINT): no update after the mark day (2026-12-31T21:24), 1 comments
- שורה 175 `off8276` #8276 (WAIT-REPORTER): no update after the mark day (2026-12-26T20:34), 0 comments
- שורה 177 `lic8628` #8628 (WAIT-MAINT): no update after the mark day (2026-12-31T15:47), 0 comments
- שורה 208 `find8237` #8237 (WAIT-REPORTER): no update after the mark day (2026-12-25T12:14), 1 comments
- שורה 255 `8559` #8559 (WAIT-MAINT): no update after the mark day (2026-12-31T18:09), 0 comments
- שורה 263 `8574` #8574 (WAIT-MAINT): no update after the mark day (2026-12-30T22:59), 0 comments
- שורה 267 `ws8542` #8542 (WAIT-REPORTER): no update after the mark day (2026-12-30T22:11), 2 comments
- שורה 270 `all8440` #8440 (WAIT-MAINT): PR still open
- שורה 291 `pdf5538` #5538 (WAIT-MAINT): no update after the mark day (2026-12-17T01:04), 59 comments
- שורה 306 `keys8487` #8487 (WAIT-MAINT): no update after the mark day (2026-12-29T22:55), 1 comments
- שורה 308 `8490` #8490 (WAIT-MAINT): no update after the mark day (2026-12-29T20:51), 0 comments
- שורה 311 `folder8479` #8479 (WAIT-USER): no update after the mark day (2026-12-29T19:45), 0 comments
- שורה 313 `wordlink8475` #8475 (WAIT-MAINT): no update after the mark day (2026-12-29T18:47), 0 comments
- שורה 315 `pmg8468` #8468 (WAIT-USER): no update after the mark day (2026-12-29T17:37), 0 comments
- שורה 316 `8467` #8467 (WAIT-MAINT): no update after the mark day (2026-12-31T09:18), 2 comments
- שורה 319 `8327-lineref` #8327 (WAIT-MAINT): no update after the mark day (2026-12-29T18:55), 2 comments
- שורה 320 `8442c` #8442 (WAIT-USER): no update after the mark day (2026-12-29T11:44), 0 comments
- שורה 384 `8408` #8408 (WAIT-USER): no update after the mark day (2026-12-28T20:30), 0 comments
- שורה 392 `8348` #8348 (WAIT-MAINT): no update after the mark day (2026-12-27T14:44), 0 comments
- שורה 515 `7036` #7036 (WAIT-MAINT): no update after the mark day (2026-12-26T18:39), 6 comments
- שורה 523 `8275` #8275 (WAIT-USER): no update after the mark day (2026-12-26T20:32), 0 comments
- שורה 557 `8168` #8168 (WAIT-MAINT): no update after the mark day (2026-12-27T01:13), 1 comments
- שורה 558 `8188` #8188 (WAIT-MAINT): no update after the mark day (2026-12-25T12:41), 0 comments
- שורה 578 `8228` #8228 (WAIT-MAINT): no update after the mark day (2026-12-25T12:19), 0 comments
- שורה 583 `8132` #8132 (WAIT-MAINT): no update after the mark day (2026-12-25T12:00), 3 comments
- שורה 758 `lib8077` #8077 (WAIT-USER): no update after the mark day (2026-12-23T12:20), 0 comments
- שורה 827 `7695z` #7695 (WAIT-USER): no update after the mark day (2026-12-17T19:52), 1 comments
- שורה 855 `7494r` #7494 (WAIT-MAINT): no update after the mark day (2026-12-22T07:22), 4 comments
- שורה 957 `7868` #7868 (WAIT-MAINT): no update after the mark day (2026-12-21T08:23), 0 comments
- שורה 958 `7870` #7870 (WAIT-MAINT): no update after the mark day (2026-12-21T08:23), 0 comments
- שורה 973 `7891` #7891 (WAIT-MAINT): no update after the mark day (2026-12-22T09:07), 1 comments

## NO-ISSUE
- שורה 527 `size-vectors3` # (WAIT-USER): row has no issue number (internal size/library work)
- שורה 528 `size-vectors4` # (WAIT-USER): row has no issue number (internal size/library work)
- שורה 603 `size-vectors2` # (WAIT-MAINT): row has no issue number (internal size/library work)
- שורה 775 `libgersh` # (WAIT-MAINT): row has no issue number (internal size/library work)

## איך נבנה
search/issues לכל ה-issues שעודכנו מ-15.11 (פתוחים וסגורים), ושאילתה נפרדת לכל מספר שחסר. search/issues is:pr <N> לכל שורה שזזה או נסגרה, עם סינון לכותרת או לגוף שמכילים #N. commenter:<user> על issues פתוחים עבור Y-PLONI, palmoni5, Nathaniel-260, shishkoM, YMP112, mmichaelush, dudua99 והמדווחים. תאריך הסימון נלקח מהסוגריים של ה-WAIT בשורה (יום בלבד, בלי שעה). לא נשלחו תזכורות או תגובות.
