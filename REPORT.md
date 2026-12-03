DONE

# Real-app re-shoot for QA of #4231 (AFTER = 5dc3cc7db, incl. the QA fix to LibraryRowLinks)

Environment: same as prbody/4231rest-shots (native Ubuntu 24.04, Flutter 3.50.1, WPE SDK 2.48.7 + lunar sonames + libjpeg 62 built from 2.1.5, Xvfb :99 + openbox, he_IL.UTF-8, library v41 DB + index with verified sha256, window 1280x800 DPR 1.0, light theme, grid). Test file = the one in prbody/4231rest-shots plus a log line that counts RenderParagraph.didExceedMaxLines inside LibraryRowLinks before the search_grid shot (local only).

- BEFORE shots: copied unchanged from qa-shots/4231rest-real (upstream/dev a61eb1476, unchanged since).
- after0 = producer head 7c3471819: `link texts=261 truncated=[19 segments: בעל הטורים, קיצור בעל הטורים ×5, שולחן ערוך ×13]`
- after = 5dc3cc7db (QA fix): `link texts=261 truncated=[]`
- Things that went wrong: first two runs segfaulted in libflutter_linux_gtk.so ~4 s after start because RUST_BACKTRACE was still exported (known lesson in SHOTS.md); unset → fine.

## Images (qa-shots/4231rest-real2 @ 9b350cef83efc0fee6a38c660513d2cb01985ee3)
```
after_after_author_click.png 1280x800
after_after_category_click.png 1280x800
after_search_grid.png 1280x800
before_after_author_click.png 1280x800
before_after_category_click.png 1280x800
before_search_grid.png 1280x800
path_truncation_before_after.png 1448x460
```
path_truncation_before_after.png = crop 720x460+460+340 of after0_search_grid (left, producer head) | 8px grey | after_search_grid (right, QA fix).

