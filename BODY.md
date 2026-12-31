# מצאי רישוי של הגופנים הנארזים (#8628)

עובדות בלבד, בלי חוות דעת משפטית. נבדק על upstream/dev ‏7c7efc06c ‏(31.12). הטבלה המלאה, שורה לכל קובץ, נמצאת ב-TABLE.tsv. התוכן המלא של שדות ה-name בכל קובץ (0, ‏1, ‏2, ‏5, ‏7, ‏9, ‏13, ‏14) נמצא ב-NAMETABLES.txt. הקריאה נעשתה ב-fontTools 4.69.1.

## מה נארז

ב-FontManifest.json של בניית release יש 21 משפחות ו-31 קבצים:
- 17 קבצים במאגר עצמו: ‏14 תחת fonts/ ו-fonts/tikkun_korim/, ‏3 תחת fonts/tzurat_hadaf/. ארבעת הגופנים של צורת הדף רשומים כ-assets ולא כ-fonts.
- 8 קבצים בחבילות של אוצריא: ‏otzaria_mekorot ‏(4 משקלים נארזים) ו-otzaria_ashurit ‏(4).
- 6 גופני אייקונים: ‏Fluent ‏(3), ‏OtzariaIcons, ‏CupertinoIcons, ‏MaterialIcons.

## מה כתוב בתוך הקבצים

- **GPL גרסה 2 עם חריג הטמעה כתוב בקובץ** ("As a special exception, if you create a document which uses this font..."): ‏Taamey Ashkenaz, ‏Shofar, ‏Keter YG, ‏Stam Ashkenaz CLM, ‏Stam Sefarad CLM.
- **GPL גרסה 2 בלי חריג הטמעה בקובץ:** ‏Frank Ruehl CLM ‏0.121 (רגיל ומודגש) ו-Taamey David CLM ‏0.110. בשני הקבצים של Frank Ruehl שדות 13 ו-14 ריקים, והרישיון כתוב רק בשדה 0.
- **GPL גרסה 3 ‏(Sefaria) + GPL גרסה 2 + MIT, עם חריג הטמעה:** ‏Taamey Frank Taamim Fix (רגיל ומודגש). נוסף ב-#7684 ב-24.12.
- **SIL OFL 1.1:** ‏Noto Serif Hebrew, ‏Noto Rashi Hebrew, ‏Rubik, ‏Mekorot. בקבצים יש רק הפניה לרישיון (145 תווים), בלי הטקסט המלא. ‏Romm Vilna: הטקסט המלא של OFL כתוב בשדה 13, יחד עם Reserved Font Name.
- **Apache 2.0, הפניה בלבד:** ‏Tinos.
- **"All rights reserved":** ‏OT Vilna. בשדה 13 כתוב "Non for commercial use". לפי fonts/tzurat_hadaf/README.md הגופן ניתן ברשות היוצר, לשימוש באוצריא בלבד.
- **Personal Use License:** ‏Otzaria Ashurit ו-Otzaria Ashurit Nikud. ‏fsType=8 (Editable embedding). בכל שאר הקבצים fsType=0 ‏(Installable).

## גופנים ששונו באוצריא

‏Keter YG, ‏Stam Ashkenaz CLM ו-Stam Sefarad CLM שונו ב-1b4b6ecc7 ‏(18.10.2026): נוספו חלופות של וי"ו קטיעא. בגרסה של הקובץ כתוב "Otzaria ketia 1", ובשדה 0 נוספה השורה "Vav ketia alternates: Otzaria Project, 2026; same license and embedding exception". הסקריפט שיוצר את השינוי נמצא במאגר, ב-tool/tikkun_korim/prepare_vav_ketia.py, והתיעוד ב-fonts/tikkun_korim/README.md. קובצי מקור (SFD) של הגופנים המקוריים אינם במאגר.

## איפה גופן מוטמע בקובץ שהמשתמש שומר

- **Frank Ruehl CLM Medium:** מוטמע תמיד, בשולי העמוד של כל הדפסה ל-PDF (lib/printing/printing_footer.dart). אפשר גם לבחור בו כגופן ההדפסה.
- **Taamey David CLM:** מוטמע תמיד בכותרת של הדפסת צורת הדף. הכותרת לוקחת את הגופן הראשון ב-AppFonts.fontPaths (lib/tzurat_hadaf/view/daf_print.dart). זה גם הגופן הראשון ברשימת גופני ההדפסה.
- **Noto Serif Hebrew:** מוטמע תמיד כגופן גיבוי בהדפסה.
- **OT Vilna, ‏Mekorot ו-Romm Vilna:** מוטמעים בהדפסת צורת הדף (PdfShapedFont ב-daf_print_vector.dart).
- **גופני הסת"ם ואוצריא אשורית:** מוטמעים בייצוא PDF של תיקון קוראים.
- **שאר הגופנים של AppFonts.fontPaths:** מוטמעים כשהמשתמש בוחר בהם כגופן ההדפסה.
- ייצוא Word כותב רק את שם הגופן, ולא מטמיע אותו.

