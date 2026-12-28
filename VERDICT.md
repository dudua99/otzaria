NOT READY
MAINTAINER DECISION: להציג ידיות אחרי בחירה בגרירת עט / הקשה כפולה+גרירה באצבע ב-Windows דורש שכבת ידיות משלנו (Flutter מציג ידיות רק דרך _showHandles הפרטי) — לא שינוי קטן; וגם לא ידוע באיזה התקן המדווח משתמש.

נבדק על dev 68c5cad04 (Flutter 3.50.1), AppSelectionArea ב-Windows, מטריצה מלאה (wip/fix-8353 @ 2ec62bb7c, test/widgets/selection_handles_matrix_8353_test.dart):
- אצבע לחיצה ארוכה: נבחרת מילה + 2 ידיות (עובד, #7687).
- אצבע גרירה: לא בוחרת (גלילה/כלום) — לא שונה, כמו שביקשו.
- אצבע הקשה כפולה + גרירה: נבחר טווח, 0 ידיות.
- עט גרירה (PenSelectionGestures): נבחר טווח, 0 ידיות.
- עט לחיצה ארוכה: לא בוחרת בכלל — פותחת תפריט הקשר במכוון (context_menu_region.dart:624-630, selectText רק לאצבע; ב-Windows החזקת עט = לחיצה ימנית).
- עכבר (גרירה/הקשה כפולה/ארוכה): 0 ידיות, כמצופה. לוח מגע (trackpad) ב-Flutter מגיע כ-mouse/pan-zoom, אין בחירה בלחיצה ארוכה.

שורש: ב-SelectableRegion של Flutter ב-Windows הידיות מוצגות רק בלחיצה ארוכה (_handleTouchLongPressStart) ובלחיצה ימנית על בחירה. בהקשה כפולה, בגרירה ובסיום גרירה הענף של windows כותב במפורש "The selection overlay is not shown on desktop platforms". בחירת עט נעשית ב-PenSelectionGestures דרך dispatchSelectionEvent ישירות, מחוץ לאזור. ל-SelectableRegionState אין API ציבורי להצגת ידיות (רק hideToolbar). לכן להוסיף stylus ל-_isTouch (touch_selection_handles.dart) לבדו לא משנה דבר שנראה למשתמש: אין אף מסלול של עט שקורא ל-_showHandles.

אפשרויות:
1. שכבת ידיות משלנו ב-_DragPreservingSelectableRegionState (SelectionOverlay ציבורי + גרירת ידיות דרך SelectionEdgeUpdateEvent + LayerLink דרך _DeferredSelectable.pushHandleLayers), מופעלת בסוף גרירת עט ובהקשה כפולה(+גרירה) באצבע. הערכה: 120-200 שורות + בדיקות, תלוי בפרטים הפנימיים של Flutter, ועלול להתנגש עם השכבה של האזור עצמו.
2. להשאיר: עט ב-Windows מתנהג כמו עכבר (גם ב-Windows עצמו ה"גריפרים" הם למגע), ולענות למדווח שבאצבע בוחרים בלחיצה ארוכה, ושם יש ידיות.
3. לשאול את המדווח באיזה התקן הוא גורר (אצבע / עט / מסך שהדרייבר שלו מדווח כעכבר — במקרה האחרון kind הוא mouse ואין דרך להבחין).

ענף: אין ענף תיקון (רק wip/fix-8353 עם בדיקת המטריצה, לא ל-PR). אין קונפליקטים, אין הגדרה חדשה.