## [SHOTS] log — after
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he dark=false libraryViewMode=grid libraryShowPreview=true autoIndex=false
after/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
library loaded: topCategories=16 currentCategory=ספריית אוצריא
after/search field rect=L447 T56 R755 B80 primaryFocus=FocusNode searchFocusHasFocus=true
after/search attempt 1 ok=true field="טור" fieldFound=1 query="טור" results=38 isSearching=false authorFilter=null cards=6 allGridItems=38
after/search search field="טור" fieldFound=1
after/search state: query="טור" results=38 categoryResults=5 authorFilter=null currentCategory=ספריית אוצריא previewBook=טור isSearching=false visibleCards=6 searchField="טור"
after/search card 1: title="טור" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="הלכה, טור" showTopics=true rect=L825 T358 R1163 B470 authorTextRect=L1045 T395 R1149 B411 LibraryRowLinks=2 InkWell=6 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, ארבעה טורים [או כפי שנתקבל לקראו בקיצור 'הטור'] הוא ספר הלכה שיטתי, המסכם את כל ההלכות הנוגעות למעשה בזמן הזה, כתבו רבנו יעקב בן רבנו הרא"ש (בערך ה'ל'–ה'ק"ג) [ונקרא על שמו 'בעל הטורים']. חובר בערך ה'ס'. המחבר מספר שבשל ריבוי הדעות והמחלוקות בגלות, עד שרבים נהנים מן העולם בלא ברכה, חבר ספר בענין התפלות והברכות. "ויען כי ארכו לנו הימים בגלותינו ותשש כחנו. ושמם לבנו. ורפו ידינו. וכהו עינינו. וכבדו אזנינו. ונאלם לשונינו. ונטל מדברנו. ונסתמו מעיני חכמתינו. ונשתבשו הסברות. וגדלו המחלוקות. ורבו הדעות. ולא נשארה הלכה פסוקה שאין בה דעות שונות. עד כי רבים מועלים בהנאתן מן העולם בלא ברכה. ואמרו רבותינו ז"ל ילך אדם אצל חכם וילמדנו סדר ברכות כדי שלא יבא לידי מעילה. על כן העירוני רעיוני ומחשבותי ועם לבבי אשיחה אמרים. אקומה נא ואסובבה בבתי יעבץ תרעתים שמעתים סוכתים סופרים ואבינה בספרים. ואלקטה שנים ושלשה גרגרים בראשי האמרים מדברי המחברים. ואחבר ספר בענין התפלות והברכות ואסדרם כל דבר ודבר ברכתו הראויה לו תחלה וסוף ואבררם בענין שלא ישאר בהן ספק..." (טור, הקדמה)., אפשרויות נוספות] texts=[טור, רבנו יעקב ב"ר אשר, הלכה, , , טור, , , ]
after/search card 2: title="הטור הארוך" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, הטור הארוך" showTopics=true rect=L474 T358 R811 B470 authorTextRect=L694 T395 R797 B411 LibraryRowLinks=2 InkWell=6 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, הפירוש השלם על התורה, מאת רבנו יעקב בן אשר [בערך ה'כ"ט–ה'ק"ג] (ואינו הגימטריאות שנדפסו בחומשים, שאינן אלא הקדמותיו לפרשיות).] texts=[הטור הארוך, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , הטור הארוך, , ]
after/search card 3: title="ספר העיטור" author="רבנו יצחק ב"ר אבא מרי" authors=[רבנו יצחק ב"ר אבא מרי] path="הלכה, ראשונים" showTopics=true rect=L825 T484 R1163 B596 authorTextRect=L1022 T521 R1149 B537 LibraryRowLinks=2 InkWell=5 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, ספר העיטור (בשמו המלא: עיטור סופרים), הוא ספר יסוד בספרי ההלכה שחובר בתקופת הראשונים על ידי רבנו יצחק בן אבא מרי ממרסילייא שבחבל פרובאנס שבצרפת. המחבר ידוע בעיקר על שם ספרו, בכינוי 'בעל העיטור', ויש גם המכנים אותו 'בעל הדברות', על שם חיבורו 'עשרת הדברות' הנספח לספר העיטור (ראו להלן). "ובינם לחולי חולין. וכזהב לעופרת. כאשר אמרו רבותינו רבינו הקדוש ור' ישמעאל בר' יוסי על אביו. ברם זכור אותו האיש לטוב. והנשיא רב ששת שמו שאל ממני לפרש פרק התכלת ועל פיו פירוש פירשתי." ('ספר העיטור', הקדמת המחבר [אוצריא · שורות 2–4]). (הדפוס שבידינו ה'תר"כ)] texts=[ספר העיטור, רבנו יצחק ב"ר אבא מרי, הלכה, , , ראשונים, , ]
after/search card 4: title="בעל הטורים על בראשית" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, בעל הטורים, תורה" showTopics=true rect=L474 T484 R811 B596 authorTextRect=L694 T521 R797 B537 LibraryRowLinks=2 InkWell=8 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, פירוש על המקרא., אפשרויות נוספות] texts=[בעל הטורים על בראשית, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , בעל הטורים, , , תורה, , , ]
after/search card 5: title="קיצור בעל הטורים על שמות" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, קיצור בעל הטורים, תורה" showTopics=true rect=L825 T610 R1163 B722 authorTextRect=L1045 T647 R1149 B663 LibraryRowLinks=2 InkWell=7 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, קיצור מפירוש בעל הטורים על התורה, ובו ביאורים קצרים, רמזים וגימטריאות. נדפס במקראות גדולות.] texts=[קיצור בעל הטורים על שמות, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , קיצור בעל הטורים, , , תורה, , ]
after/search card 6: title="קיצור בעל הטורים על בראשית" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, קיצור בעל הטורים, תורה" showTopics=true rect=L474 T610 R811 B722 authorTextRect=L694 T647 R797 B663 LibraryRowLinks=2 InkWell=8 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, קיצור מפירוש בעל הטורים על התורה, ובו ביאורים קצרים, רמזים וגימטריאות. נדפס במקראות גדולות., אפשרויות נוספות] texts=[קיצור בעל הטורים על בראשית, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , קיצור בעל הטורים, , , תורה, , , ]
after/hover card title="טור" author="רבנו יעקב ב"ר אשר" authorTextRect=L1045 T395 R1149 B411 glyphRect=L1045 T395 R1149 B411 mouseAt=(1097,403) tooltip "כל ספרי המחבר" shown=1 authorTextCount(all)=9 hitPath=[TextSpan, RenderParagraph, RenderPointerListener, RenderSemanticsAnnotations, RenderMouseRegion, RenderSemanticsAnnotations, RenderMouseRegion, RenderSemanticsAnnotations, RenderPointerListener, _RenderExclusiveMouseRegion, RenderSemanticsAnnotations, _RenderLayoutSurrogateProxyBox]
after/link texts=261 truncated=[]
pre-shot search_grid navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready search_grid window=1280x800 view=1280x800 dpr=1.0
after/hover after-shot tooltip "כל ספרי המחבר" shown=1
after/author_click clicked author="רבנו יעקב ב"ר אשר" of "טור" -> authorFilter=רבנו יעקב ב"ר אשר searchResults=8 previewBook=בעל הטורים על בראשית currentCategory=ספריית אוצריא searchQuery="" field="" chips=[מחבר: רבנו יעקב ב"ר אשר, ] chip"מחבר:"=true
after/author_click state: query="" results=8 categoryResults=0 authorFilter=רבנו יעקב ב"ר אשר currentCategory=ספריית אוצריא previewBook=בעל הטורים על בראשית isSearching=false visibleCards=8 searchField=""
after/author_click card 1: title="בעל הטורים על בראשית" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, בעל הטורים, תורה" showTopics=true rect=L951 T158 R1175 B270 authorTextRect=L1057 T219 R1161 B235 LibraryRowLinks=2 InkWell=8 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, פירוש על המקרא., אפשרויות נוספות] texts=[בעל הטורים על בראשית, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , בעל הטורים, , , תורה, , , ]
after/author_click card 2: title="הטור הארוך" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, הטור הארוך" showTopics=true rect=L712 T158 R937 B270 authorTextRect=L819 T195 R923 B211 LibraryRowLinks=2 InkWell=6 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, הפירוש השלם על התורה, מאת רבנו יעקב בן אשר [בערך ה'כ"ט–ה'ק"ג] (ואינו הגימטריאות שנדפסו בחומשים, שאינן אלא הקדמותיו לפרשיות).] texts=[הטור הארוך, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , הטור הארוך, , ]
after/author_click card 3: title="קיצור בעל הטורים על בראשית" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, קיצור בעל הטורים, תורה" showTopics=true rect=L474 T158 R698 B270 authorTextRect=L580 T219 R684 B235 LibraryRowLinks=2 InkWell=8 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, קיצור מפירוש בעל הטורים על התורה, ובו ביאורים קצרים, רמזים וגימטריאות. נדפס במקראות גדולות., אפשרויות נוספות] texts=[קיצור בעל הטורים על בראשית, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , קיצור בעל הטורים, , , תורה, , , ]
after/author_click card 4: title="קיצור בעל הטורים על שמות" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, קיצור בעל הטורים, תורה" showTopics=true rect=L951 T284 R1175 B396 authorTextRect=L1057 T345 R1161 B361 LibraryRowLinks=2 InkWell=7 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, קיצור מפירוש בעל הטורים על התורה, ובו ביאורים קצרים, רמזים וגימטריאות. נדפס במקראות גדולות.] texts=[קיצור בעל הטורים על שמות, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , קיצור בעל הטורים, , , תורה, , ]
after/author_click card 5: title="קיצור בעל הטורים על ויקרא" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, קיצור בעל הטורים, תורה" showTopics=true rect=L712 T284 R937 B396 authorTextRect=L819 T345 R923 B361 LibraryRowLinks=2 InkWell=7 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, קיצור מפירוש בעל הטורים על התורה, ובו ביאורים קצרים, רמזים וגימטריאות. נדפס במקראות גדולות.] texts=[קיצור בעל הטורים על ויקרא, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , קיצור בעל הטורים, , , תורה, , ]
after/author_click card 6: title="קיצור בעל הטורים על במדבר" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, קיצור בעל הטורים, תורה" showTopics=true rect=L474 T284 R698 B396 authorTextRect=L580 T345 R684 B361 LibraryRowLinks=2 InkWell=7 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, קיצור מפירוש בעל הטורים על התורה, ובו ביאורים קצרים, רמזים וגימטריאות. נדפס במקראות גדולות.] texts=[קיצור בעל הטורים על במדבר, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , קיצור בעל הטורים, , , תורה, , ]
pre-shot after_author_click navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_author_click window=1280x800 view=1280x800 dpr=1.0
after/search2 field rect=L447 T56 R755 B80 primaryFocus=FocusNode searchFocusHasFocus=true
after/search2 attempt 1 ok=true field="טור" fieldFound=1 query="טור" results=38 isSearching=false authorFilter=null cards=6 allGridItems=38
after/search2 search field="טור" fieldFound=1
after/search2 state: query="טור" results=38 categoryResults=5 authorFilter=null currentCategory=ספריית אוצריא previewBook=טור isSearching=false visibleCards=6 searchField="טור"
after/search2 card 1: title="טור" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="הלכה, טור" showTopics=true rect=L825 T358 R1163 B470 authorTextRect=L1045 T395 R1149 B411 LibraryRowLinks=2 InkWell=6 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, ארבעה טורים [או כפי שנתקבל לקראו בקיצור 'הטור'] הוא ספר הלכה שיטתי, המסכם את כל ההלכות הנוגעות למעשה בזמן הזה, כתבו רבנו יעקב בן רבנו הרא"ש (בערך ה'ל'–ה'ק"ג) [ונקרא על שמו 'בעל הטורים']. חובר בערך ה'ס'. המחבר מספר שבשל ריבוי הדעות והמחלוקות בגלות, עד שרבים נהנים מן העולם בלא ברכה, חבר ספר בענין התפלות והברכות. "ויען כי ארכו לנו הימים בגלותינו ותשש כחנו. ושמם לבנו. ורפו ידינו. וכהו עינינו. וכבדו אזנינו. ונאלם לשונינו. ונטל מדברנו. ונסתמו מעיני חכמתינו. ונשתבשו הסברות. וגדלו המחלוקות. ורבו הדעות. ולא נשארה הלכה פסוקה שאין בה דעות שונות. עד כי רבים מועלים בהנאתן מן העולם בלא ברכה. ואמרו רבותינו ז"ל ילך אדם אצל חכם וילמדנו סדר ברכות כדי שלא יבא לידי מעילה. על כן העירוני רעיוני ומחשבותי ועם לבבי אשיחה אמרים. אקומה נא ואסובבה בבתי יעבץ תרעתים שמעתים סוכתים סופרים ואבינה בספרים. ואלקטה שנים ושלשה גרגרים בראשי האמרים מדברי המחברים. ואחבר ספר בענין התפלות והברכות ואסדרם כל דבר ודבר ברכתו הראויה לו תחלה וסוף ואבררם בענין שלא ישאר בהן ספק..." (טור, הקדמה)., אפשרויות נוספות] texts=[טור, רבנו יעקב ב"ר אשר, הלכה, , , טור, , , ]
after/search2 card 2: title="הטור הארוך" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, הטור הארוך" showTopics=true rect=L474 T358 R811 B470 authorTextRect=L694 T395 R797 B411 LibraryRowLinks=2 InkWell=6 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, הפירוש השלם על התורה, מאת רבנו יעקב בן אשר [בערך ה'כ"ט–ה'ק"ג] (ואינו הגימטריאות שנדפסו בחומשים, שאינן אלא הקדמותיו לפרשיות).] texts=[הטור הארוך, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , הטור הארוך, , ]
after/search2 card 3: title="ספר העיטור" author="רבנו יצחק ב"ר אבא מרי" authors=[רבנו יצחק ב"ר אבא מרי] path="הלכה, ראשונים" showTopics=true rect=L825 T484 R1163 B596 authorTextRect=L1022 T521 R1149 B537 LibraryRowLinks=2 InkWell=5 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, ספר העיטור (בשמו המלא: עיטור סופרים), הוא ספר יסוד בספרי ההלכה שחובר בתקופת הראשונים על ידי רבנו יצחק בן אבא מרי ממרסילייא שבחבל פרובאנס שבצרפת. המחבר ידוע בעיקר על שם ספרו, בכינוי 'בעל העיטור', ויש גם המכנים אותו 'בעל הדברות', על שם חיבורו 'עשרת הדברות' הנספח לספר העיטור (ראו להלן). "ובינם לחולי חולין. וכזהב לעופרת. כאשר אמרו רבותינו רבינו הקדוש ור' ישמעאל בר' יוסי על אביו. ברם זכור אותו האיש לטוב. והנשיא רב ששת שמו שאל ממני לפרש פרק התכלת ועל פיו פירוש פירשתי." ('ספר העיטור', הקדמת המחבר [אוצריא · שורות 2–4]). (הדפוס שבידינו ה'תר"כ)] texts=[ספר העיטור, רבנו יצחק ב"ר אבא מרי, הלכה, , , ראשונים, , ]
after/search2 card 4: title="בעל הטורים על בראשית" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, בעל הטורים, תורה" showTopics=true rect=L474 T484 R811 B596 authorTextRect=L694 T521 R797 B537 LibraryRowLinks=2 InkWell=8 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, פירוש על המקרא., אפשרויות נוספות] texts=[בעל הטורים על בראשית, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , בעל הטורים, , , תורה, , , ]
after/search2 card 5: title="קיצור בעל הטורים על שמות" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, קיצור בעל הטורים, תורה" showTopics=true rect=L825 T610 R1163 B722 authorTextRect=L1045 T647 R1149 B663 LibraryRowLinks=2 InkWell=7 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, קיצור מפירוש בעל הטורים על התורה, ובו ביאורים קצרים, רמזים וגימטריאות. נדפס במקראות גדולות.] texts=[קיצור בעל הטורים על שמות, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , קיצור בעל הטורים, , , תורה, , ]
after/search2 card 6: title="קיצור בעל הטורים על בראשית" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, קיצור בעל הטורים, תורה" showTopics=true rect=L474 T610 R811 B722 authorTextRect=L694 T647 R797 B663 LibraryRowLinks=2 InkWell=8 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, קיצור מפירוש בעל הטורים על התורה, ובו ביאורים קצרים, רמזים וגימטריאות. נדפס במקראות גדולות., אפשרויות נוספות] texts=[קיצור בעל הטורים על בראשית, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , קיצור בעל הטורים, , , תורה, , , ]
after/category card title="טור" path="הלכה, טור" segment="הלכה" pathTextRect=L1120 T444 R1149 B460 segmentRect=L1120 T444 R1149 B460 currentCategoryBefore=ספריית אוצריא
after/category hover tooltip "עבור לקטגוריה" shown=1
after/category_click clicked "הלכה" in "טור" -> currentCategory=הלכה searchQuery="" field="" searchResults=null previewBook=null authorFilter=null hint="true"
after/category_click state: query="" results=null categoryResults=null authorFilter=null currentCategory=הלכה previewBook=null isSearching=false visibleCards=0 searchField=""
pre-shot after_category_click navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_category_click window=1280x800 view=1280x800 dpr=1.0
finished
```
## [SHOTS] log — after0
```
phase=after0 paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he dark=false libraryViewMode=grid libraryShowPreview=true autoIndex=false
after0/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
library loaded: topCategories=16 currentCategory=ספריית אוצריא
after0/search field rect=L447 T56 R755 B80 primaryFocus=FocusNode searchFocusHasFocus=true
after0/search attempt 1 ok=true field="טור" fieldFound=1 query="טור" results=38 isSearching=false authorFilter=null cards=6 allGridItems=38
after0/search search field="טור" fieldFound=1
after0/search state: query="טור" results=38 categoryResults=5 authorFilter=null currentCategory=ספריית אוצריא previewBook=טור isSearching=false visibleCards=6 searchField="טור"
after0/search card 1: title="טור" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="הלכה, טור" showTopics=true rect=L825 T358 R1163 B470 authorTextRect=L1045 T395 R1149 B411 LibraryRowLinks=2 InkWell=6 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, ארבעה טורים [או כפי שנתקבל לקראו בקיצור 'הטור'] הוא ספר הלכה שיטתי, המסכם את כל ההלכות הנוגעות למעשה בזמן הזה, כתבו רבנו יעקב בן רבנו הרא"ש (בערך ה'ל'–ה'ק"ג) [ונקרא על שמו 'בעל הטורים']. חובר בערך ה'ס'. המחבר מספר שבשל ריבוי הדעות והמחלוקות בגלות, עד שרבים נהנים מן העולם בלא ברכה, חבר ספר בענין התפלות והברכות. "ויען כי ארכו לנו הימים בגלותינו ותשש כחנו. ושמם לבנו. ורפו ידינו. וכהו עינינו. וכבדו אזנינו. ונאלם לשונינו. ונטל מדברנו. ונסתמו מעיני חכמתינו. ונשתבשו הסברות. וגדלו המחלוקות. ורבו הדעות. ולא נשארה הלכה פסוקה שאין בה דעות שונות. עד כי רבים מועלים בהנאתן מן העולם בלא ברכה. ואמרו רבותינו ז"ל ילך אדם אצל חכם וילמדנו סדר ברכות כדי שלא יבא לידי מעילה. על כן העירוני רעיוני ומחשבותי ועם לבבי אשיחה אמרים. אקומה נא ואסובבה בבתי יעבץ תרעתים שמעתים סוכתים סופרים ואבינה בספרים. ואלקטה שנים ושלשה גרגרים בראשי האמרים מדברי המחברים. ואחבר ספר בענין התפלות והברכות ואסדרם כל דבר ודבר ברכתו הראויה לו תחלה וסוף ואבררם בענין שלא ישאר בהן ספק..." (טור, הקדמה)., אפשרויות נוספות] texts=[טור, רבנו יעקב ב"ר אשר, הלכה, , , טור, , , ]
after0/search card 2: title="הטור הארוך" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, הטור הארוך" showTopics=true rect=L474 T358 R811 B470 authorTextRect=L694 T395 R797 B411 LibraryRowLinks=2 InkWell=6 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, הפירוש השלם על התורה, מאת רבנו יעקב בן אשר [בערך ה'כ"ט–ה'ק"ג] (ואינו הגימטריאות שנדפסו בחומשים, שאינן אלא הקדמותיו לפרשיות).] texts=[הטור הארוך, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , הטור הארוך, , ]
after0/search card 3: title="ספר העיטור" author="רבנו יצחק ב"ר אבא מרי" authors=[רבנו יצחק ב"ר אבא מרי] path="הלכה, ראשונים" showTopics=true rect=L825 T484 R1163 B596 authorTextRect=L1022 T521 R1149 B537 LibraryRowLinks=2 InkWell=5 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, ספר העיטור (בשמו המלא: עיטור סופרים), הוא ספר יסוד בספרי ההלכה שחובר בתקופת הראשונים על ידי רבנו יצחק בן אבא מרי ממרסילייא שבחבל פרובאנס שבצרפת. המחבר ידוע בעיקר על שם ספרו, בכינוי 'בעל העיטור', ויש גם המכנים אותו 'בעל הדברות', על שם חיבורו 'עשרת הדברות' הנספח לספר העיטור (ראו להלן). "ובינם לחולי חולין. וכזהב לעופרת. כאשר אמרו רבותינו רבינו הקדוש ור' ישמעאל בר' יוסי על אביו. ברם זכור אותו האיש לטוב. והנשיא רב ששת שמו שאל ממני לפרש פרק התכלת ועל פיו פירוש פירשתי." ('ספר העיטור', הקדמת המחבר [אוצריא · שורות 2–4]). (הדפוס שבידינו ה'תר"כ)] texts=[ספר העיטור, רבנו יצחק ב"ר אבא מרי, הלכה, , , ראשונים, , ]
after0/search card 4: title="בעל הטורים על בראשית" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, בעל הטורים, תורה" showTopics=true rect=L474 T484 R811 B596 authorTextRect=L694 T521 R797 B537 LibraryRowLinks=2 InkWell=8 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, פירוש על המקרא., אפשרויות נוספות] texts=[בעל הטורים על בראשית, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , בעל הטורים, , , תורה, , , ]
after0/search card 5: title="קיצור בעל הטורים על שמות" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, קיצור בעל הטורים, תורה" showTopics=true rect=L825 T610 R1163 B722 authorTextRect=L1045 T647 R1149 B663 LibraryRowLinks=2 InkWell=7 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, קיצור מפירוש בעל הטורים על התורה, ובו ביאורים קצרים, רמזים וגימטריאות. נדפס במקראות גדולות.] texts=[קיצור בעל הטורים על שמות, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , קיצור בעל הטורים, , , תורה, , ]
after0/search card 6: title="קיצור בעל הטורים על בראשית" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, קיצור בעל הטורים, תורה" showTopics=true rect=L474 T610 R811 B722 authorTextRect=L694 T647 R797 B663 LibraryRowLinks=2 InkWell=8 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, קיצור מפירוש בעל הטורים על התורה, ובו ביאורים קצרים, רמזים וגימטריאות. נדפס במקראות גדולות., אפשרויות נוספות] texts=[קיצור בעל הטורים על בראשית, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , קיצור בעל הטורים, , , תורה, , , ]
after0/hover card title="טור" author="רבנו יעקב ב"ר אשר" authorTextRect=L1045 T395 R1149 B411 glyphRect=L1045 T395 R1149 B411 mouseAt=(1097,403) tooltip "כל ספרי המחבר" shown=1 authorTextCount(all)=9 hitPath=[TextSpan, RenderParagraph, RenderPointerListener, RenderSemanticsAnnotations, RenderMouseRegion, RenderSemanticsAnnotations, RenderMouseRegion, RenderSemanticsAnnotations, RenderPointerListener, _RenderExclusiveMouseRegion, RenderSemanticsAnnotations, _RenderLayoutSurrogateProxyBox]
after0/link texts=261 truncated=[בעל הטורים, קיצור בעל הטורים, קיצור בעל הטורים, קיצור בעל הטורים, קיצור בעל הטורים, קיצור בעל הטורים, שולחן ערוך, שולחן ערוך, שולחן ערוך, שולחן ערוך, שולחן ערוך, שולחן ערוך, שולחן ערוך, שולחן ערוך, שולחן ערוך, שולחן ערוך, שולחן ערוך, שולחן ערוך, שולחן ערוך]
pre-shot search_grid navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready search_grid window=1280x800 view=1280x800 dpr=1.0
after0/hover after-shot tooltip "כל ספרי המחבר" shown=1
after0/author_click clicked author="רבנו יעקב ב"ר אשר" of "טור" -> authorFilter=רבנו יעקב ב"ר אשר searchResults=8 previewBook=בעל הטורים על בראשית currentCategory=ספריית אוצריא searchQuery="" field="" chips=[מחבר: רבנו יעקב ב"ר אשר, ] chip"מחבר:"=true
after0/author_click state: query="" results=8 categoryResults=0 authorFilter=רבנו יעקב ב"ר אשר currentCategory=ספריית אוצריא previewBook=בעל הטורים על בראשית isSearching=false visibleCards=8 searchField=""
after0/author_click card 1: title="בעל הטורים על בראשית" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, בעל הטורים, תורה" showTopics=true rect=L951 T158 R1175 B270 authorTextRect=L1057 T219 R1161 B235 LibraryRowLinks=2 InkWell=8 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, פירוש על המקרא., אפשרויות נוספות] texts=[בעל הטורים על בראשית, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , בעל הטורים, , , תורה, , , ]
after0/author_click card 2: title="הטור הארוך" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, הטור הארוך" showTopics=true rect=L712 T158 R937 B270 authorTextRect=L819 T195 R923 B211 LibraryRowLinks=2 InkWell=6 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, הפירוש השלם על התורה, מאת רבנו יעקב בן אשר [בערך ה'כ"ט–ה'ק"ג] (ואינו הגימטריאות שנדפסו בחומשים, שאינן אלא הקדמותיו לפרשיות).] texts=[הטור הארוך, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , הטור הארוך, , ]
after0/author_click card 3: title="קיצור בעל הטורים על בראשית" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, קיצור בעל הטורים, תורה" showTopics=true rect=L474 T158 R698 B270 authorTextRect=L580 T219 R684 B235 LibraryRowLinks=2 InkWell=8 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, קיצור מפירוש בעל הטורים על התורה, ובו ביאורים קצרים, רמזים וגימטריאות. נדפס במקראות גדולות., אפשרויות נוספות] texts=[קיצור בעל הטורים על בראשית, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , קיצור בעל הטורים, , , תורה, , , ]
after0/author_click card 4: title="קיצור בעל הטורים על שמות" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, קיצור בעל הטורים, תורה" showTopics=true rect=L951 T284 R1175 B396 authorTextRect=L1057 T345 R1161 B361 LibraryRowLinks=2 InkWell=7 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, קיצור מפירוש בעל הטורים על התורה, ובו ביאורים קצרים, רמזים וגימטריאות. נדפס במקראות גדולות.] texts=[קיצור בעל הטורים על שמות, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , קיצור בעל הטורים, , , תורה, , ]
after0/author_click card 5: title="קיצור בעל הטורים על ויקרא" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, קיצור בעל הטורים, תורה" showTopics=true rect=L712 T284 R937 B396 authorTextRect=L819 T345 R923 B361 LibraryRowLinks=2 InkWell=7 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, קיצור מפירוש בעל הטורים על התורה, ובו ביאורים קצרים, רמזים וגימטריאות. נדפס במקראות גדולות.] texts=[קיצור בעל הטורים על ויקרא, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , קיצור בעל הטורים, , , תורה, , ]
after0/author_click card 6: title="קיצור בעל הטורים על במדבר" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, קיצור בעל הטורים, תורה" showTopics=true rect=L474 T284 R698 B396 authorTextRect=L580 T345 R684 B361 LibraryRowLinks=2 InkWell=7 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, קיצור מפירוש בעל הטורים על התורה, ובו ביאורים קצרים, רמזים וגימטריאות. נדפס במקראות גדולות.] texts=[קיצור בעל הטורים על במדבר, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , קיצור בעל הטורים, , , תורה, , ]
pre-shot after_author_click navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_author_click window=1280x800 view=1280x800 dpr=1.0
after0/search2 field rect=L447 T56 R755 B80 primaryFocus=FocusNode searchFocusHasFocus=true
after0/search2 attempt 1 ok=true field="טור" fieldFound=1 query="טור" results=38 isSearching=false authorFilter=null cards=6 allGridItems=38
after0/search2 search field="טור" fieldFound=1
after0/search2 state: query="טור" results=38 categoryResults=5 authorFilter=null currentCategory=ספריית אוצריא previewBook=טור isSearching=false visibleCards=6 searchField="טור"
after0/search2 card 1: title="טור" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="הלכה, טור" showTopics=true rect=L825 T358 R1163 B470 authorTextRect=L1045 T395 R1149 B411 LibraryRowLinks=2 InkWell=6 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, ארבעה טורים [או כפי שנתקבל לקראו בקיצור 'הטור'] הוא ספר הלכה שיטתי, המסכם את כל ההלכות הנוגעות למעשה בזמן הזה, כתבו רבנו יעקב בן רבנו הרא"ש (בערך ה'ל'–ה'ק"ג) [ונקרא על שמו 'בעל הטורים']. חובר בערך ה'ס'. המחבר מספר שבשל ריבוי הדעות והמחלוקות בגלות, עד שרבים נהנים מן העולם בלא ברכה, חבר ספר בענין התפלות והברכות. "ויען כי ארכו לנו הימים בגלותינו ותשש כחנו. ושמם לבנו. ורפו ידינו. וכהו עינינו. וכבדו אזנינו. ונאלם לשונינו. ונטל מדברנו. ונסתמו מעיני חכמתינו. ונשתבשו הסברות. וגדלו המחלוקות. ורבו הדעות. ולא נשארה הלכה פסוקה שאין בה דעות שונות. עד כי רבים מועלים בהנאתן מן העולם בלא ברכה. ואמרו רבותינו ז"ל ילך אדם אצל חכם וילמדנו סדר ברכות כדי שלא יבא לידי מעילה. על כן העירוני רעיוני ומחשבותי ועם לבבי אשיחה אמרים. אקומה נא ואסובבה בבתי יעבץ תרעתים שמעתים סוכתים סופרים ואבינה בספרים. ואלקטה שנים ושלשה גרגרים בראשי האמרים מדברי המחברים. ואחבר ספר בענין התפלות והברכות ואסדרם כל דבר ודבר ברכתו הראויה לו תחלה וסוף ואבררם בענין שלא ישאר בהן ספק..." (טור, הקדמה)., אפשרויות נוספות] texts=[טור, רבנו יעקב ב"ר אשר, הלכה, , , טור, , , ]
after0/search2 card 2: title="הטור הארוך" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, הטור הארוך" showTopics=true rect=L474 T358 R811 B470 authorTextRect=L694 T395 R797 B411 LibraryRowLinks=2 InkWell=6 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, הפירוש השלם על התורה, מאת רבנו יעקב בן אשר [בערך ה'כ"ט–ה'ק"ג] (ואינו הגימטריאות שנדפסו בחומשים, שאינן אלא הקדמותיו לפרשיות).] texts=[הטור הארוך, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , הטור הארוך, , ]
after0/search2 card 3: title="ספר העיטור" author="רבנו יצחק ב"ר אבא מרי" authors=[רבנו יצחק ב"ר אבא מרי] path="הלכה, ראשונים" showTopics=true rect=L825 T484 R1163 B596 authorTextRect=L1022 T521 R1149 B537 LibraryRowLinks=2 InkWell=5 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, ספר העיטור (בשמו המלא: עיטור סופרים), הוא ספר יסוד בספרי ההלכה שחובר בתקופת הראשונים על ידי רבנו יצחק בן אבא מרי ממרסילייא שבחבל פרובאנס שבצרפת. המחבר ידוע בעיקר על שם ספרו, בכינוי 'בעל העיטור', ויש גם המכנים אותו 'בעל הדברות', על שם חיבורו 'עשרת הדברות' הנספח לספר העיטור (ראו להלן). "ובינם לחולי חולין. וכזהב לעופרת. כאשר אמרו רבותינו רבינו הקדוש ור' ישמעאל בר' יוסי על אביו. ברם זכור אותו האיש לטוב. והנשיא רב ששת שמו שאל ממני לפרש פרק התכלת ועל פיו פירוש פירשתי." ('ספר העיטור', הקדמת המחבר [אוצריא · שורות 2–4]). (הדפוס שבידינו ה'תר"כ)] texts=[ספר העיטור, רבנו יצחק ב"ר אבא מרי, הלכה, , , ראשונים, , ]
after0/search2 card 4: title="בעל הטורים על בראשית" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, בעל הטורים, תורה" showTopics=true rect=L474 T484 R811 B596 authorTextRect=L694 T521 R797 B537 LibraryRowLinks=2 InkWell=8 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, פירוש על המקרא., אפשרויות נוספות] texts=[בעל הטורים על בראשית, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , בעל הטורים, , , תורה, , , ]
after0/search2 card 5: title="קיצור בעל הטורים על שמות" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, קיצור בעל הטורים, תורה" showTopics=true rect=L825 T610 R1163 B722 authorTextRect=L1045 T647 R1149 B663 LibraryRowLinks=2 InkWell=7 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, קיצור מפירוש בעל הטורים על התורה, ובו ביאורים קצרים, רמזים וגימטריאות. נדפס במקראות גדולות.] texts=[קיצור בעל הטורים על שמות, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , קיצור בעל הטורים, , , תורה, , ]
after0/search2 card 6: title="קיצור בעל הטורים על בראשית" author="רבנו יעקב ב"ר אשר" authors=[רבנו יעקב ב"ר אשר] path="תנ״ך, ראשונים, קיצור בעל הטורים, תורה" showTopics=true rect=L474 T610 R811 B722 authorTextRect=L694 T647 R797 B663 LibraryRowLinks=2 InkWell=8 tooltips=[כל ספרי המחבר, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, עבור לקטגוריה, קיצור מפירוש בעל הטורים על התורה, ובו ביאורים קצרים, רמזים וגימטריאות. נדפס במקראות גדולות., אפשרויות נוספות] texts=[קיצור בעל הטורים על בראשית, רבנו יעקב ב"ר אשר, תנ״ך, , , ראשונים, , , קיצור בעל הטורים, , , תורה, , , ]
after0/category card title="טור" path="הלכה, טור" segment="הלכה" pathTextRect=L1120 T444 R1149 B460 segmentRect=L1120 T444 R1149 B460 currentCategoryBefore=ספריית אוצריא
after0/category hover tooltip "עבור לקטגוריה" shown=1
after0/category_click clicked "הלכה" in "טור" -> currentCategory=הלכה searchQuery="" field="" searchResults=null previewBook=null authorFilter=null hint="true"
after0/category_click state: query="" results=null categoryResults=null authorFilter=null currentCategory=הלכה previewBook=null isSearching=false visibleCards=0 searchField=""
pre-shot after_category_click navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_category_click window=1280x800 view=1280x800 dpr=1.0
finished
```
## watch.log
```
```
## Test file
```dart
// Local-only helper for the #4231 screenshots (never committed).
// Drives the real Otzaria Linux app: library grid view, search "טור",
// hover/click the author name and a category in a result card.
// shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_4231_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/focus_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/library/bloc/library_bloc.dart';
import 'package:otzaria/library/bloc/library_event.dart';
import 'package:otzaria/library/bloc/library_state.dart';
import 'package:otzaria/library/view/grid_items.dart';
import 'package:otzaria/library/view/library_browser.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _query = 'טור';

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Never _abort(String why, int code) {
  _note('ABORT: $why');
  File('$_dir/finished.txt').writeAsStringSync('fail');
  exit(code);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<bool> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
  bool throwOnTimeout = true,
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) {
      if (throwOnTimeout) throw StateError('timeout');
      return false;
    }
    await tester.pump(const Duration(milliseconds: 200));
  }
  return true;
}

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס') ||
        (e.widget as RichText).text.toPlainText().toLowerCase().contains(
          'index',
        ))
      (e.widget as RichText).text.toPlainText().trim(),
];

