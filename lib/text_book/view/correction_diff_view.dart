import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:otzaria/reports/view_scope.dart';
import 'package:otzaria/settings/l10n/settings_l10n_exports.dart';
import 'package:otzaria/text_book/view/correction_source_mapping.dart';
import 'package:otzaria/text_book/view/correction_text_diff.dart';
import 'package:otzaria/theme/theme_exports.dart';
import 'package:otzaria/widgets/smart_text/otzaria_widget_factory.dart';
import 'package:otzaria/widgets/smart_text/raised_markers.dart';
import 'package:otzaria/widgets/smart_text/smart_text_css.dart';
import 'package:otzaria/widgets/smart_text/text_renderer_service.dart';

const String _targetTag = 'correction-target';
const String _removedTag = 'correction-removed';
const String _addedTag = 'correction-added';

/// [html] with the text of [start, end) wrapped in a marker, one wrapper per run
/// between tags so the markup stays balanced.
String markTargetInHtml(String html, int start, int end) {
  // בחירה מטיוטה ישנה עלולה לחתוך ישות; אז מסומנת השורה כולה.
  if (!isPlainSourceRange(html, start, end)) (start, end) = (0, html.length);
  final out = StringBuffer();
  var inTag = false;
  var inComment = false;
  String? quote;
  var open = false;
  for (var i = 0; i < html.length; i++) {
    if (!inTag && !inComment) {
      if (html.startsWith('<!--', i)) {
        inComment = true;
      } else if (html[i] == '<') {
        inTag = true;
      }
    }
    final mark = !inTag && !inComment && i >= start && i < end;
    if (mark != open) {
      out.write(open ? '</$_targetTag>' : '<$_targetTag>');
      open = mark;
    }
    final char = html[i];
    out.write(char);
    if (inComment) {
      if (html.startsWith('-->', i)) {
        out.write('->');
        i += 2;
        inComment = false;
      }
    } else if (inTag) {
      if (quote != null) {
        if (char == quote) quote = null;
      } else if (char == '"' || char == "'") {
        quote = char;
      } else if (char == '>') {
        inTag = false;
      }
    }
  }
  if (open) out.write('</$_targetTag>');
  return out.toString();
}

/// ההבדל בין [before] ל-[after] כ-HTML, השינויים עטופים בסימון; null כששינוי
/// נוגע בתגית או בישות, או כולו רווחים שהרינדור מכווץ — אלה נאמנים רק כקוד מקור.
String? correctionDiffHtml({
  required String before,
  required String after,
  String contextBefore = '',
  String contextAfter = '',
}) => _renderCorrectionDiffHtml(
  computeTextDiff(before, after),
  before: before,
  after: after,
  contextBefore: contextBefore,
  contextAfter: contextAfter,
);

String? _renderCorrectionDiffHtml(
  List<TextDiffSegment> segments, {
  required String before,
  required String after,
  required String contextBefore,
  required String contextAfter,
}) {
  final fullBefore = '$contextBefore$before$contextAfter';
  final fullAfter = '$contextBefore$after$contextAfter';
  final out = StringBuffer(contextBefore);
  var beforePos = contextBefore.length;
  var afterPos = contextBefore.length;
  var visibleChange = false;
  for (final segment in segments) {
    if (segment.op != TextDiffOp.equal && segment.text.trim().isNotEmpty) {
      visibleChange = true;
    }
    final text = segment.text;
    switch (segment.op) {
      case TextDiffOp.equal:
        out.write(text);
        beforePos += text.length;
        afterPos += text.length;
      case TextDiffOp.removed:
        if (!isPlainSourceRange(
          fullBefore,
          beforePos,
          beforePos + text.length,
        )) {
          return null;
        }
        out.write('<$_removedTag>$text</$_removedTag>');
        beforePos += text.length;
      case TextDiffOp.added:
        if (!isPlainSourceRange(fullAfter, afterPos, afterPos + text.length)) {
          return null;
        }
        out.write('<$_addedTag>$text</$_addedTag>');
        afterPos += text.length;
    }
  }
  if (!visibleChange) return null;
  out.write(contextAfter);
  return out.toString();
}

/// תצוגת ההבדל: נמחק מסומן בקו חוצה, נוסף מודגש — בצבעי ה-theme בלבד.
class TextCorrectionDiffView extends StatefulWidget {
  final String before;
  final String after;
  final TextStyle style;

  /// מציג כמו בספר, עם ההקשר; שינוי שנוגע בתגית מוצג כקוד מקור.
  final bool renderHtml;
  final String contextBefore;
  final String contextAfter;

  const TextCorrectionDiffView({
    super.key,
    required this.before,
    required this.after,
    required this.style,
    this.renderHtml = false,
    this.contextBefore = '',
    this.contextAfter = '',
  });

  @override
  State<TextCorrectionDiffView> createState() => _TextCorrectionDiffViewState();
}

