DONE

# shots30: צילומים אמיתיים ל-seg8493 ול-report8494

## סביבה
- Ubuntu 24.04.5 LTS native, x86_64, nproc 4, 15 GB. Flutter 3.50.1, Rust (rustup preinstalled), WPE SDK 2.48.7 + libicu72/libavif15/libdav1d6 מ-lunar + libjpeg.so.62 (libjpeg-turbo 2.1.5) לפי SHOTS.md.
- Xvfb :99 1920x1080, openbox, LANG/LC_ALL=he_IL.UTF-8, LANGUAGE=he; fc-match "Noto Sans Hebrew" = NotoSansHebrew-Regular.ttf. RUST_BACKTRACE unset.
- ספרייה: SeforimLibrary v44-20261218123905, seforim-schema7.db.zst.part-000 sha256 896855774120baf636bb44a144102b4cebd7a0558fe02667736bcd5fe304e279, part-001 dfbd9a0eb8bec6d43cdfc28c085e6fdfb7160e0632c5c0ac5d6b73e7e25e9ba3 (אותם hash כמו heads8496-shots). בלי אינדקס חיפוש; בכל צילום indexing=0 progress=0 (אין toast).
- חלון 1280x800, DPR 1.0, הגדלת טקסט 1.0, גודל גופן ברירת מחדל (25).

## קוד
- BEFORE: upstream/dev bcaafd11b.
- AFTER: bcaafd11b + 83ad7b8f4 7e1782bed (fix/segmented-label-word-break-8493 @ 7e1782bed) + 69636aac8 1dac78d2f 033eae2f7 (fix/report-target-in-menu-previews-8494 @ 033eae2f7). cherry-pick בלי התנגשות. ענף מקומי בלבד.

## קבצים
qa-shots/seg8493-real @ 4bca45f0c88dfee28a002d9946595ff97c064f2a
- https://raw.githubusercontent.com/dudua99/otzaria/4bca45f0c88dfee28a002d9946595ff97c064f2a/before_seg8493_panel.png (1280x800)
- https://raw.githubusercontent.com/dudua99/otzaria/4bca45f0c88dfee28a002d9946595ff97c064f2a/after_seg8493_panel.png (1280x800)
- https://raw.githubusercontent.com/dudua99/otzaria/4bca45f0c88dfee28a002d9946595ff97c064f2a/seg8493_panel_after_before_crop.png (720x200)

qa-shots/report8494-real @ f19ada6cda47fcf95a94bb8b401363cca89f5b24
- https://raw.githubusercontent.com/dudua99/otzaria/f19ada6cda47fcf95a94bb8b401363cca89f5b24/before_report8494_commentators.png (1280x800)
- https://raw.githubusercontent.com/dudua99/otzaria/f19ada6cda47fcf95a94bb8b401363cca89f5b24/after_report8494_commentators.png (1280x800)
- https://raw.githubusercontent.com/dudua99/otzaria/f19ada6cda47fcf95a94bb8b401363cca89f5b24/report8494_commentators_after_before.png (2560x800)
- https://raw.githubusercontent.com/dudua99/otzaria/f19ada6cda47fcf95a94bb8b401363cca89f5b24/before_report8494_links.png (1280x800)
- https://raw.githubusercontent.com/dudua99/otzaria/f19ada6cda47fcf95a94bb8b401363cca89f5b24/after_report8494_links.png (1280x800)
- https://raw.githubusercontent.com/dudua99/otzaria/f19ada6cda47fcf95a94bb8b401363cca89f5b24/report8494_links_after_before.png (2560x800)
- https://raw.githubusercontent.com/dudua99/otzaria/f19ada6cda47fcf95a94bb8b401363cca89f5b24/before_report8494_siblings.png (1280x800)
- https://raw.githubusercontent.com/dudua99/otzaria/f19ada6cda47fcf95a94bb8b401363cca89f5b24/after_report8494_siblings.png (1280x800)
- https://raw.githubusercontent.com/dudua99/otzaria/f19ada6cda47fcf95a94bb8b401363cca89f5b24/report8494_siblings_after_before.png (2560x800)

קבצי *_after_before: אחרי משמאל, לפני מימין. ה-crop של seg8493 הוא x 840..1200, y 345..545 (החלונית בצד ימין).