int _progressCount() =>
    find.byType(CircularProgressIndicator).evaluate().length +
    find.byType(LinearProgressIndicator).evaluate().length;

bool _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final heOk = he.values.where((c) => c > 0).length >= 5;
  final enAny = en.values.any((c) => c > 0);
  final busy = _busyTexts();
  final prog = _progressCount();
  final snacks = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(Dialog).evaluate().length;
  _note(
    '$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
    'indexingTexts=$busy progressIndicators=$prog '
    'snackbars=$snacks dialogs=$dialogs',
  );
  return heOk &&
      !enAny &&
      busy.isEmpty &&
      prog == 0 &&
      snacks == 0 &&
      dialogs == 0;
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  var ok = _uiCheck('pre-shot $name');
  final until = DateTime.now().add(const Duration(minutes: 3));
  while (!ok && DateTime.now().isBefore(until)) {
    await _pumpFor(tester, const Duration(seconds: 5));
    ok = _uiCheck('pre-shot $name (waiting)');
  }
  if (!ok) _abort('UI not clean before shot $name', 5);
  final size = await windowManager.getSize();
  final view = tester.view;
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

String _r(Rect? r) => r == null
    ? '-'
    : 'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}';

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

String _plain(Element e) => (e.widget as RichText).text.toPlainText();

