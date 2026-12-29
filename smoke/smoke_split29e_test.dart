// Smoke for split29e (local only, never committed): the real app starts under
// Xvfb, then the HTML/EPUB/ODT/RTF converters run inside the app binary.
import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/utils/file/document_converter.dart';
import 'package:otzaria/utils/file/document_format.dart';

const _ns =
    'xmlns:office="urn:oasis:names:tc:opendocument:xmlns:office:1.0" '
    'xmlns:text="urn:oasis:names:tc:opendocument:xmlns:text:1.0" '
    'xmlns:style="urn:oasis:names:tc:opendocument:xmlns:style:1.0" '
    'xmlns:fo="urn:oasis:names:tc:opendocument:xmlns:xsl-fo-compatible:1.0" '
    'xmlns:table="urn:oasis:names:tc:opendocument:xmlns:table:1.0" '
    'xmlns:draw="urn:oasis:names:tc:opendocument:xmlns:drawing:1.0" '
    'xmlns:xlink="http://www.w3.org/1999/xlink"';
final _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAAC0lEQVR42mNkYAAAAAYAAjCB0C8AAAAASUVORK5CYII=',
);

Uint8List _zip(Map<String, List<int>> files) {
  final archive = Archive();
  files.forEach((n, b) => archive.addFile(ArchiveFile(n, b.length, b)));
  return Uint8List.fromList(ZipEncoder().encode(archive));
}

Uint8List _odt() => _zip({
  'mimetype': utf8.encode('application/vnd.oasis.opendocument.text'),
  'META-INF/manifest.xml': utf8.encode('<manifest/>'),
  'styles.xml': utf8.encode(
    '<?xml version="1.0"?><office:document-styles $_ns><office:styles>'
    '<style:style style:name="Heading_20_1" style:family="paragraph"/>'
    '<style:style style:name="B" style:family="text"><style:text-properties fo:font-weight="bold" fo:color="#aa0000" style:text-underline-style="dotted"/></style:style>'
    '</office:styles></office:document-styles>',
  ),
  'content.xml': utf8.encode(
    '<?xml version="1.0"?><office:document-content $_ns><office:automatic-styles>'
    '<style:style style:name="P1" style:family="paragraph" style:parent-style-name="Heading_20_1"><style:paragraph-properties fo:text-align="center"/></style:style>'
    '</office:automatic-styles><office:body><office:text>'
    '<text:p text:style-name="P1">כותרת</text:p>'
    '<text:p>שלום <text:span text:style-name="B">עולם</text:span><text:note text:note-class="footnote"><text:note-body><text:p>הערה</text:p></text:note-body></text:note></text:p>'
    '<text:list><text:list-item><text:p>א</text:p></text:list-item><text:list-item><text:p>ב</text:p></text:list-item></text:list>'
    '<table:table><table:table-row><table:table-cell><text:p>תא</text:p></table:table-cell></table:table-row></table:table>'
    '<draw:frame><draw:image xlink:href="Pictures/a.png"/></draw:frame>'
    '</office:text></office:body></office:document-content>',
  ),
  'Pictures/a.png': _png,
});

Uint8List _epub() => _zip({
  'META-INF/container.xml': utf8.encode(
    '<?xml version="1.0"?><container version="1.0" xmlns="urn:oasis:names:tc:opendocument:xmlns:container"><rootfiles><rootfile full-path="OEBPS/content.opf" media-type="application/oebps-package+xml"/></rootfiles></container>',
  ),
  'OEBPS/content.opf': utf8.encode(
    '<?xml version="1.0"?><package xmlns="http://www.idpf.org/2007/opf" version="3.0" unique-identifier="u"><metadata xmlns:dc="http://purl.org/dc/elements/1.1/"><dc:identifier id="u">x</dc:identifier><dc:title>ספר</dc:title></metadata>'
    '<manifest><item id="nav" href="nav.xhtml" media-type="application/xhtml+xml" properties="nav"/><item id="c0" href="c0.xhtml" media-type="application/xhtml+xml"/><item id="img" href="i.png" media-type="image/png" properties="cover-image"/></manifest>'
    '<spine><itemref idref="c0"/></spine></package>',
  ),
  'OEBPS/nav.xhtml': utf8.encode(
    '<html xmlns="http://www.w3.org/1999/xhtml" xmlns:epub="http://www.idpf.org/2007/ops"><body><nav epub:type="toc"><ol><li><a href="c0.xhtml#s1">פרק</a></li></ol></nav></body></html>',
  ),
  'OEBPS/c0.xhtml': utf8.encode(
    '<html xmlns="http://www.w3.org/1999/xhtml" xmlns:epub="http://www.idpf.org/2007/ops"><body><p id="s1">טקסט<a epub:type="noteref" href="#n1">1</a></p><img src="i.png"/><aside epub:type="footnote" id="n1"><p>הערה</p></aside><table><tr><td>תא</td></tr></table><ul><li>א</li></ul></body></html>',
  ),
  'OEBPS/i.png': _png,
});

final _html = utf8.encode(
  '<html dir="rtl"><head><meta charset="windows-1255"><style></style></head><body>'
  '<h1 style="text-align:center">כותרת</h1><p style="color:#a00;text-decoration:underline dotted #0a0">שלום <b>עולם</b></p>'
  '<ol type="a"><li>א</li><li>ב</li></ol><table><tr><td style="background:#eee">תא</td></tr></table>'
  '<img src="data:image/png;base64,${base64Encode(_png)}"></body></html>',
);

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  final errors = <String>[];
  testWidgets('split29e smoke', (tester) async {
    final old = FlutterError.onError;
    FlutterError.onError = (d) {
      errors.add(d.exceptionAsString());
      old?.call(d);
    };
    app.main(const <String>[]);
    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(milliseconds: 500));
    }
    final texts = find.byType(Text).evaluate().length;
    // ignore: avoid_print
    print('SMOKE app up, Text widgets: $texts');
    for (final (name, bytes, format) in [
      ('html', Uint8List.fromList(_html), DocumentFormat.html),
      ('epub', _epub(), DocumentFormat.epub),
      ('odt', _odt(), DocumentFormat.odt),
    ]) {
      final out = convertDocumentBytesSync(bytes, 'ספר', format: format);
      // ignore: avoid_print
      print('SMOKE $name lines=${out.split('\n').length} sha=${sha256.convert(utf8.encode(out))}');
      // ignore: avoid_print
      print('SMOKE $name out=${jsonEncode(out.length > 600 ? out.substring(0, 600) : out)}');
    }
    // ignore: avoid_print
    print('SMOKE FLUTTER ERRORS ${errors.length}');
    for (final e in errors) {
      // ignore: avoid_print
      print('FLUTTER ERROR: $e');
    }
    FlutterError.onError = old;
  });
}
