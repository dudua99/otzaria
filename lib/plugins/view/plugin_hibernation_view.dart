import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otzaria/core/messages/plugin_messages.dart';
import 'package:otzaria/core/ui_snack.dart';
import 'package:otzaria/core/windowing/app_window_keys.dart';
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/bloc/plugin_system_event.dart';
import 'package:otzaria/plugins/bloc/plugin_system_state.dart';
import 'package:otzaria/plugins/models/installed_plugin.dart';
import 'package:otzaria/plugins/models/plugin_permission_labels.dart';
import 'package:otzaria/plugins/models/plugin_valid_permissions.dart';
import 'package:otzaria/plugins/services/plugin_hibernation.dart';
import 'package:otzaria/plugins/view/plugin_settings_screen.dart';
import 'package:otzaria/settings/l10n/settings_l10n_exports.dart';
import 'package:otzaria/settings/widgets/settings_card.dart';
import 'package:otzaria/theme/theme_exports.dart';
import 'package:otzaria/widgets/controls/action_buttons.dart';
import 'package:otzaria/widgets/dialogs/dialogs_exports.dart';

BuildContext? _navigatorContext() =>
    AppWindowKeys.current.navigator.currentContext;

/// התראה אחת לכל התוספים שהוקפאו באותה בדיקה (#7673) — בלי הצפה.
void showPluginHibernationNotice(List<PluginHibernationNotice> notices) {
  if (notices.isEmpty) return;
  UiSnack.showWithAction(
    message: PluginMessages.pluginsHibernated(
      notices.map((notice) => notice.plugin.name).toList(),
    ),
    actionLabel: PluginMessages.pluginsHibernatedDetails,
    duration: const Duration(seconds: 15),
    icon: FluentIcons.sleep_24_regular,
    onAction: () {
      final context = _navigatorContext();
      if (context != null && context.mounted) {
        showPluginHibernationDialog(context, notices);
      }
    },
  );
}

/// המשתמש השתמש בתוסף שהרשאותיו מוקפאות — הצעה לשחזר אותן.
void offerPluginPermissionRestore(PluginHibernationRecord record) {
  final context = _navigatorContext();
  if (context == null || !context.mounted) return;
  final state = context.read<PluginSystemBloc>().state;
  if (state is! PluginSystemLoaded) return;
  final plugin = state.plugins
      .where((p) => p.pluginId == record.pluginId)
      .firstOrNull;
  if (plugin == null || record.revokedPermissions.isEmpty) return;
  UiSnack.showWithAction(
    message: PluginMessages.hibernatedPluginUsed(plugin.name),
    actionLabel: PluginMessages.restorePermissions,
    duration: const Duration(seconds: 10),
    onAction: () {
      final context = _navigatorContext();
      if (context != null && context.mounted) {
        confirmRestorePluginPermissions(context, plugin, record);
      }
    },
  );
}

/// שחזור באישור המשתמש: מציג אילו הרשאות יחזרו. הגדרות ונתונים לא נמחקו.
Future<bool> confirmRestorePluginPermissions(
  BuildContext context,
  InstalledPlugin plugin,
  PluginHibernationRecord record,
) async {
  final bloc = context.read<PluginSystemBloc>();
  final labels = [
    for (final permission in record.revokedPermissions)
      getPermissionInfo(permission, manifest: plugin.manifest).label,
  ];
  final confirmed = await showConfirmationDialog(
    context: context,
    title: context.settingsText(
      'לשחזר את ההרשאות של "{name}"?',
      args: {'name': plugin.name},
    ),
    content: [
      context.settingsText('ההרשאות שיחזרו:'),
      for (final label in labels) '• $label',
      '',
      context.settingsText('ההגדרות והנתונים של התוסף נשמרו ולא השתנו.'),
    ].join('\n'),
    cancelText: context.settingsText('ביטול'),
    confirmText: context.settingsText('שחזר הרשאות'),
    icon: FluentIcons.shield_checkmark_24_regular,
  );
  if (confirmed != true) return false;
  bloc.add(RestorePluginPermissionsRequested(plugin.pluginId));
  return true;
}

