import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final url in [
    'otzaria://book?bookId=12&line=3',
    'otzaria://open/book/2156',
    'https://otzaria://open/book/2156',
  ]) {
    test('label=url "$url" then typing', () {
      final c = quill.QuillController.basic();
      c.replaceText(0, 0, 'הערה ', const TextSelection.collapsed(offset: 5));
      final i = c.selection.baseOffset;
      c.replaceText(i, 0, url, TextSelection.collapsed(offset: i + url.length));
      c.formatText(i, url.length, quill.LinkAttribute(url));
      var at = i + url.length;
      for (final ch in ' המשך\nשורה'.split('')) {
        c.replaceText(at, 0, ch, TextSelection.collapsed(offset: at + 1));
        at++;
      }
      // second kind: user pastes the url as plain text and types a space
      final at2 = c.document.length - 1;
      c.replaceText(at2, 0, ' $url', TextSelection.collapsed(offset: at2 + url.length + 1));
      c.replaceText(at2 + url.length + 1, 0, ' ', TextSelection.collapsed(offset: at2 + url.length + 2));
      c.replaceText(at2 + url.length + 2, 0, 'סוף', TextSelection.collapsed(offset: at2 + url.length + 5));
      print('RR7254 $url -> ${jsonEncode(c.document.toDelta().toJson())}');
    });
  }
}
