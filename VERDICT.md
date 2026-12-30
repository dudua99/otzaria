NOT READY
ALREADY FIXED: 8652a42a3 PR #8111 (מנוע palmoni5/flutter otzaria-3.50.1-native.2, טלאי 100 = flutter#198221). אין שינוי קוד באוצריא.
הסיבה, מוכחת בבדיקה ולא בניחוש: ב-3.47.7 הרגיל, כשעדכון סמנטיקה נדחה על ידי ui::AXTree אחרי שכבר מחק צמתים, OnNodeDeleted לא נשלח, והגשר (AccessibilityBridge) משאיר את ה-FlutterPlatformNodeDelegate עם ax_node_ שמצביע לזיכרון משוחרר. ה-delegate חי, לכן COM_OBJECT_VALIDATE ב-get_accName עובר, ו-GetName קורא את נתוני הצומת המשוחרר (memcpy ממקור 0x13 בדוח).
פענוח הכתובות מול ה-PDB של 3.47.7 (GUID 1BB4BE3D46A54495B92D87B986E47D30, תואם לדוח): +0xfa6146 memcpy, +0x8f88f5 ax_platform_node_delegate_base.cc:269 GetName, +0x8f5752 ax_platform_node_base.cc:129, +0x92e8df ax_platform_node_win.cc:1021 get_accName.
בדיקה (קוד המנוע עצמו, הגשר + ספריית ax, נבנה על לינוקס עם ASan ו-NDEBUG כמו שחרור):
- t1: עדכון שנדחה (ילד שלא נשלח), ואז GetName על ה-delegate שנשאר. 3.47.7: heap-use-after-free בדיוק ב-ax_platform_node_delegate_base.cc:269. native.2: ה-delegate הוסר (expired), כלומר AXPlatformNodeWin::Destroy -> delegate_=nullptr -> get_accName מחזיר E_FAIL.
- fuzz: עצים ועדכונים אקראיים (הוספה, הסרה, העברה, עטיפה, עדכון חסר), 12,300 commits לכל seed. native.2: 0 delegates תלויים ב-5 seeds. 3.47.7: 6,680. native.2 בלי טלאי 100 (patch -R): 8,280 ו-8,086, ו-t1 קורס שוב ב-269. כלומר טלאי 100 הוא שסוגר.
- מסלול reparent בתוך עדכון אחד (OnNodeReparented ריק בגשר): לא נגיש ב-native.2, כי CreateRemoveReparentedNodesUpdate מנתק קודם כל צומת שעובר הורה; ה-fuzz מאשר (0).
התקיעה של 321 שניות באותו דוח (sample 3) פוענחה: CommitUpdates -> AXTree::Unserialize -> NotifySubtreeWillBeReparentedOrDeleted -> TextRangeEndpoints::OnSubtreeWillBeDeleted -> AdjustEndpointForSubtreeDeletion -> CreateAncestorPosition -> CreateParentPosition -> AXNodePosition::MaxTextOffset (שורות 271/278: המרת השם ל-UTF-16 וסכימת הילדים) -> Utf8ToUtf16. זה המסלול של #8100, מכוסה בטלאים 020 (אורך בלי המרה) ו-110 (מטמון אורכים סביב סבב ההודעות הזה). לא הרצתי מדידת זמן לתקיעה (הקוד של ספק הטווחים הוא Windows בלבד); הכיסוי מוכח מהשוואת הקוד בלבד.
מה יפריך: דוח קריסה עם אותה מחסנית מגרסה שכוללת את 8652a42a3. אז צריך מה-minidump: האם ה-AXPlatformNodeWin שה-this שלו ב-get_accName עדיין רשום ב-g_unique_id_map, ומה ax_node_ של ה-delegate (שדה ב-FlutterPlatformNodeDelegate) מול tree_->GetFromId(id).
בדיקת אוטומציה/קורא מסך אצל המדווח: כנראה פעיל (גם התקיעה וגם הקריסה בקוד הנגישות), אבל זה לא נדרש להחלטה.
Harness: wip/fix-crash8463 (NOTES.md, t1.cc, tf.cc, buildr.sh). לא נדחף שום דבר למנוע.
הצעה למתאם: לסגור את #8463 עם הטקסט ב-BODY.md (סעיף "טקסט לסגירה").
