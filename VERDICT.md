NOT READY
NEEDS REPORT: בדוח 9688b70e-39f2-4f72-ad5e-485ac4e8353c — בלוק "Library Download Error" ב-errors (URL מלא של ההורדה, שלב: קטלוג/ZIP/מראה), issuer/subject של שרשרת התעודה שהוצגה, ושורות "NetFree CA asset" אם קבצי ה-CA נכשלו בטעינה; וכן ספק/סינון (NetFree / רימון / אתרוג / אנטי-וירוס עם HTTPS-inspection).
הסיבה: CERTIFICATE_VERIFY_FAILED הוא סימפטום תלוי סביבה. ב-upstream/dev (9f63ecafc) כבר נטענים שלושת bundles של NetFree (lib/core/netfree_certificates.dart) לפני ההורדה, כך שתיקון CA נוסף ללא ה-issuer האמיתי יהיה ניחוש — אסור לפי כלל NO GUESSING.
לא נמצא קומיט ב-upstream/dev שמזכיר #6364; לא נוצר ענף תיקון.