/// פירוט ההתראה: לכל תוסף — הסרת שאר ההרשאות, הסרת התקנה או השארה.
Future<void> showPluginHibernationDialog(
  BuildContext context,
  List<PluginHibernationNotice> notices,
) => showSingleActionDialog(
  context: context,
  title: context.settingsText('תוספים שאינם בשימוש'),
  icon: FluentIcons.sleep_24_regular,
  size: AppDialogSize.medium,
  scrollable: true,
  confirmText: context.settingsText('השאר כך'),
  customContent: BlocProvider<PluginSystemBloc>.value(
    value: context.read<PluginSystemBloc>(),
    child: _PluginHibernationNoticeList(notices: notices),
  ),
);

class _PluginHibernationNoticeList extends StatefulWidget {
  final List<PluginHibernationNotice> notices;
  const _PluginHibernationNoticeList({required this.notices});

  @override
  State<_PluginHibernationNoticeList> createState() =>
      _PluginHibernationNoticeListState();
}

class _PluginHibernationNoticeListState
    extends State<_PluginHibernationNoticeList> {
  final Set<String> _handled = {};

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.settingsText(
            'ההרשאות של התוספים האלה הוקפאו כי לא השתמשת בהם זמן רב. '
            'ההגדרות והנתונים שלהם נשמרו, ואפשר לשחזר את ההרשאות במנהל '
            'התוספים.',
          ),
        ),
        const SizedBox(height: AppTokens.spaceMD),
        for (final notice in widget.notices)
          SettingsActionTile.text(
            key: ValueKey(notice.plugin.pluginId),
            icon: FluentIcons.puzzle_piece_24_regular,
            title: notice.plugin.name,
            subtitle: _handled.contains(notice.plugin.pluginId)
                ? context.settingsText('בוצע')
                : notice.level == PluginHibernationLevel.allRevoked
                ? context.settingsText(
                    'לא היה בשימוש {days} ימים: כל ההרשאות בוטלו. מומלץ להסיר '
                    'את התוסף.',
                    args: {'days': pluginHibernationAllDays},
                  )
                : notice.revoked.contains(pluginRunOnStartupPermission)
                ? context.settingsText(
                    'לא היה בשימוש {days} ימים: ההפעלה בעליית התוכנה בוטלה.',
                    args: {'days': pluginHibernationStartupDays},
                  )
                : context.settingsText(
                    'לא היה בשימוש {days} ימים.',
                    args: {'days': pluginHibernationStartupDays},
                  ),
            actions: _handled.contains(notice.plugin.pluginId)
                ? const []
                : [
                    if (notice.level == PluginHibernationLevel.startupRevoked)
                      ActionButton.neutral(
                        text: context.settingsText('הסר את שאר ההרשאות'),
                        onPressed: () {
                          context.read<PluginSystemBloc>().add(
                            RevokeRemainingPluginPermissionsRequested(
                              notice.plugin.pluginId,
                            ),
                          );
                          setState(() => _handled.add(notice.plugin.pluginId));
                        },
                      ),
                    ActionButton.warning(
                      text: context.settingsText('הסר התקנה'),
                      onPressed: () async {
                        if (await showDeletePluginDialog(
                              context,
                              notice.plugin,
                            ) &&
                            mounted) {
                          setState(() => _handled.add(notice.plugin.pluginId));
                        }
                      },
                    ),
                  ],
          ),
      ],
    );
  }
}

/// כרטיס במנהל ההרשאות של התוסף: שימוש אחרון, מצב ההרשאות, החרגה ושחזור.
class PluginHibernationCard extends StatefulWidget {
  final InstalledPlugin plugin;
  final PluginHibernationService service;

  const PluginHibernationCard({
    super.key,
    required this.plugin,
    required this.service,
  });

  @override
  State<PluginHibernationCard> createState() => _PluginHibernationCardState();
}

class _PluginHibernationCardState extends State<PluginHibernationCard> {
  PluginHibernationRecord? _record;

  @override
  void initState() {
    super.initState();
    widget.service.changes.addListener(_load);
    _load();
  }

  @override
  void dispose() {
    widget.service.changes.removeListener(_load);
    super.dispose();
  }

