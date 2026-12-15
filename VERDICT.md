NOT READY
NEEDS REPORT: דוח חדש באותה חתימה (0xc0000005 flutter_windows.dll+0x4e9568 / app-signature df352ea7…) עם minidump. בתוכו לחפש: (1) מחסנית חוט ה-raster מעל flutter::ContainerLayer::PrerollChildren (container_layer.cc:144), איזה סוג שכבה הוא הבן שנפגע (PlatformViewLayer של WebView? TextureLayer?); (2) האם באותו רגע היה פתוח WebView של תוסף או PDF; (3) רשומות ב-errors.txt בשניות שלפני הקריסה; (4) האם הבנייה כוללת את המנוע המתוקן של אוצריא (הדוח הזה מ-0.9.98+99803, בנייה מ-2.11 שקודמת לו).
הנימוק:
- palmoni5 פענח (29.11) את הכתובת ל-flutter::ContainerLayer::PrerollChildren+0x60 (flow/layers/container_layer.cc:144), מנוע deb2874, ARM64. זו גישה לזיכרון משוחרר בעץ השכבות של המנוע. לדבריו: "אין minidump ואין פריים קורא, וב-errors.txt אין רשומה מזמן הקריסה… כרגע אין מה לתקן. ה-issue נשאר פתוח, ואם יגיע דוח עם minidump באותה חתימה נחזור אליו."
- הקריסה בקוד C++ של מנוע Flutter, ולא בקוד Dart של האפליקציה. אין שלבים לשחזור ואין ראיה למקור (WebView על ARM הוא השערה בלבד, לפי palmoni5). לפי כלל NO GUESSING אין תיקון בלי הדוח.
- הדוח מגרסה 0.9.98, לפני המנוע המתוקן שלנו. ייתכן שהקריסה כבר לא מתרחשת. אי אפשר לאמת את זה כאן (Windows ARM64).
- לא נוצר ענף ואין קוד.