class _TextCorrectionDiffViewState extends State<TextCorrectionDiffView> {
  /// מעבר לזה השינוי עלול להיות מחוץ לתיבה הנגללת, ולכן מרונדר בלי הקשר.
  static const int _maxRenderedContext = 300;

  late List<TextDiffSegment> _segments = computeTextDiff(
    widget.before,
    widget.after,
  );

  @override
  void didUpdateWidget(covariant TextCorrectionDiffView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.before != widget.before || oldWidget.after != widget.after) {
      _segments = computeTextDiff(widget.before, widget.after);
    }
  }

  @override
  Widget build(BuildContext context) {
    final TextCorrectionDiffView(
      :before,
      :after,
      :contextBefore,
      :contextAfter,
      :renderHtml,
    ) = widget;
    final withContext =
        contextBefore.length + contextAfter.length <= _maxRenderedContext;
    final html = renderHtml
        ? _renderCorrectionDiffHtml(
            _segments,
            before: before,
            after: after,
            contextBefore: withContext ? contextBefore : '',
            contextAfter: withContext ? contextAfter : '',
          )
        : null;
    if (!renderHtml || html != null) return _box(context, html);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _box(context, null),
        const SizedBox(height: AppTokens.spaceXS),
        Text(
          context.settingsText(
            'השינוי נוגע בתגיות העיצוב או ברווחים בלבד, ולכן הוא מוצג כקוד מקור.',
          ),
          key: const ValueKey('correction-diff-source-notice'),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _box(BuildContext context, String? html) {
    final TextCorrectionDiffView(:before, :after, :style) = widget;
    final colorScheme = Theme.of(context).colorScheme;
    final direction = reportContentDirection(
      before.isEmpty ? after : before,
      isHtml: true,
    );
    return Container(
      constraints: const BoxConstraints(maxHeight: 150),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: colorScheme.outlineVariant),
        borderRadius: AppTokens.borderRadiusAll,
      ),
      child: SingleChildScrollView(
        child: html != null
            ? CorrectionHtml(html: html, style: style, direction: direction)
            : Text.rich(
                TextSpan(
                  style: style,
                  children: [
                    for (final segment in _segments)
                      TextSpan(
                        text: segment.text,
                        style: switch (segment.op) {
                          TextDiffOp.equal => null,
                          TextDiffOp.removed => TextStyle(
                            color: colorScheme.onErrorContainer,
                            backgroundColor: colorScheme.errorContainer,
                            decoration: TextDecoration.lineThrough,
                          ),
                          TextDiffOp.added => TextStyle(
                            color: colorScheme.onPrimaryContainer,
                            backgroundColor: colorScheme.primaryContainer,
                            fontWeight: FontWeight.bold,
                          ),
                        },
                      ),
                  ],
                ),
                textDirection: direction,
              ),
      ),
    );
  }
}

/// שורת ספר מרונדרת כמו בקורא, עם סימוני היעד וההבדל בצבעי ה-theme.
class CorrectionHtml extends StatelessWidget {
  final String html;
  final TextStyle style;
  final TextDirection direction;

  const CorrectionHtml({
    super.key,
    required this.html,
    required this.style,
    required this.direction,
  });

  static String _css(Color color) =>
      '#${(color.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';

  static final _markTags = RegExp(
    '<(/?)($_targetTag|$_removedTag|$_addedTag)>',
  );

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final styles = {
      _targetTag:
          'font-weight:bold;background-color:${_css(colorScheme.secondaryContainer)}',
      _removedTag:
          'text-decoration:line-through;color:${_css(colorScheme.onErrorContainer)};background-color:${_css(colorScheme.errorContainer)}',
      _addedTag:
          'font-weight:bold;color:${_css(colorScheme.onPrimaryContainer)};background-color:${_css(colorScheme.primaryContainer)}',
    };
    final marked = html.replaceAllMapped(
      _markTags,
      (match) =>
          match[1] == '/' ? '</span>' : '<span style="${styles[match[2]]}">',
    );
    final processed = TextRendererService.prepareInlineMarkers(
      marked,
      unhighlighted: html.replaceAll(_markTags, ''),
    );
    return Directionality(
      textDirection: direction,
      child: RaisedMarkerOverlay.wrap(
        context: context,
        markers: RaisedMarkers.extract(processed),
        baseStyle: style,
        child: HtmlWidget(
          processed,
          textStyle: style,
          factoryBuilder: OtzariaWidgetFactory.new,
          // קישורים בשורה מובילים לספרים; בתוך דיווח הם לקריאה בלבד.
          onTapUrl: (_) => true,
          customStylesBuilder: (element) => smartTextElementCss(
            element.localName,
            element.classes,
            hasHref: element.attributes.containsKey('href'),
            fontFamily: style.fontFamily,
            linkColorCss: _css(AppSurfaces.readerLink(colorScheme)),
            headingColorCss: _css(colorScheme.onSurfaceVariant),
          ),
        ),
      ),
    );
  }
}
