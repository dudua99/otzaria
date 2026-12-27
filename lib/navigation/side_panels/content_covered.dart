import 'package:flutter/widgets.dart';
import 'package:otzaria/navigation/side_panels/side_panels_controller.dart';
import 'package:otzaria/navigation/title_bar_flyout/title_bar_flyout_controller.dart';

/// האם משהו פתוח מעל הספר: דיאלוג, חלונית מסרגל הניווט או תפריט כותרת צף.
/// מיקוד יזום של תוכן הספר היה חוטף ממנו את המקלדת. החלונית והתפריט אינם
/// Route, ולכן בדיקת `isCurrent` לבדה אינה רואה אותם.
///
/// [route]: ה-route שהמסך כבר מחזיק. ModalRoute.of רושם את [context] לכל
/// שינוי ב-route, וכך כל דיאלוג בונה אותו מחדש בפתיחה ובסגירה.
bool isContentCovered(BuildContext context, {ModalRoute<Object?>? route}) {
  if ((route ?? ModalRoute.of(context))?.isCurrent == false) return true;
  if (SidePanelsController.of(context).isOpen) return true;
  final flyouts = TitleBarFlyoutController.of(context);
  return flyouts.flyout != null && !flyouts.isDocked;
}
