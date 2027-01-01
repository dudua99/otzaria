import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:otzaria/settings/l10n/settings_l10n_exports.dart';
import 'package:otzaria/widgets/dialogs/app_dialog_frame.dart';
import 'package:otzaria/widgets/text/rtl_text_field.dart';
import 'package:otzaria/widgets/widgets_exports.dart';
import 'package:otzaria/theme/theme_exports.dart';

/// דיאלוג הוספת מנוי יומן מקישור ICS — שם + כתובת.
class IcsSubscriptionDialog extends StatefulWidget {
  const IcsSubscriptionDialog({super.key});

  @override
  State<IcsSubscriptionDialog> createState() => _IcsSubscriptionDialogState();
}

class _IcsSubscriptionDialogState extends State<IcsSubscriptionDialog> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _urlController = TextEditingController();
  bool _urlValid = false;

  @override
  void initState() {
    super.initState();
    _urlController.addListener(() {
      final valid = _urlController.text.trim().isNotEmpty;
      if (valid != _urlValid) setState(() => _urlValid = valid);
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _urlController.dispose();
    super.dispose();
  }

  void _submit() {
    final url = _urlController.text.trim();
    if (url.isEmpty) return;
    var name = _nameController.text.trim();
    if (name.isEmpty) {
      name = Uri.tryParse(url)?.host ?? url;
    }
    Navigator.of(context).pop((name: name, url: url));
  }

  @override
  Widget build(BuildContext context) {
    return AppDialogFrame(
      size: AppDialogSize.small,
      title: context.settingsText('הוספת יומן מקישור'),
      icon: FluentIcons.link_24_regular,
      onConfirm: _urlValid ? _submit : null,
      handleEnterKey: _urlValid,
      actions: [
        ActionButton.neutral(
          text: context.settingsText('ביטול'),
          onPressed: () => Navigator.of(context).pop(),
        ),
        ActionButton.recommended(
          text: context.settingsText('אישור'),
          onPressed: _urlValid ? _submit : null,
        ),
      ],
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          RtlTextField(
            controller: _nameController,
            autofocus: true,
            decoration: InputDecoration(
              labelText: context.settingsText('שם היומן'),
            ),
          ),
          const SizedBox(height: AppTokens.spaceMD),
          RtlTextField(
            controller: _urlController,
            decoration: InputDecoration(
              labelText: context.settingsText('קישור (URL)'),
            ),
            onSubmitted: (_) => _submit(),
          ),
        ],
      ),
    );
  }
}
