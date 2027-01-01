READY
ענף: refactor/split38 @ be0b4ff47a (3 commits של העברה בלבד מעל upstream/dev ‏23f98fdfd, commit לכל קובץ חדש, וכל אחד עובר analyze בפני עצמו). אין PR.
קבצים: search_navigation_tree.dart ‏970->714 (‏part search_navigation_tree_rows.dart ‏259). ‏full_text_settings_widgets.dart ‏1024->728 (‏word_order_checkbox.dart ‏96, קובץ רגיל; ‏part fuzzy_distance.dart ‏217). פירוט ב-TABLE.tsv.
למה אלה: אחרי split37 אלה שני הקבצים הארוכים ביותר ב-lib שאין עליהם PR פתוח (73) ואין עליהם ענף שלנו שלא מוזג מאז 27.12. ‏split36 דילג על full_text_settings_widgets בגלל רשומות ב-baseline: כל הקוד שיש לו רשומה (‏_ScopeAndMatchMenu, ‏SearchTermsDisplay, ‏OrderOfResults, ‏GroupingOfResults, ‏ExternalResultsPositionControl) נשאר בקובץ הישן. עבר רק קוד בלי רשומות.
השאר לא פוצל: fluent_icon_resolver.dart נוצר אוטומטית. ‏plugin_webview_host.dart ‏(1087) הוא mixin אחד. ‏adaptive_side_pane.dart ‏(992) הוא ווידג'ט אחד. ‏calendar_location.dart ‏(960) הוא טבלת נתונים קבועה אחת (קואורדינטות של ערים). כל השאר מתחת ל-900 שורות. אחרי הענף הזה לא נשאר ב-lib קובץ חופשי מעל 900 שורות שכדאי לפצל.
part: ‏search_navigation_tree_rows משתמש במחלקות הפרטיות של העץ (‏_FlatRow, ‏_FacetPathIndex ועוד), ו-fuzzy_distance משתמש ב-_ScopeAndMatchMenu הפרטי. בלי part היה צריך לשנות שמות.
שינויי שמות: אין. ‏export show WordOrderCheckbox בקובץ הישן. אף קורא לא השתנה.
docs: בקובץ docs/search_documentation.md הנתיב של FuzzyDistance עודכן ל-fuzzy_distance.dart (שורה אחת).
הוכחה 1, split_check: ‏MISSING code 0, ‏ADDED code 0. ‏17 שורות import/export/part (10 ייבואים של הקובץ החדש word_order_checkbox, וכולם היו בקובץ המקורי). ‏NAMES 21->21, ‏gone [] new []. ‏RUNS: כל קובץ חדש הוא בלוק אחד.
הוכחה 2: מספר ההפניות ב-lib/test/integration_test/tool זהה לפני ואחרי: ‏_SearchTreeCatalogue 5, ‏_CategoryProjection 5, ‏_FilterEntry 10, ‏_FilteredBook 4, ‏SearchTreeExtraCategory 12, ‏SearchTreeExtraBook 7, ‏_FlatRowKind 12, ‏_FlatRow 21, ‏_FacetPathIndex 15, ‏WordOrderCheckbox 3, ‏FuzzyDistance 8, ‏_FuzzyDistanceState 2, ‏_ScopeAndMatchMenu 4. אף בדיקה לא קוראת את הקבצים כטקסט.
הוכחה 3: ‏flutter analyze על כל הפרויקט נקי, ‏dart format נקי (שורת ה-export נשברה לשתיים על ידי dart format), ‏ui_lint 0 חדשות, ‏baseline.json לא השתנה.
הוכחה 4: ‏CI של ה-fork: הענף 53070289170 ו-dev 53070291365 (‏tmp/split36-dev קודם ב-fast-forward ל-23f98fdfd). שניהם 18/18 success. מקומית, 26 קבצי הבדיקה שמייבאים את הקבצים: ‏dev ‏+892, והענף ‏+892, הכל עובר.
הוכחה 5: ‏flutter build linux --debug הצליח. האפליקציה עלתה תחת Xvfb ‏(he_IL) ל-70 שניות בלי FLUTTER ERROR. אין ספרייה במכונה, ולכן מסך החיפוש לא נפתח מתוך האפליקציה. הבדיקות שמכסות אותו: search_navigation_tree_*, ‏fuzzy_distance_range_test, ‏tantivy_full_text_search_top_bar_test ועוד.
הוכחה 6: אין ייבוא חדש בנתיב של main.dart. הקבצים החדשים מיובאים רק דרך הקבצים הישנים.
התנגשויות: merge-tree מול 73 PRים פתוחים ומול 155 ענפים שלנו שלא מוזגו מאז 27.12: ‏0 חדשות. מול dev העדכני 23f98fdfd: נקי. (הענפים עם בסיס ישן fix/maharsha-tosafot-base-8393 ו-perf/reader-dialog-rebuild-on-8306 נוגעים במאות קבצים, ולא התחשבתי בהם.)
ענף זמני: tmp/split36-dev (עכשיו = dev 23f98fdfd) עדיין צריך מחיקה ידנית.
