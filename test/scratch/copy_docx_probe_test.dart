import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_display/text_display_exports.dart';
import 'package:otzaria/text_book/view/selection/selected_text_copy.dart';
import 'package:otzaria/utils/file/document_converter.dart';
import 'package:otzaria/utils/file/document_format.dart';
import 'package:otzaria/utils/text/copy_utils.dart';
import 'package:otzaria/utils/text/text_manipulation.dart';

Uint8List docx(String body) {
  final xml = '<?xml version="1.0" encoding="UTF-8"?><w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:body>$body</w:body></w:document>';
  final b = utf8.encode(xml);
  final a = Archive()..addFile(ArchiveFile('word/document.xml', b.length, b));
  return Uint8List.fromList(ZipEncoder().encode(a));
}

String run(String t, [String rpr = '']) => '<w:r><w:rPr>$rpr</w:rPr><w:t xml:space="preserve">$t</w:t></w:r>';

void main() {
  test('probe', () async {
    final body = [
      '<w:p><w:pPr><w:pStyle w:val="Heading2"/></w:pPr>${run('כותרת')}</w:p>',
      '<w:p>${run('רגיל ')}${run('מודגש', '<w:b/>')}${run(' ו')}${run('נטוי', '<w:i/>')}${run(' ו')}${run('קו', '<w:u w:val="single"/>')}${run(' סוף')}</w:p>',
      '<w:p>${run('צבע ')}${run('אדום', '<w:color w:val="FF0000"/>')}${run(' ו')}${run('מרקר', '<w:highlight w:val="yellow"/>')}${run(' ו')}${run('גדול', '<w:sz w:val="48"/>')}${run(' סוף')}</w:p>',
    ].join();
    final text = convertDocumentBytesSync(docx(body), 'ספר', format: DocumentFormat.docx);
    final lines = text.split('\n');
    for (var i = 0; i < lines.length; i++) { print('L$i: ${lines[i]}'); }
    Future<void> copy(String label, String plain, int s, int e) async {
      final st = TextBookLoaded(book: TextBook(title: 'ספר'), showLeftPane: false, content: lines, fontSize: 18, showSplitView: false, showPageShapeView: false, activeCommentators: const [], commentatorGroups: const [], availableCommentators: const [], links: const [], linksByLine: const {}, tableOfContents: const [], removeNikud: false, visibleIndices: const [0], selectedIndex: s, searchText: '');
      final c = await buildSelectedTextCopy(plainText: plain, selectedIndex: s, selectionLineStart: s, selectionLineEnd: e, sourceContent: lines, textBookState: st, settingsState: SettingsState.initial().copyWith(copyWithHeaders: 'book_name'), copyTarget: TextTarget.body);
      print('[$label] html=${c!.htmlText}');
      print('[$label] styled=${CopyUtils.buildStyledHtml(htmlText: c.htmlText, fontFamily: 'X', fontSize: 16)}');
    }
    final p1 = stripHtmlIfNeeded(lines[2]);
    final p2 = stripHtmlIfNeeded(lines[3]);
    await copy('a', 'מודגש ונטוי', 2, 2);
    await copy('a2', 'אדום ומרקר', 3, 3);
    await copy('b', p2, 3, 3);
    await copy('c', '$p1\n$p2', 2, 3);
  });
}