List<Element> _richUnder(Element root) => find
    .descendant(of: find.byElementPredicate((x) => x == root), matching: find.byType(RichText))
    .evaluate()
    .toList();

int _countTypeUnder(Element root, String typeName) => find
    .descendant(
      of: find.byElementPredicate((x) => x == root),
      matching: find.byWidgetPredicate(
        (w) => w.runtimeType.toString() == typeName,
      ),
    )
    .evaluate()
    .length;

List<String> _tooltipMsgsUnder(Element root) => [
  for (final e in find
      .descendant(
        of: find.byElementPredicate((x) => x == root),
        matching: find.byType(Tooltip),
      )
      .evaluate())
    (e.widget as Tooltip).message ?? '',
];

List<String> _chipTexts() => [
  for (final e in find.byType(Chip).evaluate())
    for (final t in _richUnder(e)) _plain(t),
];

/// Visible BookGridItem cards (top-to-bottom, right-to-left).
List<Element> _cards() {
  final list = find.byType(BookGridItem).evaluate().where((e) {
    final r = _rectOf(e);
    return r != null && r.top >= 0 && r.bottom <= 800 && r.width > 0;
  }).toList();
  list.sort((a, b) {
    final ra = _rectOf(a)!, rb = _rectOf(b)!;
    final dy = ra.top.compareTo(rb.top);
    return dy != 0 ? dy : rb.left.compareTo(ra.left);
  });
  return list;
}

