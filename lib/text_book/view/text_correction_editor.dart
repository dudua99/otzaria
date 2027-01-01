import 'package:otzaria/text_book/view/correction_diff_view.dart';
import 'package:otzaria/text_book/view/correction_source_mapping.dart';
import 'package:otzaria/settings/l10n/settings_l10n_exports.dart';
import 'package:otzaria/reports/view_scope.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/core/messages/report_messages.dart';
import 'package:otzaria/theme/theme_exports.dart';
import 'package:otzaria/widgets/controls/segmented_control.dart';
import 'package:otzaria/widgets/text/rtl_text_field.dart';
import 'package:otzaria_report_contract/otzaria_report_contract.dart';

export 'package:otzaria/text_book/view/correction_diff_view.dart'
    show
        markTargetInHtml,
        correctionDiffHtml,
        TextCorrectionDiffView,
        CorrectionHtml;
export 'package:otzaria/text_book/view/correction_source_mapping.dart'
    show
        locateSelectionInLine,
        buildCorrectionTemplate,
        projectCorrectionSelection,
        hasRenderableMarkup;
export 'package:otzaria/text_book/view/correction_text_diff.dart'
    show TextDiffOp, TextDiffSegment, computeTextDiff;

/// אופן ההצעה: טקסט חלופי או מחיקה מכוונת ("").
///
/// אין מצב "ללא הצעה": דיווח על טעות נשלח רק כהצעת תיקון מובנית.
enum ProposalMode { replace, delete }

/// מצב העורך: ההצעה הנוכחית ושגיאה שחוסמת שליחה (null = תקין).
class TextCorrectionDraft {
  final TextCorrection correction;
  final String? error;
  final String? editedText;
  final ProposalMode? mode;

  const TextCorrectionDraft({
    required this.correction,
    this.error,
    this.editedText,
    this.mode,
  });

  bool get isValid => error == null;

  bool get hasProposal => correction.proposedText != null;
}

/// מחשב את ההצעה ואת שגיאת החסימה עבור [mode] ו-[editedText].
TextCorrectionDraft evaluateCorrectionDraft({
  required TextCorrection original,
  required ProposalMode mode,
  required String editedText,
}) {
  const max = TextCorrection.maxTextLength;
  final proposed = switch (mode) {
    ProposalMode.replace => editedText,
    ProposalMode.delete => '',
  };
  final correction = original.withProposedText(proposed);
  String? error;
  if (hasLoneSurrogate(original.originalLine) || hasLoneSurrogate(proposed)) {
    error = ReportMessages.invalidCharacters;
  } else if (original.originalLine.length > max) {
    error = ReportMessages.originalTooLong(max);
  } else if (proposed.length > max) {
    error = ReportMessages.proposalTooLong(max);
  } else if (proposed == original.target) {
    error = ReportMessages.proposalIdentical;
  }
  return TextCorrectionDraft(
    correction: correction,
    error: error,
    editedText: editedText,
    mode: mode,
  );
}

/// עורך הצעת תיקון: המקור מוצג בנפרד ואינו ניתן לעריכה, ושדה העריכה נטען
/// מראש בעותק שלו. כל שינוי מדווח דרך [onChanged].
class TextCorrectionEditor extends StatefulWidget {
  final TextCorrection original;
  final double fontSize;
  final ValueChanged<TextCorrectionDraft> onChanged;

  /// נטען מההצעה שב-[original] (עריכת דיווח שמור) במקום מהטקסט המקורי.
  final bool restoreProposal;

  /// Unvalidated local draft state, including the text hidden by delete mode.
  final String? initialText;
  final ProposalMode? initialMode;

  const TextCorrectionEditor({
    super.key,
    required this.original,
    required this.fontSize,
    required this.onChanged,
    this.restoreProposal = false,
    this.initialText,
    this.initialMode,
  });

  @override
  State<TextCorrectionEditor> createState() => _TextCorrectionEditorState();
}

