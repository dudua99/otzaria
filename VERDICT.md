READY
מצאתי בדיוק איפה הפוקוס נגנב: text_book_screen.dart, ה-callback שאחרי build ב-TextBookViewerBloc, בשורה `_bookContentFocusNode.requestFocus()`.
השרשרת: reportExternalLine → TextBookBloc פולט visibleIndices → build → requestFocus. ה-View של Flutter אינו ממוקד (המקלדת אצל WebView2), ולכן הבקשה הופכת ל-requestViewFocusChange, כלומר SetFocus נייטיבי.
הבדיקה החדשה מאשרת את זה: על dev נרשם ViewFocusEvent focused ב-tester.platformDispatcher.testFocusEvents, ועם התיקון לא נרשם כלום.
שורש: 9576bfe12 (הטמעת קורא של תוסף בכרטיסיית ספר) לא החריג את ה-WebView מהמיקוד האוטומטי של c5fa71e90.
התיקון: שורת דילוג אחת כש-PluginTextReaderRegistry.usesPlugin(tab). העברת המקלדת לתוסף נשארת אצל PluginTabPage. אין הגדרה חדשה.
ענף: fix/plugin-reader-focus-6658, ראש d99e78a5ae7534c11c5869333db33fc3b4c136c2 (שני קומיטים: בדיקה, ואחריה תיקון).
כותרת PR: תיקון issue #6658 — דיווח מיקום מקורא טקסט של תוסף לא גונב את המקלדת מה-WebView
בדיקות: ענף 2588 עברו / 6 דולגו / 1 נכשלה. בסיס 2587 / 6 / 1. הכישלון זהה בשניהם וקודם לשינוי (plugin_bridge_adapter_test, כתיבת קובץ, ריצה כ-root).
analyze ו-format נקיים. ui_lint בלי הפרות חדשות.
קונפליקטים: נבדקו 85 PRs פתוחים. 10 נוגעים בקבצים האלה, ואף אחד מהם לא מקבל קונפליקט חדש (3036 נשאר עם אותם 3 קונפליקטים ב-text_book_screen כמו על dev).
ה-issue פתוח, ואין PR אחר שמטפל בו.
שינוי ויזואלי: אין, ולכן אין צילומים.
מגבלה: הבדיקה מדמה את הצד הנייטיבי באירוע unfocused על ה-View. כדאי לאמת ידנית ב-Windows עם תוסף קורא: Ctrl+חץ פעמיים ברצף ממשיך לעבוד בלי קליק.