Book _bookOf(Element card) => (card.widget as BookGridItem).book;

String _pathText(Book b) => (b.categoryPath ?? '').trim().isNotEmpty
    ? b.categoryPath!.trim()
    : b.topics.trim();

/// The RichText under [card] that shows the author name.
Element? _authorEl(Element card) {
  final b = _bookOf(card);
  final a = (b.author ?? '').trim();
  if (a.isEmpty) return null;
  for (final t in _richUnder(card)) {
    final p = _plain(t).trim();
    if (p == a || (p.isNotEmpty && a.startsWith(p))) return t;
  }
  return null;
}

/// RichText under [card] whose text starts the path (first segment).
Element? _pathEl(Element card, String firstSeg) {
  final els = _richUnder(card).where((t) {
    final p = _plain(t).trim();
    return p == firstSeg || p.startsWith('$firstSeg,') || p.startsWith('$firstSeg ');
  }).toList();
  if (els.isEmpty) return null;
  // the path line is the lowest one
  els.sort((a, b) => _rectOf(b)!.top.compareTo(_rectOf(a)!.top));
  return els.first;
}

/// Global rect of the first [n] characters of a RichText.
Rect? _prefixRect(Element textEl, int n) {
  final ro = textEl.renderObject;
  if (ro is! RenderParagraph) return null;
  final boxes = ro.getBoxesForSelection(TextSelection(baseOffset: 0, extentOffset: n));
  if (boxes.isEmpty) return null;
  var r = boxes.first.toRect();
  for (final b in boxes.skip(1)) {
    r = r.expandToInclude(b.toRect());
  }
  return r.shift(ro.localToGlobal(Offset.zero));
}

