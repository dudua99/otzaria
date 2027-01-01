import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/utils/text/copy_utils.dart';

void main() {
  test('bench', () {
    final plain = StringBuffer();
    final html = StringBuffer();
    for (var i = 0; i < 1000; i++) {
      plain.write('ויאמר יהוה אל משה לאמר דבר אל בני ישראל $i\n');
      html.write('<b>ויאמר</b> יהוה <i>אל</i> משה <span class="c">לאמר</span> דבר אל בני ישראל $i<br>');
    }
    final p = plain.toString().replaceAll('\n', ' ');
    final h = html.toString();
    final times = <int>[];
    for (var r = 0; r < 25; r++) {
      final sw = Stopwatch()..start();
      CopyUtils.applyCopyPreferencesForClipboard(plainText: p, htmlText: h, replaceHolyNames: true);
      times.add(sw.elapsedMicroseconds);
    }
    times.sort();
    final res = CopyUtils.applyCopyPreferencesForClipboard(plainText: p, htmlText: h, replaceHolyNames: true);
    // ignore: avoid_print
    print('MEDIAN_US ${times[12]} htmlKept=${res.htmlText != res.plainText} len=${res.htmlText.length}');
  });
}
