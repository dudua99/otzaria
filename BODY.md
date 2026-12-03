<!-- NOT READY — אין PR לאפליקציה. ראו VERDICT.md -->
הטולטיפ של הכרטיסיות בצד נחתך מעל תוסף רק כשה-WebView ב-Windows רץ במצב הנסיגה HWND: `_coveringRects` בפורק `Otzaria/flutter_inappwebview` (`custom_platform_view.dart`) מדלג על `RenderIgnorePointer`, והטולטיפ של Flutter עטוף ב-`IgnorePointer`, לכן חלון ה-HWND אינו נחתך סביבו. התיקון שייך לפורק (קומיט המקור 28e0b0f79), אחרי אישור מהדוח שהמדווח אכן במצב HWND.

Refs #6613
