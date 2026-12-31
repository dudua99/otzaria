part of 'rtl_text_field.dart';

/// תפריט ההקשר של השדה: גזור, העתק, הדבק ובחר הכל.
extension _RtlTextFieldContextMenu on _RtlTextFieldState {
  void _showContextMenu(
    BuildContext context,
    Offset position, {
    bool requestFocus = true,
  }) {
    final controller = _effectiveController;
    final selection = controller.selection;
    final textAtMenuOpen = controller.text;
    final hasSelection = selection.isValid && !selection.isCollapsed;

    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;

    List<PopupMenuEntry<String>> menuItems = [];

    if (hasSelection) {
      menuItems.addAll([
        _buildMenuItem(context, 'cut', 'גזור', FluentIcons.cut_24_regular),
        _buildMenuItem(context, 'copy', 'העתק', FluentIcons.copy_24_regular),
      ]);
    }

    menuItems.add(
      _buildMenuItem(
        context,
        'paste',
        'הדבק',
        FluentIcons.clipboard_paste_24_regular,
      ),
    );

    if (controller.text.isNotEmpty) {
      menuItems.addAll([
        const PopupMenuDivider(height: 8),
        _buildMenuItem(
          context,
          'selectAll',
          'בחר הכל',
          FluentIcons.select_all_on_24_regular,
        ),
      ]);
    }

    showMenu<String>(
      context: context,
      position: RelativeRect.fromRect(
        position & const Size(40, 40),
        Offset.zero & overlay.size,
      ),
      items: menuItems,
      requestFocus: requestFocus,
      shape: RoundedRectangleBorder(borderRadius: AppTokens.borderRadiusAll),
      color: Theme.of(context).colorScheme.surface,
    ).then((value) async {
      if (value == null) return;

      // שימוש ב-selection שנלכדה בפתיחת התפריט: לחיצה ימנית בלי פוקוס
      // מכווצת אותה אסינכרונית ברקע (secondary tap המובנה של Flutter).
      final currentText = controller.text;
      final currentSelection = currentText == textAtMenuOpen
          ? selection
          : controller.selection;
      if (!currentSelection.isValid ||
          currentSelection.end > currentText.length) {
        return;
      }

      void replaceSelection(String replacement) {
        if (!mounted ||
            controller != _effectiveController ||
            controller.text != currentText) {
          return;
        }
        if (controller.selection != currentSelection) {
          controller.selection = currentSelection;
        }
        controller.value = TextEditingValue(
          text: currentText.replaceRange(
            currentSelection.start,
            currentSelection.end,
            replacement,
          ),
          selection: TextSelection.collapsed(
            offset: currentSelection.start + replacement.length,
          ),
        );
        widget.onChanged?.call(controller.text);
      }

      switch (value) {
        case 'cut':
          final selectedText = currentText.substring(
            currentSelection.start,
            currentSelection.end,
          );
          await Clipboard.setData(ClipboardData(text: selectedText));
          replaceSelection('');
          break;
        case 'copy':
          final selectedText = currentText.substring(
            currentSelection.start,
            currentSelection.end,
          );
          await Clipboard.setData(ClipboardData(text: selectedText));
          break;
        case 'paste':
          final data = await Clipboard.getData('text/plain');
          if (!mounted || controller != _effectiveController) return;
          if (data?.text != null) {
            // טקסט שהועתק מ-Notepad/Word מגיע עם \r\n אמיתי; מנקים לפני
            // שהוא נכנס ל-controller ה"נקי" (ראו rtl_hard_break_workaround.dart).
            final pasted = _hardBreakWorkaroundActive
                ? collapseHardBreaks(data!.text!)
                : data!.text!;
            replaceSelection(pasted);
          }
          break;
        case 'selectAll':
          controller.selection = TextSelection(
            baseOffset: 0,
            extentOffset: currentText.length,
          );
          break;
      }
    });
  }

  PopupMenuItem<String> _buildMenuItem(
    BuildContext context,
    String value,
    String label,
    IconData icon,
  ) {
    return PopupMenuItem<String>(
      value: value,
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: AppTokens.iconSM,
            color: Theme.of(context).colorScheme.onSurface,
          ),
          const SizedBox(width: 8),
          Text(
            context.settingsText(label),
            style: const TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }
}
