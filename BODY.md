# hang8498 (#8498): תקיעה של 11 ש' בגשר הנגישות — האם תיקון #8100 מכסה את המסלול?

סקאוט, בלי קוד. כל מה שכתוב כאן נבדק בקוד המקור של המנוע (palmoni5/flutter, fork ציבורי) ובקוד של upstream/dev. לא נמדד זמן.

## איזה מנוע
- ‏8652a42a3 (23.12, #8100) מצמיד ב-.github/otzaria-engine/releases.json את otzaria-3.50.1-native.2, ‏sourceCommit = 6d5933cd65030228e234b9cae389bf6c4eaf071e. לפניו native.1, ‏sourceCommit = eebeb072a742554c4ebce4ae09158455578afa7b.
- השוויתי את שני ה-commits. native.2 הוסיף ארבעה patches:
  - 080 Return null for a stale accessibility child index
  - 090 Skip children without a platform node delegate in the Windows hit test
  - 100 Drop delegates of nodes destroyed by a rejected accessibility update
  - 110 Share accessibility text lengths while text ranges leave a deleted subtree
- patch 020 (‏"Cache accessibility text lengths and avoid repeated UTF-16 conversion") היה כבר ב-native.1.

## המסלול בדוח
`AccessibilityBridgeWindows::OnAccessibilityEvent → DispatchWinAccessibilityEvent → AXPlatformNodeWin::NotifyAccessibilityEvent → AXPlatformNodeBase::UpdateComputedHypertext → AXPlatformNodeDelegateBase::GetInnerText → AXNodeData::GetString16Attribute → fml::Utf8ToUtf16`

בקוד של 6d5933cd6:
- `shell/platform/windows/accessibility_bridge_windows.cc`: האירועים VALUE_CHANGED, ‏CHECKED_STATE_CHANGED ו-SELECTED_CHANGED נשלחים כולם כ-`ax::mojom::Event::kValueChanged`.
- `third_party/accessibility/ax/platform/ax_platform_node_win.cc` (בערך שורה 590): על kValueChanged, לצומת שאינו web content, קוראים ל-`UpdateComputedHypertext()`.
- `ax_platform_node_base.cc:1312`: אם הצומת leaf, נקרא `GetInnerText()`. ‏`AXNode::IsLeaf` (ax_node.cc:1088): אין ילדים לא-מוסתרים, או שדה טקסט פשוט, או טקסט.
- `ax_platform_node_delegate_base.cc:36`: ‏`GetString16Attribute(kValue)` היא המרה מלאה של ה-value. אם ה-value ריק ויש leaf, נעשית המרה מלאה שנייה של ה-name (‏label).
- `ax_node_data.cc:354`: ‏`base::UTF8ToUTF16` ← `fml::Utf8ToUtf16`.
- `fml/string_conversion.cc`: כל קריאה בונה `std::wstring_convert<std::codecvt_utf8_utf16<char16_t>>` חדש. זו בניית ה-locale שבערימה.

כלומר בכל אירוע kValueChanged על leaf יש המרה אחת או שתיים של כל הטקסט של הצומת, ובכל המרה נבנה locale. ‏NotifyWinEvent נקרא אחרי זה.

## (ב) התיקון לא מכסה
- patches 020 ו-110 משנים רק את `AXNodePosition::MaxTextOffset` (מטמון `ScopedAXPositionTextLengthCache` ו-`base::UTF16LengthOfUTF8` במקום המרה), ואת עטיפת לולאות ההתראה ב-`AXTree::Unserialize` במטמון הזה. אלה המסלולים של #8100 (‏OnSubtreeWillBeDeleted / OnNodeDeleted דרך טווחי טקסט).
- 080/090/100 הם בדיקות null ומחיקת delegates, בלי קשר להמרות.
- `GetInnerText`, ‏`UpdateComputedHypertext`, ‏`GetString16Attribute` ו-`fml::Utf8ToUtf16` לא השתנו ב-native.2 (‏`git diff eebeb072a 6d5933cd6` לא נוגע בהם, וגם 020 לא).

## מה יידרש במנוע (לא עשיתי, רק עם הרכז)
- הקטן ביותר: `fml::Utf8ToUtf16` / `Utf16ToUtf8` בלי `wstring_convert`, כלומר מפענח UTF-8 ידני (כ-30 שורות + בדיקה) בקובץ אחד. זה מוריד את בניית ה-locale מכל ההמרות במנוע, גם במסלולי #8100. כמות ההמרות לא משתנה: 1–2 המרות לכל צומת leaf שקיבל אירוע.
- אפשרות נוספת: לחשב את ה-hypertext של leaf רק כשלקוח מבקש IAccessibleText (‏lazy), לא בכל אירוע. זה שינוי גדול יותר ב-third_party/accessibility, וקשה יותר לשמור עליו מעל upstream.
- מה שלא ידוע: כמה אירועים וכמה טקסט היו בעדכון. בלי זה אי אפשר לדעת אם רק בניית ה-locale אשמה (הרבה אירועים קטנים) או שזה צומת אחד עם טקסט ענק (ואז רק lazy יעזור).

## הטריאז' האוטומטי
"ה-commit נמצא ב-dev ולא בגרסת המדווח" לא מוכח. ‏pubspec.yaml ב-upstream/dev הוא עדיין `version: 0.9.98+99803` (השינוי האחרון 6be9c0acd, 2.11.2026), והבנייה `-dirty`. גם בנייה מקומית של dev מאחרי 23.12, עם native.2, מדווחת "0.9.98+99803". את המנוע אפשר לזהות רק לפי ה-hash של flutter_windows.dll בדוח (‏NEEDS REPORT ב-VERDICT). ממילא, לפי הקוד, native.2 לא היה מונע את המסלול הזה.

## PR #8480 (עדיין לא ב-dev)
לא מדדתי את התרחיש הזה, ואין ראיה שהוא קשור. מה שבדקתי בקוד:
- #8480 מבטל בנייה מחדש של כל הספרים הפתוחים כשנפתח או נסגר Route (דיאלוג). המחבר וה-QA ספרו 3,984 / 3,954 elements בארבעה טאבים.
- עדכון הספרייה ברקע (`library_update_bloc.dart`, שלבי PatchApplier) לא פותח דיאלוג. הדיאלוג היחיד בתהליך הוא "שינויים בספרייה" (`library_changes_dialog.dart`, ‏`showDialogUntilTornDown`), והוא נפתח רק בסוף. לפי הטריאז' העדכון עוד רץ בזמן התקיעה.
- לכן אין לי בסיס לומר ש-#8480 מקטין את עדכון הסמנטיקה כאן. מה שעוד מקטין גודל של עדכון יחיד בצד האפליקציה עוזר רק אם יש בו פחות אירועי value/selected/checked על leaf עם הרבה טקסט, ואת זה צריך לראות בדוח.