class _TextCorrectionEditorState extends State<TextCorrectionEditor> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initialText ?? _restoredText ?? widget.original.target,
  );
  // דיווח שמור מגרסה קודמת עם "ללא הצעה" (null) נפתח בעריכת טקסט.
  late ProposalMode _mode =
      widget.initialMode ??
      (widget.restoreProposal && widget.original.proposedText == ''
          ? ProposalMode.delete
          : ProposalMode.replace);
  bool _showSource = false;

  String? get _restoredText {
    final proposed = widget.original.proposedText;
    return widget.restoreProposal && proposed != null && proposed.isNotEmpty
        ? proposed
        : null;
  }

  TextCorrectionDraft get _draft => evaluateCorrectionDraft(
    original: widget.original,
    mode: _mode,
    editedText: _controller.text,
  );

  @override
  void initState() {
    super.initState();
    _controller.addListener(_notify);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onChanged(_draft);
    });
  }

  @override
  void dispose() {
    _controller.removeListener(_notify);
    _controller.dispose();
    super.dispose();
  }

  void _notify() {
    if (!mounted) return;
    setState(() {});
    widget.onChanged(_draft);
  }

  void _setMode(ProposalMode mode) {
    _mode = mode;
    _notify();
  }

  TextStyle _textStyle(BuildContext context) =>
      (Theme.of(context).textTheme.bodyLarge ?? const TextStyle()).copyWith(
        fontSize: widget.fontSize,
        fontFamily: AppFonts.renderFontFamily(
          Settings.getValue<String>(SettingsRepository.keyFontFamily) ??
              AppFonts.defaultFont,
        ),
      );

  @override
  Widget build(BuildContext context) {
    final draft = _draft;
    final colorScheme = Theme.of(context).colorScheme;
    final original = widget.original;
    final baseStyle = _textStyle(context);
    final textStyle = AppFonts.taamimSafeStyle(
      baseStyle,
      original.originalLine,
    );
    final sourceDirection = reportContentDirection(
      original.originalLine,
      isHtml: true,
    );
    final errorText = draft.error == null
        ? null
        : reportFeedbackText(context, draft.error!);
    final hasMarkup = hasRenderableMarkup(original.originalLine);
    final rendered = hasMarkup && !_showSource;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                context.settingsText('טקסט המקור (לא ניתן לעריכה):'),
                style: TextStyle(
                  fontSize: AppTokens.fontMD,
                  fontWeight: FontWeight.bold,
                  color: colorScheme.primary,
                ),
              ),
            ),
            if (hasMarkup)
              AppSegmentedControl<bool>(
                key: const ValueKey('correction-view-toggle'),
                options: [
                  SegmentOption(
                    value: false,
                    label: context.settingsText('כמו בספר'),
                    icon: FluentIcons.book_open_24_regular,
                  ),
                  SegmentOption(
                    value: true,
                    label: context.settingsText('קוד מקור'),
                    icon: FluentIcons.code_24_regular,
                  ),
                ],
                currentValue: _showSource,
                onChanged: (value) => setState(() => _showSource = value),
              ),
          ],
        ),
        const SizedBox(height: AppTokens.spaceSM),
        Container(
          key: const ValueKey('correction-original'),
          constraints: const BoxConstraints(maxHeight: 150),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHighest,
            borderRadius: AppTokens.borderRadiusAll,
          ),
          child: SingleChildScrollView(
            child: rendered
                ? CorrectionHtml(
                    html: markTargetInHtml(
                      original.originalLine,
                      original.selectionStart ?? 0,
                      original.selectionEnd ?? original.originalLine.length,
                    ),
                    style: textStyle,
                    direction: sourceDirection,
                  )
                : Text.rich(
                    TextSpan(
                      style: textStyle,
                      children: [
                        TextSpan(
                          text: original.contextBefore,
                          style: TextStyle(color: colorScheme.onSurfaceVariant),
                        ),
                        TextSpan(
                          text: original.target,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(
                          text: original.contextAfter,
                          style: TextStyle(color: colorScheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                    textDirection: sourceDirection,
                  ),
          ),
        ),
        if (!original.hasSelection) ...[
          const SizedBox(height: 4),
          Text(
            context.settingsText(ReportMessages.correctionWholeLineNotice),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
        const SizedBox(height: 8),
        AppSegmentedControl<ProposalMode>(
          options: [
            SegmentOption(
              value: ProposalMode.replace,
              label: context.settingsText('טקסט מוצע'),
              icon: FluentIcons.edit_24_regular,
            ),
            SegmentOption(
              value: ProposalMode.delete,
              label: context.settingsText('מחיקת הקטע'),
              icon: FluentIcons.delete_24_regular,
            ),
          ],
          currentValue: _mode,
          onChanged: _setMode,
          expandToFillWidth: true,
        ),
        const SizedBox(height: 8),
        if (hasMarkup && _mode == ProposalMode.replace) ...[
          Text(
            context.settingsText(
              'שדה העריכה מציג את קוד המקור, כולל תגיות העיצוב. "כמו בספר" מראה איך השורה והשינוי ייראו בספר.',
            ),
            key: const ValueKey('correction-source-explanation'),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppTokens.spaceXS),
        ],
        if (_mode == ProposalMode.replace)
          Directionality(
            textDirection: sourceDirection,
            child: RtlTextField(
              key: const ValueKey('correction-proposal-field'),
              controller: _controller,
              autofocus: true,
              minLines: 2,
              maxLines: null,
              style: AppFonts.taamimSafeStyle(baseStyle, _controller.text),
              decoration: InputDecoration(
                isDense: true,
                filled: true,
                fillColor: colorScheme.brightness == Brightness.dark
                    ? colorScheme.surfaceContainerHighest
                    : AppSurfaces.card(context),
                labelText: context.settingsText('הנוסח המתוקן'),
                errorText: errorText,
                errorMaxLines: 3,
                helperText:
                    '${_controller.text.length} / ${TextCorrection.maxTextLength}',
              ),
            ),
          )
        else if (draft.error != null)
          Text(
            errorText!,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: colorScheme.error,
            ),
          ),
        if (draft.hasProposal && draft.error == null) ...[
          const SizedBox(height: 8),
          Text(
            context.settingsText('השינוי המוצע:'),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          TextCorrectionDiffView(
            key: const ValueKey('correction-diff'),
            before: original.target,
            after: draft.correction.proposedText!,
            style: AppFonts.taamimSafeStyle(
              textStyle,
              draft.correction.proposedText!,
            ),
            renderHtml: rendered,
            contextBefore: original.contextBefore,
            contextAfter: original.contextAfter,
          ),
        ],
      ],
    );
  }
}
