import 'package:flutter/foundation.dart';
import 'package:otzaria/plugins/models/plugin_search_field_action.dart';
import 'package:otzaria/plugins/services/plugin_library_books_registry.dart';
import 'package:otzaria/plugins/services/plugin_ui_components_policy.dart';

/// רישום כפתורי התוספים בשדות החיפוש — מהמניפסט בלבד, בלי מנוע JS.
///
/// מוזן ע"י PluginStartupContributionsService, ולכן מכיל רק תוספים מופעלים
/// שההרשאה `search.field_actions` הוענקה להם.
class PluginSearchFieldActionsRegistry extends ChangeNotifier {
  static final PluginSearchFieldActionsRegistry instance =
      PluginSearchFieldActionsRegistry._();
  PluginSearchFieldActionsRegistry._()
    : _uiPolicy = PluginUiComponentsPolicy.instance {
    _uiPolicy?.addListener(_onPolicyChanged);
  }

  @visibleForTesting
  PluginSearchFieldActionsRegistry.forTesting({this._uiPolicy}) {
    _uiPolicy?.addListener(_onPolicyChanged);
  }

  static const String uiArea = 'search.field_actions';

  /// כפתורים שהמשתמש כיבה אינם מוצגים ואינם נמצאים להפעלה.
  final PluginUiComponentsPolicy? _uiPolicy;

  bool _isBlocked(String pluginId, String actionId) =>
      _uiPolicy?.isBlocked(pluginId, uiArea, actionId) ?? false;

  void _onPolicyChanged() {
    _dropOrphanedSourceFilter();
    notifyListeners();
  }

  @override
  void dispose() {
    _uiPolicy?.removeListener(_onPolicyChanged);
    super.dispose();
  }

  /// מגבלה על מספר הכפתורים בשדה אחד, מכל התוספים יחד — כדי שהשדה לא
  /// יידחק לטובת כפתורים.
  static const int maxActionsPerField = 3;

  final Map<String, List<PluginSearchFieldAction>> _actions = {};

  void registerPayload(String pluginId, Map<String, dynamic> payload) {
    final action = PluginSearchFieldAction.fromPayload(payload);
    final actions = _actions.putIfAbsent(pluginId, () => []);
    final existing = actions.indexWhere((a) => a.id == action.id);
    if (existing >= 0) {
      actions[existing] = action;
    } else {
      if (actions.length >= PluginSearchFieldAction.maxActionsPerPlugin) {
        throw const PluginSearchFieldActionException(
          'a plugin can register at most 2 search field actions',
        );
      }
      actions.add(action);
    }
    _dropOrphanedSourceFilter();
    notifyListeners();
  }

  void remove(String pluginId, String actionId) {
    final actions = _actions[pluginId];
    if (actions == null) return;
    final before = actions.length;
    actions.removeWhere((action) => action.id == actionId);
    if (actions.isEmpty) _actions.remove(pluginId);
    if (actions.length != before) {
      _dropOrphanedSourceFilter();
      notifyListeners();
    }
  }

  void removeAll(String pluginId) {
    if (_actions.remove(pluginId) != null) {
      _dropOrphanedSourceFilter();
      notifyListeners();
    }
  }

  void _dropOrphanedSourceFilter() {
    final books = PluginLibraryBooksRegistry.instance;
    final owner = books.sourceFilter.value.pluginId;
    if (owner != null &&
        !actionsFor(PluginSearchField.library).any(
          (entry) => entry.$1 == owner && entry.$2.isProviderBooksFilter,
        )) {
      books.resetSourceFilter();
    }
  }

  PluginSearchFieldAction? find(String pluginId, String actionId) {
    if (_isBlocked(pluginId, actionId)) return null;
    for (final action in _actions[pluginId] ?? const []) {
      if (action.id == actionId) return action;
    }
    return null;
  }

  /// הכפתורים שמוצגים ב-[field], לפי סדר הרישום.
  List<(String pluginId, PluginSearchFieldAction action)> actionsFor(
    PluginSearchField field,
  ) {
    final result = <(String, PluginSearchFieldAction)>[];
    for (final entry in _actions.entries) {
      for (final action in entry.value) {
        if (!action.showsIn(field) || _isBlocked(entry.key, action.id)) {
          continue;
        }
        result.add((entry.key, action));
        if (result.length == maxActionsPerField) return result;
      }
    }
    return result;
  }

  bool hasActionsFor(PluginSearchField field) => _actions.entries.any(
    (entry) => entry.value.any(
      (a) => a.showsIn(field) && !_isBlocked(entry.key, a.id),
    ),
  );

  /// הכפתורים של [pluginId] (מזהה → כותרת), כולל כפתורים שהמשתמש כיבה.
  Map<String, String> componentsOf(String pluginId) => {
    for (final action in _actions[pluginId] ?? <PluginSearchFieldAction>[])
      action.id: action.title,
  };
}
