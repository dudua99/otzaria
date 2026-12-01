NOT READY
NEEDS REPORT: בדוח האפליקציה 10dbdcec-b77f-4713-adb0-526c207e436d (errors/diagnostics) לחפש: חריגות או שגיאות מ-page_shape_screen / CommentaryPane / ScrollablePositionedList / ItemScrollController (למשל "ScrollController not attached", RangeError, שגיאות קריאה/טעינת חלונות של מפרש — _ensureWindowLoaded), שגיאות טעינת קישורים של טורי זהב (bookId 3843) או חימום תוכן ברקע סביב רגע העצירה; וגם את הסימן/סעיף ואת רצף הפעולות (בחירת טקסט, גלילה ידנית בטור הט"ז) אם תועדו.
סיבה: התקלה מתרחשת לסירוגין ("אחרי כמה דקות"). המסלול הסטטי של הסנכרון נראה תקין: אינדקס יעדים לכל מפרש, shouldMoveCommentary, בדיקת isAttached. לא נמצא מסלול דטרמיניסטי שמנתק טור אחד בלבד, ולא שוחזר בזמן ריצה. לפי כלל NO GUESSING אין לנחש סיבה.
גם בדיקת yom-chadash (28.11) מציינת שחסרים המיקום והרצף, ושהקישורים במסד v41 קיימים (3,231 קישורי COMMENTARY משו"ע לט"ז).
לא נוצר ענף ולא נדחפו commits. בסיס: upstream/dev 9f63ecafc.
אין PR פתוח על הנושא (נבדק ב-search). הנושא אינו ב-HOLD.
