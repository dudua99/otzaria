import 'package:flutter/foundation.dart';

/// רכיבי ממשק בודדים של תוסף שהמשתמש כיבה במסך ההרשאות (#7673).
///
/// אזור שלם נשלט בהרשאת האזור עצמה ([uiAreas]); כאן נשמר רכיב אחד בתוך
/// אזור מותר. הרישומים מסננים לפי המדיניות, כך שרכיב כבוי אינו מוצג ואינו
/// מופעל — בין שהוצהר במניפסט ובין שנרשם בזמן ריצה — והשינוי חל מיד.
class PluginUiComponentsPolicy extends ChangeNotifier {
  static final PluginUiComponentsPolicy instance = PluginUiComponentsPolicy._();
  PluginUiComponentsPolicy._();

  @visibleForTesting
  PluginUiComponentsPolicy.forTesting();

  /// הרשאות האזורים שתוסף מוסיף אליהם רכיבים, לפי סדר התצוגה.
  static const List<String> uiAreas = [
    'reader.toolbar',
    'reader.context_menu',
    'app.shortcuts',
    'search.dialog',
    'search.field_actions',
  ];

  final Set<(String, String, String)> _blocked = {};

  bool isBlocked(String pluginId, String area, String itemId) =>
      _blocked.contains((pluginId, area, itemId));

  /// מחליף את כל הבחירות השמורות (טעינה מהמסד).
  void replaceAll(
    Iterable<(String pluginId, String area, String itemId)> rows,
  ) {
    final next = rows.toSet();
    if (setEquals(next, _blocked)) return;
    _blocked
      ..clear()
      ..addAll(next);
    notifyListeners();
  }

  void setBlocked(String pluginId, String area, String itemId, bool blocked) {
    final key = (pluginId, area, itemId);
    final changed = blocked ? _blocked.add(key) : _blocked.remove(key);
    if (changed) notifyListeners();
  }
}
