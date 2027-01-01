import 'package:html/dom.dart' as dom;
import 'package:html/parser.dart' as html_parser;
import 'package:otzaria/book_common/selection/selection_hit_test.dart';
import 'package:otzaria/utils/text/text_manipulation.dart';
import 'package:otzaria/widgets/smart_text/render_settings.dart';
import 'package:otzaria/widgets/smart_text/text_renderer_service.dart';
import 'package:otzaria_report_contract/otzaria_report_contract.dart';

/// מאתר את [selected] כתת-מחרוזת יחידה ומדויקת של [line]; null כשאין מופע
/// או שיש יותר מאחד — אסור לנחש איזה מופע סומן.
({int start, int end})? locateSelectionInLine(String line, String selected) {
  if (selected.isEmpty) return null;
  final first = line.indexOf(selected);
  if (first < 0) return null;
  if (line.indexOf(selected, first + 1) >= 0) return null;
  return (start: first, end: first + selected.length);
}

/// בונה את תבנית הצעת התיקון מהשורה הגולמית: לבחירה שאותרה חד-משמעית,
/// אחרת לשורה כולה.
TextCorrection buildCorrectionTemplate(String originalLine, String selected) {
  final located =
      _locateAsDisplayed(originalLine, selected) ??
      _locateAsDisplayed(originalLine, selected.trim());
  if (located == null) {
    return TextCorrection.wholeLine(originalLine: originalLine);
  }
  return TextCorrection.selection(
    originalLine: originalLine,
    start: located.start,
    end: located.end,
  );
}

/// מוודא שטווח הבחירה החי ממפה לקטע רציף בטקסט של שורת המקור.
({TextCorrection correction, RenderedLineSelection display})?
projectCorrectionSelection({
  required String originalLine,
  required RenderedLineSelection selection,
  required RenderSettings settings,
}) {
  final (:text, :start, :end) = selection;
  if (start < 0 || end > text.length || start >= end) return null;

  final (:html, :offsets) = TextRendererService.projectSource(
    originalLine,
    settings,
  );
  final sourceText = StringBuffer();
  final sourceOffsets = <int>[];
  var consumed = 0;
  bool visit(dom.Node node) {
    if (node is dom.Text) {
      final span = node.sourceSpan;
      if (span == null || span.start.offset < consumed) return false;
      consumed = span.end.offset;
      if (span.text != node.data) return false;
      sourceText.write(node.data);
      sourceOffsets.addAll(offsets.getRange(span.start.offset, consumed));
    } else if (node is dom.Element && node.localName == 'br') {
      sourceText.write(' ');
      sourceOffsets.add(-1);
    }
    return node.nodes.every(visit);
  }

  final fragment = html_parser.parseFragment(html, generateSpans: true);
  if (!visit(fragment)) return null;
  final source = _normalizeMappedWhitespace(
    sourceText.toString(),
    sourceOffsets,
  );
  final display = _normalizeMappedWhitespace(
    text,
    List<int>.generate(text.length, (i) => i),
  );
  if (source.text != display.text) return null;
  final from = display.offsets.indexWhere((offset) => offset >= start);
  if (from < 0) return null;
  final after = display.offsets.indexWhere((offset) => offset >= end, from);
  final to = after < 0 ? display.text.length : after;
  if (from == to) return null;
  final range = source.offsets.getRange(from, to);
  final rawStart = range.first;
  var rawEnd = range.last + 1;
  if (rawStart < 0 || rawStart >= rawEnd || range.any((offset) => offset < 0)) {
    return null;
  }

  String hideMarks(String text) => removeMarks(
    text,
    nikud: settings.removeNikud,
    teamim: settings.removeTeamim,
  );
  // ניקוד מוסתר שאחרי האות האחרונה שייך לאותה אות.
  while (rawEnd < originalLine.length &&
      hideMarks(originalLine[rawEnd]).isEmpty) {
    rawEnd++;
  }
  final target = originalLine.substring(rawStart, rawEnd);
  if (hasLoneSurrogate(target) ||
      !isPlainSourceRange(originalLine, rawStart, rawEnd) ||
      collapseWhitespace(hideMarks(target)) !=
          display.text.substring(from, to)) {
    return null;
  }
  return (
    correction: TextCorrection.selection(
      originalLine: originalLine,
      start: rawStart,
      end: rawEnd,
    ),
    display: (text: display.text, start: from, end: to),
  );
}

final _whitespace = RegExp(r'\s+');

({String text, List<int> offsets}) _normalizeMappedWhitespace(
  String text,
  List<int> offsets,
) {
  final buffer = StringBuffer();
  final mapped = <int>[];
  var from = 0;
  void append(int to) {
    buffer.write(text.substring(from, to));
    mapped.addAll(offsets.getRange(from, to));
  }

  for (final gap in _whitespace.allMatches(text)) {
    append(gap.start);
    if (buffer.isNotEmpty && gap.end < text.length) {
      buffer.write(' ');
      mapped.add(offsets[gap.start]);
    }
    from = gap.end;
  }
  append(text.length);
  return (text: buffer.toString(), offsets: mapped);
}

/// התצוגה עשויה להסתיר ניקוד, טעמים ותגיות — מופע יחיד בגולמי מתקבל רק אם
/// גם בנוסח המצומצם ביותר יש מופע אחד, ואינו בתוך תגית.
({int start, int end})? _locateAsDisplayed(String line, String selected) {
  final located = locateSelectionInLine(line, selected);
  if (located == null) return null;
  if (!isPlainSourceRange(line, located.start, located.end)) return null;
  final shown = removeVolwels(stripHtmlIfNeeded(line));
  return locateSelectionInLine(shown, removeVolwels(selected)) == null
      ? null
      : located;
}

// Conservative: unknown named references also use the whole-line path. This
// guard does not decode or attempt to map visible characters back to raw HTML.
final RegExp _htmlCharacterReference = RegExp(
  r'&(?:#[xX][0-9a-fA-F]+;?|#[0-9]+;?|[a-zA-Z][a-zA-Z0-9]*;?)',
);

/// Text outside tags and comments that cuts no character reference: visible
/// "&amp;" in raw "&amp;amp;" must not map to only part of the reference.
bool isPlainSourceRange(String html, int start, int end) =>
    _isVisibleSourceRange(html, start, end) &&
    !_htmlCharacterReference
        .allMatches(html)
        .any((reference) => reference.start < end && reference.end > start);

/// A `>` in a quoted attribute or comment is not a tag end. Ambiguous markup
/// uses the unchanged whole-line path without mapping decoded text to HTML.
bool _isVisibleSourceRange(String html, int start, int end) {
  var inTag = false;
  var inComment = false;
  String? quote;
  for (var i = 0; i < end; i++) {
    if (!inTag && !inComment && html.startsWith('<!--', i)) {
      inComment = true;
    } else if (!inTag && !inComment && html[i] == '<') {
      inTag = true;
    }
    if (i >= start && (inTag || inComment)) return false;
    if (inComment) {
      if (html.startsWith('-->', i)) {
        if (i + 2 >= start) return false;
        inComment = false;
        i += 2;
      }
    } else if (inTag) {
      final char = html[i];
      if (quote != null) {
        if (char == quote) quote = null;
      } else if (char == '"' || char == "'") {
        quote = char;
      } else if (char == '>') {
        inTag = false;
      }
    }
  }
  return !inTag && !inComment;
}

/// בשורה יש תגיות או ישויות, ולכן תצוגתה בספר שונה מקוד המקור.
bool hasRenderableMarkup(String html) =>
    html.contains('<') || _htmlCharacterReference.hasMatch(html);