## מה רואים (מה-log, לא מהתמונות)
### seg8493 — ברכות בצורת הדף, "הגדרות תצוגת טורים" (רוחב החלונית 350, viewport 845,203 350x564), הבורר "שמירת בחירת מפרשים" כולו בתוך ה-viewport
- לפני: tile 318x130, ארבעת המקטעים בשורה אחת. "קטגוריה": רוחב 47.5, המילה 47.6, 2 שורות = המילה נשברת באמצעה. גם "ספר זה בשולחן" ו"לשונית זו" ב-2 שורות.
- אחרי: tile 318x162, שתי שורות של מקטעים (y 448 ו-488). כל התוויות בשורה אחת: "קטגוריה" 47.6/47.6, "ספר זה בשולחן" 90.4, "לשונית זו" 54.0.
### report8494 — תפריט ימני אמיתי (עכבר: לחיצה ימנית, ריחוף על תת-התפריט ואז על הפריט, המתנה להצצה)
- (1) בראשית, פסוק א, "מפרשים על פסקה זו" > רש"י: 3 קטעי רש"י בהצצה. לפני: 0 כפתורי "דווח על יעד הקישור", onReportTarget=false לכל קטע. אחרי: כפתור 1 (הכותרות החוזרות של קטעים 2-3 מוסתרות לפי #7729, כמו שכתוב ב-BODY של report8494), onReportTarget=true לכל 3.
- (2) בראשית, פסוק א, "קישורים" > "בראשית, א, כא" (הפריט הראשון בתת-התפריט): לפני 0, אחרי 1.
- (3) רשב"א על ברכות (ספר מפרש), "מפרשים נוספים על …" > "המאור הקטן על ברכות": לפני 0, אחרי 1.
- ההבדל בין לפני לאחרי בתמונות (AE): seg 71251 (התוכן מתחת לבורר זז ב-32px), מפרשים 35074 באזור 357x332+398+445, קישורים 19131 באזור 383x188+385+82, מפרשים נוספים 32502 באזור 357x331+346+82 = אזור ההצצה.
- יציבות: הרצה שנייה של כל הצילומים נתנה תמונות זהות (AE=0, פעם אחת 8 פיקסלים).

## מה לא הלך לפי התוכנית
- הרצה ראשונה של ה-harness נפלה (שם ספר עם ״ ולא ") והשאירה חלון אפליקציה פתוח. הוא נסגר, ושתי הפאזות צולמו מחדש עם חלון אחד בלבד (xdotool: חלון גלוי אחד). התמונות הסופיות מההרצות הנקיות.
- בהרצה הראשונה של seg ה-tile נגלל כך שהכותרת שלו הייתה מתחת לכותרת החלונית. תוקן ב-harness (Scrollable.ensureVisible על ה-tile, alignment 0.4) וצולם מחדש.
- אין FLUTTER ERROR באף הרצה סופית.

## log before (seg: ONLY=a, ההרצה הסופית)
```
lib=/root/.local/share/otzaria/books
dpr=1.0 textScale=1.0
seg loaded "ברכות" cat="null" shape=true fontSize=25.0 available=50
rail [ספרייה=1, חיפוש=1, הגדרות=1]
seg settings button=1
seg panel viewport=845,203 350x564
seg panel title=1
seg "קטגוריה" texts=1
seg scope tiles=1
seg tile rect=861,377 318x130
  seg label "": w=24.0 lines=1 longestWord=24.0 brokenWord=false clipped=false at=1139,404
  seg label "שמירת בחירת מפרשים": w=242.0 lines=1 longestWord=161.7 brokenWord=false clipped=false at=885,385
  seg label "המפרשים והטורים המוסתרים יחולו על "ברכות" בכל שולחנות העבודה": w=242.0 lines=2 longestWord=59.0 brokenWord=false clipped=false at=885,409
  seg label "ספר זה": w=42.3 lines=1 longestWord=24.9 brokenWord=false clipped=false at=1106,465
  seg label "ספר זה בשולחן": w=47.5 lines=2 longestWord=44.2 brokenWord=false clipped=false at=1032,455
  seg label "קטגוריה": w=47.5 lines=2 longestWord=47.6 brokenWord=false clipped=false at=961,455
  seg label "לשונית זו": w=47.5 lines=2 longestWord=41.2 brokenWord=false clipped=false at=889,455
seg label rows (distinct top y)=[404.0, 385.0, 409.0, 465.0, 455.0]
seg-at-shot "קטגוריה" texts=1
seg-at-shot scope tiles=1
seg-at-shot tile rect=861,377 318x130
  seg-at-shot label "": w=24.0 lines=1 longestWord=24.0 brokenWord=false clipped=false at=1139,404
  seg-at-shot label "שמירת בחירת מפרשים": w=242.0 lines=1 longestWord=161.7 brokenWord=false clipped=false at=885,385
  seg-at-shot label "המפרשים והטורים המוסתרים יחולו על "ברכות" בכל שולחנות העבודה": w=242.0 lines=2 longestWord=59.0 brokenWord=false clipped=false at=885,409
  seg-at-shot label "ספר זה": w=42.3 lines=1 longestWord=24.9 brokenWord=false clipped=false at=1106,465
  seg-at-shot label "ספר זה בשולחן": w=47.5 lines=2 longestWord=44.2 brokenWord=false clipped=false at=1032,455
  seg-at-shot label "קטגוריה": w=47.5 lines=2 longestWord=47.6 brokenWord=false clipped=false at=961,455
  seg-at-shot label "לשונית זו": w=47.5 lines=2 longestWord=41.2 brokenWord=false clipped=false at=889,455
seg-at-shot label rows (distinct top y)=[404.0, 385.0, 409.0, 465.0, 455.0]
ready seg8493_panel window=1280x800 indexing=0 progress=0
finished
```
## log after (seg: ONLY=a, ההרצה הסופית)
```
lib=/root/.local/share/otzaria/books
dpr=1.0 textScale=1.0
seg loaded "ברכות" cat="null" shape=true fontSize=25.0 available=50
rail [ספרייה=1, חיפוש=1, הגדרות=1]
seg settings button=1
seg panel viewport=845,203 350x564
seg panel title=1
seg "קטגוריה" texts=1
seg scope tiles=1
seg tile rect=861,364 318x162
  seg label "": w=24.0 lines=1 longestWord=24.0 brokenWord=false clipped=false at=1139,391
  seg label "שמירת בחירת מפרשים": w=242.0 lines=1 longestWord=161.7 brokenWord=false clipped=false at=885,372
  seg label "המפרשים והטורים המוסתרים יחולו על "ברכות" בכל שולחנות העבודה": w=242.0 lines=2 longestWord=59.0 brokenWord=false clipped=false at=885,396
  seg label "ספר זה": w=42.3 lines=1 longestWord=24.9 brokenWord=false clipped=false at=1070,448
  seg label "ספר זה בשולחן": w=90.4 lines=1 longestWord=44.2 brokenWord=false clipped=false at=903,448
  seg label "קטגוריה": w=47.6 lines=1 longestWord=47.6 brokenWord=false clipped=false at=1068,488
  seg label "לשונית זו": w=54.0 lines=1 longestWord=41.2 brokenWord=false clipped=false at=921,488
seg label rows (distinct top y)=[391.0, 372.0, 396.0, 448.0, 488.0]
seg-at-shot "קטגוריה" texts=1
seg-at-shot scope tiles=1
seg-at-shot tile rect=861,364 318x162
  seg-at-shot label "": w=24.0 lines=1 longestWord=24.0 brokenWord=false clipped=false at=1139,391
  seg-at-shot label "שמירת בחירת מפרשים": w=242.0 lines=1 longestWord=161.7 brokenWord=false clipped=false at=885,372
  seg-at-shot label "המפרשים והטורים המוסתרים יחולו על "ברכות" בכל שולחנות העבודה": w=242.0 lines=2 longestWord=59.0 brokenWord=false clipped=false at=885,396
  seg-at-shot label "ספר זה": w=42.3 lines=1 longestWord=24.9 brokenWord=false clipped=false at=1070,448
  seg-at-shot label "ספר זה בשולחן": w=90.4 lines=1 longestWord=44.2 brokenWord=false clipped=false at=903,448
  seg-at-shot label "קטגוריה": w=47.6 lines=1 longestWord=47.6 brokenWord=false clipped=false at=1068,488
  seg-at-shot label "לשונית זו": w=54.0 lines=1 longestWord=41.2 brokenWord=false clipped=false at=921,488
seg-at-shot label rows (distinct top y)=[391.0, 372.0, 396.0, 448.0, 488.0]
ready seg8493_panel window=1280x800 indexing=0 progress=0
finished
```

## log before — הרצה מלאה נקייה (מקור התמונות של report8494; שורות ארוכות קוצרו ל-300 תווים)
```
lib=/root/.local/share/otzaria/books
dpr=1.0 textScale=1.0
seg loaded "ברכות" cat="null" shape=true fontSize=25.0 available=50
rail [ספרייה=1, חיפוש=1, הגדרות=1]
seg settings button=1
seg panel title=1
seg "קטגוריה" texts=1
seg scope tiles=1
seg tile rect=861,140 318x130
  seg label "": w=24.0 lines=1 longestWord=24.0 brokenWord=false clipped=false at=1139,167
  seg label "שמירת בחירת מפרשים": w=242.0 lines=1 longestWord=161.7 brokenWord=false clipped=false at=885,148
  seg label "המפרשים והטורים המוסתרים יחולו על "ברכות" בכל שולחנות העבודה": w=242.0 lines=2 longestWord=59.0 brokenWord=false clipped=false at=885,172
  seg label "ספר זה": w=42.3 lines=1 longestWord=24.9 brokenWord=false clipped=false at=1106,228
  seg label "ספר זה בשולחן": w=47.5 lines=2 longestWord=44.2 brokenWord=false clipped=false at=1032,218
  seg label "קטגוריה": w=47.5 lines=2 longestWord=47.6 brokenWord=false clipped=false at=961,218
  seg label "לשונית זו": w=47.5 lines=2 longestWord=41.2 brokenWord=false clipped=false at=889,218
seg label rows (distinct top y)=[167.0, 148.0, 172.0, 228.0, 218.0]
ready seg8493_panel window=1280x800 indexing=0 progress=0
rep1 loaded "בראשית" cat="null" shape=false fontSize=25.0 available=115
rail [ספרייה=1, חיפוש=1, הגדרות=1]
rep1 right-click on "(א) בְּרֵאשִׁ֖ית בָּרָ֣א אֱלֹהִ֑ים אֵ֥ת " rect=44,371 1117x38
rep1 commentators entry matches=1
rep1 submenu new texts: [, בחר מפרשים מרובים, הצג את כל המפרשים על פסקה זו, הצג את כל חז"ל, תרגום אונקלוס על בראשית, בראשית רבה, מדרש אגדה, תרגום יונתן על בראשית, תרגום ירושלמי, תר�
rep1 rashi entry matches=1
rep1 previews=3 reportButtons(tooltip "דווח על יעד הקישור")=0 materialErrorIcons=0
  rep1 preview link="רש"י על בראשית, א, א, א" onReportTarget=false
  rep1 preview link="רש"י על בראשית, א, א, ב" onReportTarget=false
  rep1 preview link="רש"י על בראשית, א, א, ג" onReportTarget=false
ready report8494_commentators window=1280x800 indexing=0 progress=0
rep2 right-click on "(א) בְּרֵאשִׁ֖ית בָּרָ֣א אֱלֹהִ֑ים אֵ֥ת " rect=44,371 1117x38
rep2 links entry matches=1
rep2 submenu new texts: [בראשית, א, כא, בראשית, ב, ד, דברים, א, לט, ירמיהו, ב, ג, משלי, ט, י, תהילים, לג, ו, תהילים, לג, ט, אבות דרבי נתן נוסח ב, לז, א, אבות דרבי נתן נוסח ב, מג, יב, אבות דרבי נ�
rep2 link entry matches=1
rep2 previews=1 reportButtons(tooltip "דווח על יעד הקישור")=0 materialErrorIcons=0
  rep2 preview link="בראשית, א, כא" onReportTarget=false
ready report8494_links window=1280x800 indexing=0 progress=0
rep3 candidates: [רשב״א על ברכות]
rep3 loaded "רשב״א על ברכות" cat="null" shape=false fontSize=25.0 available=0
rail [ספרייה=1, חיפוש=1, הגדרות=1]
rep3 right-click on "[מתני']: מעשה ובאו בניו מבית המשתה. מה ש" rect=44,131 1117x2812
rep3 siblings entry matches=1
rep3 submenu new texts: [המאור הקטן על ברכות, דף א., מאירי על ברכות, תלמוד ב., פסקי הרא"ש על ברכות, פרק א, הלכה א, קובץ שיטות קמאי על ברכות, דף ב., ריבב"ן, רא"ה על ברכות, דף ב., רי"ף ברכות, 
rep3 sibling entry matches=1
rep3 previews=1 reportButtons(tooltip "דווח על יעד הקישור")=0 materialErrorIcons=0
  rep3 preview link="המאור הקטן על ברכות" onReportTarget=false
ready report8494_siblings window=1280x800 indexing=0 progress=0
finished
```

## log after — הרצה מלאה נקייה (מקור התמונות של report8494; שורות ארוכות קוצרו ל-300 תווים)
```
lib=/root/.local/share/otzaria/books
dpr=1.0 textScale=1.0
seg loaded "ברכות" cat="null" shape=true fontSize=25.0 available=50
rail [ספרייה=1, חיפוש=1, הגדרות=1]
seg settings button=1
seg panel title=1
seg "קטגוריה" texts=1
seg scope tiles=1
seg tile rect=861,108 318x162
  seg label "": w=24.0 lines=1 longestWord=24.0 brokenWord=false clipped=false at=1139,135
  seg label "שמירת בחירת מפרשים": w=242.0 lines=1 longestWord=161.7 brokenWord=false clipped=false at=885,116
  seg label "המפרשים והטורים המוסתרים יחולו על "ברכות" בכל שולחנות העבודה": w=242.0 lines=2 longestWord=59.0 brokenWord=false clipped=false at=885,140
  seg label "ספר זה": w=42.3 lines=1 longestWord=24.9 brokenWord=false clipped=false at=1070,192
  seg label "ספר זה בשולחן": w=90.4 lines=1 longestWord=44.2 brokenWord=false clipped=false at=903,192
  seg label "קטגוריה": w=47.6 lines=1 longestWord=47.6 brokenWord=false clipped=false at=1068,232
  seg label "לשונית זו": w=54.0 lines=1 longestWord=41.2 brokenWord=false clipped=false at=921,232
seg label rows (distinct top y)=[135.0, 116.0, 140.0, 192.0, 232.0]
ready seg8493_panel window=1280x800 indexing=0 progress=0
rep1 loaded "בראשית" cat="null" shape=false fontSize=25.0 available=115
rail [ספרייה=1, חיפוש=1, הגדרות=1]
rep1 right-click on "(א) בְּרֵאשִׁ֖ית בָּרָ֣א אֱלֹהִ֑ים אֵ֥ת " rect=44,371 1117x38
rep1 commentators entry matches=1
rep1 submenu new texts: [, בחר מפרשים מרובים, הצג את כל המפרשים על פסקה זו, הצג את כל חז"ל, תרגום אונקלוס על בראשית, בראשית רבה, מדרש אגדה, תרגום יונתן על בראשית, תרגום ירושלמי, תר�
rep1 rashi entry matches=1
rep1 previews=3 reportButtons(tooltip "דווח על יעד הקישור")=1 materialErrorIcons=0
  rep1 preview link="רש"י על בראשית, א, א, א" onReportTarget=true
  rep1 preview link="רש"י על בראשית, א, א, ב" onReportTarget=true
  rep1 preview link="רש"י על בראשית, א, א, ג" onReportTarget=true
ready report8494_commentators window=1280x800 indexing=0 progress=0
rep2 right-click on "(א) בְּרֵאשִׁ֖ית בָּרָ֣א אֱלֹהִ֑ים אֵ֥ת " rect=44,371 1117x38
rep2 links entry matches=1
rep2 submenu new texts: [בראשית, א, כא, בראשית, ב, ד, דברים, א, לט, ירמיהו, ב, ג, משלי, ט, י, תהילים, לג, ו, תהילים, לג, ט, אבות דרבי נתן נוסח ב, לז, א, אבות דרבי נתן נוסח ב, מג, יב, אבות דרבי נ�
rep2 link entry matches=1
rep2 previews=1 reportButtons(tooltip "דווח על יעד הקישור")=1 materialErrorIcons=0
  rep2 preview link="בראשית, א, כא" onReportTarget=true
ready report8494_links window=1280x800 indexing=0 progress=0
rep3 candidates: [רשב״א על ברכות]
rep3 loaded "רשב״א על ברכות" cat="null" shape=false fontSize=25.0 available=0
rail [ספרייה=1, חיפוש=1, הגדרות=1]
rep3 right-click on "[מתני']: מעשה ובאו בניו מבית המשתה. מה ש" rect=44,131 1117x2812
rep3 siblings entry matches=1
rep3 submenu new texts: [המאור הקטן על ברכות, דף א., מאירי על ברכות, תלמוד ב., פסקי הרא"ש על ברכות, פרק א, הלכה א, קובץ שיטות קמאי על ברכות, דף ב., ריבב"ן, רא"ה על ברכות, דף ב., רי"ף ברכות, 
rep3 sibling entry matches=1
rep3 previews=1 reportButtons(tooltip "דווח על יעד הקישור")=1 materialErrorIcons=0
  rep3 preview link="המאור הקטן על ברכות" onReportTarget=true
ready report8494_siblings window=1280x800 indexing=0 progress=0
finished
```

## watch.log before
```
00:37:32 watching /tmp/w/shots_before
00:38:27 captured seg8493_panel wid=8388611 size=1280x800
00:38:29 finished
```

## watch.log after
```
00:38:31 watching /tmp/w/shots_after
00:39:26 captured seg8493_panel wid=8388611 size=1280x800
00:39:27 finished
```

## harness: integration_test/shots30_test.dart (מקומי בלבד, לא נדחף לענף)
```dart
// Local-only harness for shots30 (#8493 + #8494 real-app screenshots). Never committed.
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/widgets/settings_card.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/misc/link_context_menu_entry.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _only = String.fromEnvironment('ONLY');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 200));
  }
}

Future<void> _shot(WidgetTester tester, String name, {bool settle = true}) async {
  if (settle) await _pumpFor(tester, const Duration(seconds: 2));
  final size = await windowManager.getSize();
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'indexing=${find.textContaining('אינדוקס').evaluate().length} '
    'progress=${find.byType(LinearProgressIndicator).evaluate().length + find.byType(CircularProgressIndicator).evaluate().length}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

String _plain(RenderParagraph p) => p.text
    .toPlainText()
    .replaceAll(RegExp(r'[\s\u00a0\u200f\u200e]+'), ' ')
    .trim();

double _longestWord(RenderParagraph p, String text) {
  var best = 0.0;
  for (final word in text.split(' ')) {
    if (word.isEmpty) continue;
    final tp = TextPainter(
      text: TextSpan(text: word, style: p.text.style),
      textDirection: TextDirection.rtl,
      textScaler: p.textScaler,
    )..layout();
    if (tp.width > best) best = tp.width;
    tp.dispose();
  }
  return best;
}

/// Logs every label of the "שמירת בחירת מפרשים" selector: size, lines, longest word.
void _measureScope(WidgetTester tester, String phase) {
  final cat = find.text('קטגוריה');
  _note('$phase "קטגוריה" texts=${cat.evaluate().length}');
  final tile = find.ancestor(
    of: cat,
    matching: find.byWidgetPredicate((w) => w is SettingsSegmentedTile),
  );
  _note('$phase scope tiles=${tile.evaluate().length}');
  if (tile.evaluate().isEmpty) return;
  final tileBox = tester.getRect(tile.first);
  _note('$phase tile rect=${_r(tileBox)}');
  final rows = <double>{};
  for (final e in find
      .descendant(of: tile.first, matching: find.byType(RichText))
      .evaluate()) {
    final p = e.renderObject! as RenderParagraph;
    if (!p.hasSize || !p.attached) continue;
    final t = _plain(p);
    if (t.isEmpty) continue;
    final tp = TextPainter(
      text: p.text,
      textDirection: p.textDirection,
      textScaler: p.textScaler,
      maxLines: p.maxLines,
    )..layout();
    final lw = tp.minIntrinsicWidth;
    tp.layout(maxWidth: p.size.width);
    final lines = tp.computeLineMetrics().length;
    tp.dispose();
    final tl = p.localToGlobal(Offset.zero);
    rows.add(tl.dy.roundToDouble());
    _note(
      '  $phase label "$t": w=${p.size.width.toStringAsFixed(1)} lines=$lines '
      'longestWord=${lw.toStringAsFixed(1)} brokenWord=${p.size.width + 0.5 < lw} '
      'clipped=${p.didExceedMaxLines} at=${tl.dx.toStringAsFixed(0)},${tl.dy.toStringAsFixed(0)}',
    );
  }
  _note('$phase label rows (distinct top y)=${rows.length > 1 ? rows.toList() : rows.toList()}');
}

String _r(Rect r) =>
    '${r.left.toStringAsFixed(0)},${r.top.toStringAsFixed(0)} ${r.width.toStringAsFixed(0)}x${r.height.toStringAsFixed(0)}';

Set<String> _texts() => {
  for (final e in find.byType(RichText).evaluate())
    if ((e.renderObject as RenderParagraph?)?.attached ?? false)
      _plain(e.renderObject! as RenderParagraph),
};

/// The hittable Text whose plain text == [label] (or startsWith when [prefix]).
Finder _menuText(String label, {bool prefix = false}) => find.byWidgetPredicate(
  (w) {
    if (w is! RichText) return false;
    final t = w.text
        .toPlainText()
        .replaceAll(RegExp(r'[\s\u00a0\u200f\u200e]+'), ' ')
        .trim();
    return prefix ? t.startsWith(label) : t == label;
  },
);

Future<void> _glide(
  WidgetTester tester,
  TestGesture g,
  Offset from,
  Offset to, {
  int steps = 8,
}) async {
  for (var i = 1; i <= steps; i++) {
    await g.moveTo(Offset.lerp(from, to, i / steps)!);
    await tester.pump(const Duration(milliseconds: 30));
  }
}

void _logPreview(String phase) {
  final previews = find.byType(LinkHoverPreviewContent);
  final report = find.byTooltip('דווח על יעד הקישור');
  final reportIcons = find.byIcon(Icons.error_outline).evaluate().length;
  _note(
    '$phase previews=${previews.evaluate().length} '
    'reportButtons(tooltip "דווח על יעד הקישור")=${report.evaluate().length} '
    'materialErrorIcons=$reportIcons',
  );
  for (final e in previews.evaluate()) {
    final w = e.widget as LinkHoverPreviewContent;
    _note(
      '  $phase preview link="${w.link.heRef}" onReportTarget=${w.onReportTarget != null}',
    );
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('shots30', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final libPath = await AppPaths.getLibraryPath();
    _note('lib=$libPath');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final library = await DataRepository.instance.library;
    await _pumpFor(tester, const Duration(seconds: 8));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 1));
    final mq = MediaQuery.of(tester.element(find.byType(App)));
    _note('dpr=${mq.devicePixelRatio} textScale=${mq.textScaler.scale(10) / 10}');
    final all = library.getAllBooks().whereType<TextBook>().toList();

    TextBook book(String title) => all.firstWhere((b) => b.title == title);

    Future<TextBookTab> open(
      String name,
      TextBook b, {
      bool? split,
      bool? shape,
      int index = 0,
    }) async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      final tab = TextBookTab(
        book: b,
        index: index,
        commentators: const [],
        splitedView: split,
        showPageShapeView: shape,
      );
      tabs.add(AddTab(tab));
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      for (var i = 0; i < 40; i++) {
        await _pumpFor(tester, const Duration(milliseconds: 500));
        if (tab.bloc.state is TextBookLoaded) break;
      }
      await _pumpFor(tester, const Duration(seconds: 6));
      final st = tab.bloc.state;
      if (st is TextBookLoaded) {
        _note(
          '$name loaded "${b.title}" cat="${b.heCategories}" shape=${st.showPageShapeView} '
          'fontSize=${st.fontSize} available=${st.availableCommentators.length}',
        );
      } else {
        _note('$name NOT loaded: ${st.runtimeType}');
      }
      final rail = [
        for (final l in ['ספרייה', 'חיפוש', 'הגדרות'])
          '$l=${find.text(l).evaluate().length}',
      ];
      _note('rail $rail');
      return tab;
    }

    // ---------------- (a) #8493 page shape settings panel ----------------
    if (_only.isEmpty || _only == 'a') {
      await open('seg', book('ברכות'), shape: true);
      final btn = find.byKey(const ValueKey('reader-page-shape-settings'));
      _note('seg settings button=${btn.evaluate().length}');
      await tester.tap(btn.first);
      await _pumpFor(tester, const Duration(seconds: 2));
      final scope = find.text('קטגוריה');
      final scopeTile = find.ancestor(
        of: scope,
        matching: find.byWidgetPredicate((w) => w is SettingsSegmentedTile),
      );
      if (scopeTile.evaluate().isNotEmpty) {
        await Scrollable.ensureVisible(
          tester.element(scopeTile.first),
          alignment: 0.4,
        );
        await _pumpFor(tester, const Duration(seconds: 1));
        final vp = find.ancestor(
          of: scopeTile.first,
          matching: find.byType(Scrollable),
        );
        if (vp.evaluate().isNotEmpty) {
          _note('seg panel viewport=${_r(tester.getRect(vp.first))}');
        }
      }
      final panelTitle = find.text('הגדרות תצוגת טורים');
      _note('seg panel title=${panelTitle.evaluate().length}');
      _measureScope(tester, 'seg');
      await _pumpFor(tester, const Duration(seconds: 3));
      _measureScope(tester, 'seg-at-shot');
      await _shot(tester, 'seg8493_panel', settle: false);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(seconds: 1));
    }

    // ---------------- (b) #8494 right-click previews ----------------
    if (_only.isEmpty || _only == 'b') {
      final mouse = await tester.createGesture(
        kind: PointerDeviceKind.mouse,
        buttons: kSecondaryMouseButton,
      );
      await mouse.addPointer(location: const Offset(5, 400));

      Future<Offset?> rightClickParagraph(String phase, bool Function(String) want) async {
        Rect? target;
        final seen = <String>[];
        for (final e in find
            .descendant(
              of: find.byType(SmartTextWidget),
              matching: find.byWidgetPredicate((_) => true),
            )
            .evaluate()) {
          final p = e.renderObject;
          if (p is! RenderParagraph || !p.attached || !p.hasSize) continue;
          if (seen.length < 8) seen.add(_plain(p).substring(0, _plain(p).length.clamp(0, 30)));
          final t = _plain(p);
          if (!want(t)) continue;
          final r = p.localToGlobal(Offset.zero) & p.size;
          if (r.top < 90 || r.top > 650) continue;
          target = r;
          _note('$phase right-click on "${t.substring(0, t.length.clamp(0, 40))}" rect=${_r(r)}');
          break;
        }
        if (target == null) {
          _note('$phase NO paragraph found; smartText=${find.byType(SmartTextWidget).evaluate().length} first=$seen');
          return null;
        }
        final at = Offset(target.center.dx, target.top + 12);
        await _glide(tester, mouse, const Offset(5, 400), at, steps: 4);
        await mouse.down(at);
        await tester.pump(const Duration(milliseconds: 50));
        await mouse.up();
        await _pumpFor(tester, const Duration(milliseconds: 1500));
        return at;
      }

      Future<Offset?> hoverEntry(
        String phase,
        Offset from,
        Finder f, {
        Duration wait = const Duration(milliseconds: 1500),
      }) async {
        final hits = f.evaluate().toList();
        _note('$phase entry matches=${hits.length}');
        if (hits.isEmpty) return null;
        final r = tester.getRect(f.last);
        final to = r.center;
        // horizontal first, then vertical, as a person moves into a submenu
        await _glide(tester, mouse, from, Offset(to.dx, from.dy));
        await _glide(tester, mouse, Offset(to.dx, from.dy), to);
        await _pumpFor(tester, wait);
        return to;
      }

      Future<void> closeMenus() async {
        await mouse.moveTo(const Offset(5, 400));
        for (var i = 0; i < 4; i++) {
          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
          await _pumpFor(tester, const Duration(milliseconds: 300));
        }
        await _pumpFor(tester, const Duration(seconds: 1));
      }

      // (1) בראשית: "מפרשים על פסקה זו" -> רש"י
      await open('rep1', book('בראשית'), split: true);
      var at = await rightClickParagraph('rep1', (t) => t.startsWith('(א)') || t.contains('בְּרֵאשִׁית'));
      if (at != null) {
        final before = _texts();
        final p1 = await hoverEntry('rep1 commentators', at, _menuText('מפרשים על פסקה זו'));
        if (p1 != null) {
          final added = _texts().difference(before);
          _note('rep1 submenu new texts: ${added.where((t) => t.length < 40).take(15).toList()}');
          final rashi = _menuText('רש"י', prefix: true);
          final p2 = await hoverEntry('rep1 rashi', p1, rashi, wait: const Duration(seconds: 3));
          if (p2 != null) {
            _logPreview('rep1');
            await _shot(tester, 'report8494_commentators', settle: false);
          }
        }
      }
      await closeMenus();

      // (2) בראשית: "קישורים" -> first link
      at = await rightClickParagraph('rep2', (t) => t.startsWith('(א)') || t.contains('בְּרֵאשִׁית'));
      if (at != null) {
        final before = _texts();
        final p1 = await hoverEntry('rep2 links', at, _menuText('קישורים'));
        if (p1 != null) {
          await _pumpFor(tester, const Duration(seconds: 1));
          final added = _texts().difference(before).where(
            (t) => t.isNotEmpty && t.length < 60 && !t.startsWith('פתח') && !t.startsWith('טוען'),
          ).toList();
          _note('rep2 submenu new texts: ${added.take(12).toList()}');
          if (added.isNotEmpty) {
            final p2 = await hoverEntry('rep2 link', p1, _menuText(added.first), wait: const Duration(seconds: 3));
            if (p2 != null) {
              _logPreview('rep2');
              await _shot(tester, 'report8494_links', settle: false);
            }
          }
        }
      }
      await closeMenus();

      // (3) רשב"א על ברכות: "מפרשים נוספים על …" -> one commentary
      final rashbaCands = all
          .where((b) => b.title.startsWith('רשב') && b.title.contains('ברכות'))
          .map((b) => b.title)
          .toList();
      _note('rep3 candidates: $rashbaCands');
      final rashbaTitle = rashbaCands.first;
      await open('rep3', book(rashbaTitle), split: true, index: 3);
      at = await rightClickParagraph('rep3', (t) => t.length > 60);
      if (at != null) {
        final before = _texts();
        final p1 = await hoverEntry('rep3 siblings', at, _menuText('מפרשים נוספים על', prefix: true));
        if (p1 != null) {
          await _pumpFor(tester, const Duration(seconds: 1));
          final added = _texts().difference(before).where(
            (t) => t.isNotEmpty && t.length < 40 && !t.startsWith('פתח') && !t.startsWith('טוען') && !t.startsWith('הצג'),
          ).toList();
          _note('rep3 submenu new texts: ${added.take(12).toList()}');
          if (added.isNotEmpty) {
            final p2 = await hoverEntry('rep3 sibling', p1, _menuText(added.first), wait: const Duration(seconds: 3));
            if (p2 != null) {
              _logPreview('rep3');
              await _shot(tester, 'report8494_siblings', settle: false);
            }
          }
        }
      }
      await closeMenus();
      await mouse.removePointer();
    }

    tabs.add(CloseAllTabs());
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
