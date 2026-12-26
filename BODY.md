## מה היה שבור

בדיווח על יעד קישור, מתחת לשדה "היעד המדויק המוצע" ובשורת העזר שמתחת לכפתורים, נכתב:

> יש לציין יעד מדויק מוצע, עד 2000 תווים. אפשר לשמור טיוטה חלקית בכל עת.

המדווח הבין שקיים באוצריא "יעד בן 2000 תווים" ושאל מהו. בפועל 2000 הוא רק תקרת האורך של הטקסט שמקלידים בשדה (`LinkTargetReportData.maxProposedTargetLength`).

## הסיבה

הנוסח מאז שנוסף הדיווח על יעד קישור (1ef96ef50, ‏#4614): "עד 2000 תווים" צמוד ל"יעד מדויק מוצע", ולכן נקרא כתיאור של היעד ולא של אורך הטקסט.

## התיקון

ניסוח מחדש בלבד (`ReportMessages.linkTargetRequired`, והתרגום ב-`settings_en.arb` + הקטלוג שנוצר מחדש):

> יש לכתוב בשדה את היעד המדויק המוצע (אורך הטקסט: עד 2,000 תווים). אפשר לשמור טיוטה חלקית בכל עת.

באנגלית: "Type the exact proposed target in the field (text length: up to 2,000 characters). You can save an incomplete draft at any time."

ההתנהגות לא השתנתה: אותם תנאים, אותה מגבלה, אותם מקומות שבהם ההודעה מוצגת (שגיאת השדה, שורת העזר, וההודעה בעריכת דיווח שמור בהגדרות).

Fixes #8279

## בדיקות

- `test/reports/link_target_report_dialog_test.dart` — בדיקה חדשה בעברית ובאנגלית: בדיאלוג שנפתח מקישור, ההנחיה אומרת ש-2,000 הוא אורך הטקסט, והנוסח הדו-משמעי אינו מופיע; אחרי הקלדת 2,001 תווים — גם שגיאת השדה וגם שורת העזר. נכשלת על dev (2/2), עוברת בענף.
- רוחבי (`test/reports`, `test/settings/l10n`, `test/settings/panels`, `test/settings/dialogs`, `link_target_report_service_test`, `note_error_report_test`, ‏`flutter test -j 1`): בענף 686 עוברות, 0 נכשלות; על dev ‏29ee380c6: ‏684 עוברות, 0 נכשלות (ההפרש = שתי הבדיקות החדשות).
- `dart analyze` ו-`dart format` נקיים; הקטלוג נוצר ב-`dart run tool/generate_settings_l10n.dart` (כמו בבדיקת ה-CI).

<!-- SUITE -->

## צילומים מהאפליקציה

מהאפליקציה האמיתית: build של Linux על Xvfb, ממשק בעברית, ספרייה v44, חלון 1280x800. בראשית עם רש"י בחלונית המפרשים, לחיצה ימנית על פריט של רש"י ← "דווח על שגיאה" ← "על יעד הקישור".

**לפני ואחרי, אחרי הדבקת 2,001 תווים** (למעלה dev, למטה הענף): הודעת השגיאה מתחת לשדה ושורת העזר מתחת לכפתורים.
![דיאלוג יעד הקישור — לפני ואחרי](https://github.com/dudua99/otzaria/raw/6e45ea3ea0c6bd1d3dc9aef1e5dcaad5037dce99/dialog_too_long_before_after.png)

**לפני (dev), שדה ריק** — שורת העזר: "יש לציין יעד מדויק מוצע, עד 2000 תווים. אפשר לשמור טיוטה חלקית בכל עת."
![לפני — שדה ריק](https://github.com/dudua99/otzaria/raw/6e45ea3ea0c6bd1d3dc9aef1e5dcaad5037dce99/before_empty.png)

**אחרי, שדה ריק** — שורת העזר: "יש לכתוב בשדה את היעד המדויק המוצע (אורך הטקסט: עד 2,000 תווים). אפשר לשמור טיוטה חלקית בכל עת."
![אחרי — שדה ריק](https://github.com/dudua99/otzaria/raw/6e45ea3ea0c6bd1d3dc9aef1e5dcaad5037dce99/after_empty.png)

**לפני (dev), 2,001 תווים בשדה**:
![לפני — טקסט ארוך מדי](https://github.com/dudua99/otzaria/raw/6e45ea3ea0c6bd1d3dc9aef1e5dcaad5037dce99/before_too_long.png)

**אחרי, 2,001 תווים בשדה**:
![אחרי — טקסט ארוך מדי](https://github.com/dudua99/otzaria/raw/6e45ea3ea0c6bd1d3dc9aef1e5dcaad5037dce99/after_too_long.png)
