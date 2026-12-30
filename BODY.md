## #8463: קריסה ב-get_accName (flutter_windows.dll+0xfa6146) — כבר תוקן ב-dev

### מה קרה
לקוח נגישות של Windows (UIA/MSAA, למשל קורא מסך או כלי אוטומציה) ביקש את שם הצומת (`get_accName`). המנוע קרא את השם מצומת עץ נגישות שכבר שוחרר, והעתקת המחרוזת (`memcpy` ממקור 0x13) קרסה.

פענוח הכתובות מול ה-PDB הרשמי של Flutter 3.47.7 (GUID תואם לדוח):

| כתובת | פונקציה |
|---|---|
| +0xfa6146 | memcpy |
| +0x8f88f5 | `AXPlatformNodeDelegateBase::GetName` (ax_platform_node_delegate_base.cc:269) |
| +0x8f5752 | `AXPlatformNodeBase::GetNameAsString16` (ax_platform_node_base.cc:129) |
| +0x92e8df | `AXPlatformNodeWin::get_accName` (ax_platform_node_win.cc:1021) |

### הסיבה
ב-3.47.7 הרגיל: כש-`ui::AXTree` דוחה עדכון סמנטיקה אחרי שכבר מחק צמתים, הוא לא שולח `OnNodeDeleted`. `AccessibilityBridge` משאיר את ה-delegate של הצומת שנמחק, ושדה `ax_node_` שלו מצביע לזיכרון משוחרר. ה-delegate עדיין חי, ולכן הבדיקה `COM_OBJECT_VALIDATE` ב-`get_accName` עוברת, ו-`GetName` קורא את הנתונים של הצומת המשוחרר.

### התיקון שכבר נמצא ב-dev
8652a42a3 (PR #8111, 23.12) החליף את מנוע ה-Windows ל-`palmoni5/flutter otzaria-3.50.1-native.2`. טלאי 100 (flutter#198221, `RemoveDelegatesOfDestroyedNodes`) מוחק אחרי עדכון שנדחה כל delegate שהצומת שלו כבר לא בעץ. ה-destructor שלו קורא ל-`AXPlatformNodeWin::Destroy`, ושם `delegate_ = nullptr`. כך `get_accName` מחזיר `E_FAIL` ולא קורס.

### בדיקות
קוד המנוע עצמו (`AccessibilityBridge` + ספריית ax) נבנה על לינוקס עם ASan ו-`NDEBUG` כמו בבניית שחרור, משני הצדדים: tag 3.47.7 של flutter/flutter, ו-palmoni5/flutter 6d5933c (ה-sourceCommit של native.2).
- **עדכון שנדחה ואז `GetName`:** ב-3.47.7 יוצא `heap-use-after-free` בדיוק ב-ax_platform_node_delegate_base.cc:269, אותה שורה כמו בדוח. ב-native.2 ה-delegate כבר הוסר (expired).
- **עצים ועדכונים אקראיים:** 12,300 commits לכל seed. ב-native.2 נמצאו 0 delegates שמצביעים לצומת משוחרר (5 seeds). ב-3.47.7 נמצאו 6,680. ב-native.2 בלי טלאי 100 נמצאו 8,280, והקריסה ב-269 חוזרת.
- **reparent בעדכון אחד** (`OnNodeReparented` ריק בגשר): ב-native.2 זה לא קורה, כי הגשר מנתק קודם כל צומת שעובר להורה אחר. ה-fuzz מאשר: 0.

<!-- SUITE -->

### התקיעה של 321 שניות באותו דוח
גם היא בקוד הנגישות: `CommitUpdates` → `AXTree::Unserialize` → `OnSubtreeWillBeDeleted` של טווחי טקסט (`ax_platform_node_textrangeprovider_win.cc:1621/1669`) → `CreateAncestorPosition` → `AXNodePosition::MaxTextOffset` (המרת השם ל-UTF-16 וסכימה רקורסיבית) → `Utf8ToUtf16`. זה המסלול של #8100, והוא מכוסה באותו מנוע: טלאי 020 מודד אורך בלי המרה, וטלאי 110 שומר מטמון אורכים לאורך סבב ההודעות. את זה הוכחתי מהשוואת הקוד בלבד, בלי מדידת זמן.

### טקסט לסגירה
> הקריסה הייתה בגרסה 0.9.98.3 (מנוע Flutter 3.47.7 הרגיל): אחרי עדכון נגישות שנדחה, נשאר אובייקט שמצביע לצומת שנמחק, וקורא מסך או כלי אוטומציה שביקש את שמו גרם לקריסה. ב-dev זה תוקן בהחלפת המנוע (#8111, טלאי flutter#198221). בדקתי את קוד המנוע: בגרסה הישנה הקריאה קורסת באותה שורה כמו בדוח, ובמנוע החדש היא מחזירה שגיאה רגילה. אם הקריסה תחזור בגרסה חדשה יותר, נא לפתוח דוח חדש.

Fixes #8463