## אילו הודעות רישוי מגיעות למשתמש

- **NOTICES:** בדקתי את build/flutter_assets/NOTICES.Z של `flutter build bundle --release --target-platform=linux-x64` ‏(1,782 בלוקים). ‏Flutter מכניס לקובץ רק את LICENSE של כל חבילה. לכן יש בו הודעות ל-otzaria_mekorot ‏(OFL מלא), ‏otzaria_ashurit ‏(Personal Use License), ‏otzaria_icons ‏(GPL גרסה 3), ‏fluentui_system_icons ‏(MIT) ו-cupertino_icons ‏(MIT). ה-LICENSE של המאגר עצמו נכנס גם הוא, בבלוק "otzaria / seforim_library_updater". בסעיף SCOPE שלו כתוב שהוא לא חל על גופנים של צד שלישי.
- **אין בלוק לאף אחד מ-17 הקבצים שבמאגר.** חיפשתי בקובץ Culmus, ‏Frank Ruehl, ‏Gnat, ‏Iorsh, ‏Noto, ‏Rubik, ‏Tinos, ‏Vilna, ‏Keter, ‏Shofar, ‏Sefaria ו-URW, ואף אחד מהם לא מופיע. גם לא נמצא בלוק בשם Material Icons.
- **אין מסך רישיונות באפליקציה.** ב-lib אין LicensePage, ‏showLicensePage, ‏showAboutDialog או LicenseRegistry. מסך "אודות" מזכיר רק את Zayit ‏(AGPL v3).
- **במתקין של Windows** ‏(installer/otzaria.iss, ‏otzaria_full.iss) אין קובץ רישיון ואין עמוד רישיון.
- הקובץ fonts/tzurat_hadaf/OFL-RommVilna.txt נמצא במאגר, אבל הוא לא נארז באפליקציה.

## הודעות חסרות

אלה הקבצים שנארזים בלי הודעה בשום מקום שהמשתמש מקבל: לא ב-NOTICES, לא במסך ולא במתקין. ההודעה היחידה עליהם נמצאת בתוך הקובץ עצמו.
1. ‏Frank Ruehl CLM, רגיל ומודגש (GPL גרסה 2, בלי חריג בקובץ)
2. ‏Taamey David CLM ‏(GPL גרסה 2 + MIT, בלי חריג בקובץ)
3. ‏Taamey Ashkenaz, ‏Shofar ‏(GPL גרסה 2 + חריג)
4. ‏Keter YG, ‏Stam Ashkenaz CLM, ‏Stam Sefarad CLM ‏(GPL גרסה 2 + חריג, שונו באוצריא)
5. ‏Taamey Frank Taamim Fix, רגיל ומודגש (GPL גרסה 3 + GPL גרסה 2 + MIT + חריג)
6. ‏Noto Serif Hebrew, ‏Noto Rashi Hebrew, ‏Rubik ‏(OFL 1.1, הפניה בלבד בקובץ)
7. ‏Tinos ‏(Apache 2.0, הפניה בלבד)
8. ‏Romm Vilna ‏(OFL 1.1, הטקסט המלא בקובץ; קובץ ה-OFL שבמאגר לא נארז)
9. ‏OT Vilna ‏(All rights reserved, ברשות היוצר)
10. ‏Material Icons ‏(מ-Flutter SDK, לא נמצא בלוק בשמו)

## להחלטת המתחזקים

- **ענף קוד לא הוכן.** ההוראה הייתה לרשום את הטקסטים החסרים "במסך הרישיונות". אבל לאפליקציה אין מסך כזה, ו-LicenseRegistry לא מגיע ל-NOTICES.Z. לכן רישום בלבד לא היה משנה שום דבר שהמשתמש רואה. כדי שההודעות יגיעו למשתמש צריך להחליט על אחת מהדרכים:
  (א) מסך "רישיונות" חדש ב"אודות" (showLicensePage), ואז רישום ב-LicenseRegistry של הטקסטים שכתובים בתוך הקבצים. אפשר לקרוא אותם בזמן ריצה משדות 0, ‏13 ו-14, בלי להעתיק טקסט למאגר.
  (ב) קובץ הודעות לגופנים (למשל fonts/NOTICE או THIRD_PARTY_FONTS) שנארז ומועתק גם למתקין.
  (ג) העברת הגופנים לחבילה עם LICENSE, כמו otzaria_mekorot, כך ש-Flutter יכניס אותם ל-NOTICES בעצמו.
- החלפה או הסרה של גופן, למשל Frank Ruehl CLM או Taamey David CLM שמוטמעים תמיד ב-PDF, היא החלטה של המתחזקים. כאן זה רק נרשם.
- **מקור של גופני GPL:** הקבצים ששונו באוצריא נוצרים מסקריפט שנמצא במאגר. מקור של הגופנים המקוריים לא נמצא במאגר.

Refs #8628
