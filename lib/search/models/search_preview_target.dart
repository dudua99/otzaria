import 'package:flutter/services.dart';
import 'package:otzaria/models/books.dart';

/// תוצאת חיפוש שנבחרה לתצוגה מקדימה — הספר שפוענח מהאינדקס יחד עם נתוני
/// המיקום, כדי שלחיצה כפולה/פתיחה מהחלונית תעבור באותו מסלול ניתוב של
/// לחיצה על תוצאה.
class SearchPreviewTarget {
  final Book book;
  final String title;
  final String reference;
  final int segment;
  final bool isPdf;
  final String filePath;

  /// ממדי החיפוש שבהם התוצאה נמצאה; משמשים להוכחת התאמה לפני טעינת כל העמודים.
  final List<String> matchedDimensionFacets;

  /// פתיחה בעיון עבור תוצאה שאינה מהמנוע המובנה (מקור חיצוני של תוסף):
  /// המסלול הרגיל מאמת את הנתיב מול האינדקס, ושם אין רשומה כזו.
  final VoidCallback? openInReader;

  /// הביטוי נמשך מסוף השורה אל השורה הבאה — גם היא שורת תוצאה.
  final bool continuesToNextLine;

  const SearchPreviewTarget({
    required this.book,
    required this.title,
    required this.reference,
    required this.segment,
    required this.isPdf,
    required this.filePath,
    this.matchedDimensionFacets = const [],
    this.openInReader,
    this.continuesToNextLine = false,
  });

  /// זהות תוצאה: המפתח היציב של האינדקס + המקטע. משמשת ל"לחיצה חוזרת על
  /// אותה תוצאה סוגרת את התצוגה המקדימה".
  bool matchesResult({
    required String filePath,
    required int segment,
    required bool isPdf,
  }) =>
      this.filePath == filePath &&
      this.segment == segment &&
      this.isPdf == isPdf;
}

/// האם לחיצה ראשונה על התוצאה ממתינה ללחיצה שנייה, כמו מזהה לחיצה כפולה.
/// היא פועלת מיד רק כשהחלונית כבר פתוחה ([shown]) על תוצאה אחרת ובלי מקש
/// עזר: חלונית סגורה תיפתח ותזיז את הרשימה מתחת ללחיצה השנייה, ולחיצה על
/// התוצאה המוצגת סוגרת את החלונית.
bool previewClickWaits(
  SearchPreviewTarget? shown, {
  required String filePath,
  required int segment,
  required bool isPdf,
}) {
  final keyboard = HardwareKeyboard.instance;
  return shown == null ||
      shown.matchesResult(filePath: filePath, segment: segment, isPdf: isPdf) ||
      keyboard.isControlPressed ||
      keyboard.isShiftPressed ||
      keyboard.isAltPressed ||
      keyboard.isMetaPressed;
}