void _logCards(String label, LibraryState st) {
  final cards = _cards();
  _note(
    '$label state: query="${st.searchQuery}" results=${st.searchResults?.length} '
    'categoryResults=${st.searchCategoryResults?.length} authorFilter=${st.authorFilter} '
    'currentCategory=${st.currentCategory?.title} previewBook=${st.previewBook?.title} '
    'isSearching=${st.isSearching} visibleCards=${cards.length} '
    'searchField="${FocusRepository.current.librarySearchController.text}"',
  );
  for (final (i, c) in cards.take(6).indexed) {
    final b = _bookOf(c);
    final aEl = _authorEl(c);
    _note(
      '$label card ${i + 1}: title="${b.title}" author="${b.author}" authors=${b.authors} '
      'path="${_pathText(b)}" showTopics=${(c.widget as BookGridItem).showTopics} '
      'rect=${_r(_rectOf(c))} authorTextRect=${_r(aEl == null ? null : _rectOf(aEl))} '
      'LibraryRowLinks=${_countTypeUnder(c, 'LibraryRowLinks')} InkWell=${_countTypeUnder(c, 'InkWell')} '
      'tooltips=${_tooltipMsgsUnder(c)} texts=${[for (final t in _richUnder(c)) _plain(t)]}',
    );
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('library grid author/category links (#4231) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}\n${d.stack}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    await Settings.setValue<String>(SettingsRepository.keyLibraryViewMode, 'grid');
    final libPath = await AppPaths.getLibraryPath();
    final idxPath = await AppPaths.getIndexPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note(
      'phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath index=$idxPath',
    );
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    for (var i = 0; i < 10; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    settings.add(const UpdateLibraryViewMode('grid'));
    tabs.add(CloseAllTabs());
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
    await _pumpFor(tester, const Duration(seconds: 3));
    _note(
      'env LANG=${Platform.environment['LANG']} LC_ALL=${Platform.environment['LC_ALL']} '
      'LANGUAGE=${Platform.environment['LANGUAGE']} platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${settings.state.settingsLanguageCode} dark=${settings.state.isDarkMode} '
      'libraryViewMode=${settings.state.libraryViewMode} libraryShowPreview=${settings.state.libraryShowPreview} '
      'autoIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)}',
    );
    _uiCheck('$_phase/startup');
    if (settings.state.libraryViewMode != 'grid') _abort('not grid', 6);

    await _waitUntil(tester, () => find.byType(LibraryBrowser).evaluate().isNotEmpty);
    final lib = tester.element(find.byType(LibraryBrowser).first).read<LibraryBloc>();
    await _waitUntil(tester, () => lib.state.library != null, timeout: const Duration(minutes: 5));
    _note('library loaded: topCategories=${lib.state.library!.subCategories.length} '
        'currentCategory=${lib.state.currentCategory?.title}');
    final controller = FocusRepository.current.librarySearchController;
    final field = find.byWidgetPredicate(
      (w) => w is EditableText && identical(w.controller, controller),
    );

    late final TestGesture mouse;
    Future<void> search(String label) async {
      // focus the field with a real mouse click first (the text input
      // connection must belong to the library search field)
      final fr = _rectOf(field.evaluate().first);
      if (fr != null) {
        await mouse.moveTo(fr.center);
        await mouse.down(fr.center);
        await tester.pump(const Duration(milliseconds: 80));
        await mouse.up();
        await _pumpFor(tester, const Duration(milliseconds: 600));
      }
      _note('$label field rect=${_r(fr)} primaryFocus=${FocusManager.instance.primaryFocus?.debugLabel ?? FocusManager.instance.primaryFocus.runtimeType} '
          'searchFocusHasFocus=${FocusRepository.current.librarySearchFocusNode.hasFocus}');
      if (controller.text.isNotEmpty) {
        await tester.enterText(field.first, '');
        await _pumpFor(tester, const Duration(seconds: 1));
      }
      var ok = false;
      for (var attempt = 1; attempt <= 3 && !ok; attempt++) {
        if (attempt > 1) {
          await tester.enterText(field.first, '');
          await _pumpFor(tester, const Duration(seconds: 1));
        }
        await tester.enterText(field.first, _query);
        await _pumpFor(tester, const Duration(milliseconds: 500));
        ok = await _waitUntil(
          tester,
          () =>
              lib.state.searchQuery == _query &&
              lib.state.searchResults != null &&
              !lib.state.isSearching &&
              _cards().isNotEmpty,
          timeout: const Duration(seconds: 40),
          throwOnTimeout: false,
        );
        _note(
          '$label attempt $attempt ok=$ok field="${controller.text}" fieldFound=${field.evaluate().length} '
          'query="${lib.state.searchQuery}" results=${lib.state.searchResults?.length} '
          'isSearching=${lib.state.isSearching} authorFilter=${lib.state.authorFilter} '
          'cards=${_cards().length} allGridItems=${find.byType(BookGridItem).evaluate().length}',
        );
      }
      if (!ok) _abort('search "$_query" did not show results', 9);
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('$label search field="${controller.text}" fieldFound=${field.evaluate().length}');
    }

    mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: const Offset(5, 5));

    // ---- 1. search
    await search('$_phase/search');
    _logCards('$_phase/search', lib.state);

    // ---- 2. hover the author of the first card that has an author
    final cards = _cards();
    final authorCard = cards.firstWhere((c) => _authorEl(c) != null,
        orElse: () => _abort('no card with an author', 7));
    final authorBook = _bookOf(authorCard);
    final aRect = _rectOf(_authorEl(authorCard)!)!;
    final aPrefix = _prefixRect(_authorEl(authorCard)!, (authorBook.author ?? '').length) ?? aRect;
    final hoverAt = aPrefix.center;
    await mouse.moveTo(hoverAt);
    await _pumpFor(tester, const Duration(seconds: 2));
    final hitPath = <String>[];
    final hit = HitTestResult();
    WidgetsBinding.instance.hitTestInView(hit, hoverAt, tester.view.viewId);
    for (final e in hit.path.take(12)) {
      hitPath.add(e.target.runtimeType.toString());
    }
    _note(
      '$_phase/hover card title="${authorBook.title}" author="${authorBook.author}" '
      'authorTextRect=${_r(aRect)} glyphRect=${_r(aPrefix)} mouseAt=(${hoverAt.dx.round()},${hoverAt.dy.round()}) '
      'tooltip "כל ספרי המחבר" shown=${find.text('כל ספרי המחבר').evaluate().length} '
      'authorTextCount(all)=${find.text(authorBook.author!).evaluate().length} '
      'hitPath=$hitPath',
    );
    {
      final truncated = <String>[];
      var linkTexts = 0;
      for (final links in find.byType(LibraryRowLinks).evaluate()) {
        for (final t in find.descendant(of: find.byWidget(links.widget), matching: find.byType(RichText)).evaluate()) {
          final ro = t.renderObject;
          if (ro is RenderParagraph) {
            linkTexts++;
            if (ro.didExceedMaxLines) truncated.add(ro.text.toPlainText());
          }
        }
      }
      _note('$_phase/link texts=$linkTexts truncated=$truncated');
    }
    await _shot(tester, 'search_grid');
    _note(
      '$_phase/hover after-shot tooltip "כל ספרי המחבר" shown=${find.text('כל ספרי המחבר').evaluate().length}',
    );

    // ---- 3. click the author
    await mouse.down(hoverAt);
    await tester.pump(const Duration(milliseconds: 80));
    await mouse.up();
    await _pumpFor(tester, const Duration(seconds: 2));
    await _waitUntil(tester, () => !lib.state.isSearching, timeout: const Duration(minutes: 1));
    // move the mouse away so no tooltip covers the result
    await mouse.moveTo(const Offset(640, 790));
    await _pumpFor(tester, const Duration(seconds: 3));
    final chips = _chipTexts();
    _note(
      '$_phase/author_click clicked author="${authorBook.author}" of "${authorBook.title}" -> '
      'authorFilter=${lib.state.authorFilter} searchResults=${lib.state.searchResults?.length} '
      'previewBook=${lib.state.previewBook?.title} currentCategory=${lib.state.currentCategory?.title} '
      'searchQuery="${lib.state.searchQuery}" field="${controller.text}" '
      'chips=$chips chip"מחבר:"=${chips.any((t) => t.startsWith('מחבר:'))}',
    );
    _logCards('$_phase/author_click', lib.state);
    await _shot(tester, 'after_author_click');

    // ---- 4. back to the search, click the first path segment
    if (lib.state.authorFilter != null) {
      lib.add(const ShowAuthorBooks(null));
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    await search('$_phase/search2');
    _logCards('$_phase/search2', lib.state);
    Element? pCard;
    String? seg;
    for (final want in ['הלכה', null]) {
      for (final c in _cards()) {
        final p = _pathText(_bookOf(c));
        if (p.isEmpty) continue;
        final first = p.split(',').first.trim();
        if (want != null && first != want) continue;
        if (_pathEl(c, first) == null) continue;
        pCard = c;
        seg = first;
        break;
      }
      if (pCard != null) break;
    }
    if (pCard == null) _abort('no card with a path', 7);
    final pBook = _bookOf(pCard);
    final pEl = _pathEl(pCard, seg!)!;
    final segRect = _prefixRect(pEl, seg.length) ?? _rectOf(pEl)!;
    final catBefore = lib.state.currentCategory?.title;
    _note(
      '$_phase/category card title="${pBook.title}" path="${_pathText(pBook)}" segment="$seg" '
      'pathTextRect=${_r(_rectOf(pEl))} segmentRect=${_r(segRect)} currentCategoryBefore=$catBefore',
    );
    await mouse.moveTo(segRect.center);
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('$_phase/category hover tooltip "עבור לקטגוריה" shown=${find.text('עבור לקטגוריה').evaluate().length}');
    await mouse.down(segRect.center);
    await tester.pump(const Duration(milliseconds: 80));
    await mouse.up();
    await _pumpFor(tester, const Duration(seconds: 2));
    await _waitUntil(tester, () => !lib.state.isSearching, timeout: const Duration(minutes: 1));
    await mouse.moveTo(const Offset(640, 790));
    await _pumpFor(tester, const Duration(seconds: 3));
    _note(
      '$_phase/category_click clicked "$seg" in "${pBook.title}" -> currentCategory=${lib.state.currentCategory?.title} '
      'searchQuery="${lib.state.searchQuery}" field="${controller.text}" searchResults=${lib.state.searchResults?.length} '
      'previewBook=${lib.state.previewBook?.title} authorFilter=${lib.state.authorFilter} '
      'hint="${(find.byWidgetPredicate((w) => w is EditableText && identical(w.controller, controller)).evaluate().isNotEmpty)}"',
    );
    _logCards('$_phase/category_click', lib.state);
    await _shot(tester, 'after_category_click');

    await mouse.removePointer();
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