  Future<void> _load() async {
    final record = await widget.service.read(widget.plugin.pluginId);
    if (mounted) setState(() => _record = record);
  }

  static String _date(DateTime time) {
    final local = time.toLocal();
    return '${local.day}.${local.month}.${local.year}';
  }

  @override
  Widget build(BuildContext context) {
    final record = _record;
    if (record == null) return const SizedBox.shrink();
    final colorScheme = Theme.of(context).colorScheme;
    final (stateText, stateColor) = record.excluded
        ? (context.settingsText('מוחרג מהקפאת הרשאות'), colorScheme.primary)
        : switch (record.level) {
            PluginHibernationLevel.none => (
              context.settingsText('פעילות'),
              colorScheme.primary,
            ),
            PluginHibernationLevel.startupRevoked => (
              record.revokedPermissions.contains(pluginRunOnStartupPermission)
                  ? context.settingsText(
                      'ההפעלה בעליית התוכנה הוקפאה ({days} ימים ללא שימוש)',
                      args: {'days': pluginHibernationStartupDays},
                    )
                  : context.settingsText(
                      'לא היה בשימוש {days} ימים.',
                      args: {'days': pluginHibernationStartupDays},
                    ),
              AppSurfaces.warning(context),
            ),
            PluginHibernationLevel.allRevoked => (
              context.settingsText(
                'כל ההרשאות הוקפאו ({days} ימים ללא שימוש)',
                args: {'days': pluginHibernationAllDays},
              ),
              colorScheme.error,
            ),
          };
    return SettingsCard(
      title: context.settingsText('שימוש והקפאת הרשאות'),
      subtitle: context.settingsText(
        'תוסף שלא השתמשת בו {first} ימים שבהם אוצריא פתוחה מאבד את ההפעלה '
        'בעליית התוכנה, ואחרי {second} ימים את כל ההרשאות. ההגדרות והנתונים '
        'שלו נשמרים.',
        args: {
          'first': pluginHibernationStartupDays,
          'second': pluginHibernationAllDays,
        },
      ),
      children: [
        SettingsActionTile.text(
          icon: FluentIcons.history_24_regular,
          title: context.settingsText('שימוש אחרון'),
          subtitle: record.lastUsedAt == null
              ? context.settingsText('לא נרשם שימוש')
              : context.settingsText(
                  '{date} · {days} ימי שימוש באוצריא מאז',
                  args: {
                    'date': _date(record.lastUsedAt!),
                    'days': record.idleActiveDays,
                  },
                ),
        ),
        SettingsActionTile.text(
          icon: record.isHibernated && !record.excluded
              ? FluentIcons.sleep_24_regular
              : FluentIcons.shield_checkmark_24_regular,
          iconColor: stateColor,
          title: context.settingsText('מצב ההרשאות'),
          subtitle: stateText,
        ),
        if (record.isHibernated && record.revokedPermissions.isNotEmpty)
          SettingsActionTile.text(
            icon: FluentIcons.arrow_reset_24_regular,
            title: context.settingsText('שחזר הרשאות'),
            subtitle: context.settingsText(
              'מחזיר את ההרשאות שהוקפאו, באישורך. ההגדרות והנתונים של התוסף '
              'נשמרו.',
            ),
            onTap: () =>
                confirmRestorePluginPermissions(context, widget.plugin, record),
          ),
        SettingsSwitchTile(
          icon: FluentIcons.pin_24_regular,
          title: context.settingsText('החרג מהקפאת הרשאות'),
          subtitle: context.settingsText(
            'ההרשאות של התוסף לא יוקפאו גם כשאינו בשימוש',
          ),
          value: record.excluded,
          onChanged: (excluded) {
            context.read<PluginSystemBloc>().add(
              SetPluginHibernationExcludedRequested(
                widget.plugin.pluginId,
                excluded: excluded,
              ),
            );
            setState(
              () => _record = PluginHibernationRecord(
                pluginId: record.pluginId,
                lastUsedAt: record.lastUsedAt,
                idleActiveDays: record.idleActiveDays,
                level: record.level,
                excluded: excluded,
                revokedPermissions: record.revokedPermissions,
              ),
            );
          },
        ),
      ],
    );
  }
}
