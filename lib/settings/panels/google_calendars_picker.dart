import 'package:flutter/material.dart';
import 'package:otzaria/settings/dialogs/list_dialog_frame.dart';
import 'package:otzaria/settings/l10n/settings_l10n_exports.dart';
import 'package:otzaria/tools/calendar/repository/google_calendar_repository.dart';
import 'package:otzaria/widgets/dialogs/app_dialog_frame.dart';
import 'package:otzaria/widgets/text/otzaria_search_field.dart';
import 'package:otzaria/widgets/widgets_exports.dart';
import 'package:otzaria/theme/theme_exports.dart';
import 'package:otzaria_icons/otzaria_icons.dart';

/// בחירת לוחות Google מתוך [calendars]; null כשלא נבחר אף לוח.
Future<List<String>?> pickGoogleCalendars(
  BuildContext context,
  List<GoogleCalendarInfo> calendars,
  List<String> selectedIds,
) async {
  final selected = await _showCalendarMultiSelectionDialog<String>(
    context: context,
    title: context.settingsText('בחר לוחות שנה'),
    items: [
      for (final cal in calendars)
        _CalendarMultiSelectionItem<String>(
          label: cal.name,
          value: cal.id,
          subtitle: cal.isPrimary ? context.settingsText('לוח שנה ראשי') : null,
        ),
    ],
    initialSelectedValues: selectedIds,
    searchHint: context.settingsText('חפש לוח שנה...'),
    emptyMessage: context.settingsText('לא נמצאו לוחות שנה'),
  );
  return selected != null && selected.isNotEmpty ? selected : null;
}

Future<List<T>?> _showCalendarMultiSelectionDialog<T>({
  required BuildContext context,
  required String title,
  required List<_CalendarMultiSelectionItem<T>> items,
  List<T> initialSelectedValues = const [],
  String searchHint = 'חיפוש...',
  String? emptyMessage,
}) {
  return showDialogUntilTornDown<List<T>>(
    context: context,
    builder: settingsDialogBuilder(
      context,
      (_) => _CalendarMultiSelectionDialog<T>(
        title: title,
        items: items,
        initialSelectedValues: initialSelectedValues,
        searchHint: searchHint,
        emptyMessage: emptyMessage,
      ),
    ),
  );
}

class _CalendarMultiSelectionDialog<T> extends StatefulWidget {
  final String title;
  final List<_CalendarMultiSelectionItem<T>> items;
  final List<T> initialSelectedValues;
  final String searchHint;
  final String? emptyMessage;

  const _CalendarMultiSelectionDialog({
    required this.title,
    required this.items,
    this.initialSelectedValues = const [],
    this.searchHint = 'חיפוש...',
    this.emptyMessage,
  });

  @override
  State<_CalendarMultiSelectionDialog<T>> createState() =>
      _CalendarMultiSelectionDialogState<T>();
}

class _CalendarMultiSelectionDialogState<T>
    extends State<_CalendarMultiSelectionDialog<T>> {
  late List<_CalendarMultiSelectionItem<T>> filteredItems;
  late Set<T> selectedValues;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredItems = widget.items;
    selectedValues = Set.from(widget.initialSelectedValues);
    _searchController.addListener(_filterItems);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterItems() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        filteredItems = widget.items;
      } else {
        filteredItems = widget.items.where((item) {
          return item.label.toLowerCase().contains(query) ||
              item.searchValue.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppDialogFrame(
      title: widget.title,
      icon: OtzariaIcons.calendar_24_regular,
      size: AppDialogSize.small,
      height: 560,
      actions: [
        ActionButton.neutral(
          text: context.settingsText('ביטול'),
          onPressed: () => Navigator.of(context).pop(),
        ),
        ActionButton.recommended(
          text: context.settingsText('אישור'),
          onPressed: selectedValues.isEmpty
              ? null
              : () => Navigator.of(context).pop(selectedValues.toList()),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          OtzariaSearchField(
            controller: _searchController,
            hintText: widget.searchHint,
            autofocus: true,
          ),
          const SizedBox(height: AppTokens.spaceSM),
          Expanded(
            child: widget.items.isEmpty
                ? OtzariaEmptyState(
                    icon: OtzariaIcons.calendar_24_regular,
                    title:
                        widget.emptyMessage ??
                        context.settingsText('לא נמצאו פריטים'),
                  )
                : filteredItems.isEmpty
                ? OtzariaEmptyState(
                    icon: OtzariaIcons.search_not_found_24_regular,
                    title: context.settingsText('לא נמצאו תוצאות'),
                  )
                : AppCard(
                    child: ListView.separated(
                      itemCount: filteredItems.length,
                      separatorBuilder: (context, _) => Divider(
                        height: 1,
                        color: listDialogRowDivider(context).color,
                      ),
                      itemBuilder: (context, index) {
                        final item = filteredItems[index];
                        final isSelected = selectedValues.contains(item.value);

                        return CheckboxListTile(
                          title: Text(item.label),
                          subtitle: item.subtitle != null
                              ? Text(item.subtitle!)
                              : null,
                          value: isSelected,
                          onChanged: (value) {
                            setState(() {
                              if (value == true) {
                                selectedValues.add(item.value);
                              } else {
                                selectedValues.remove(item.value);
                              }
                            });
                          },
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _CalendarMultiSelectionItem<T> {
  final String label;
  final String searchValue;
  final T value;
  final String? subtitle;

  const _CalendarMultiSelectionItem({
    required this.label,
    required this.value,
    String? searchValue,
    this.subtitle,
  }) : searchValue = searchValue ?? label;
}
