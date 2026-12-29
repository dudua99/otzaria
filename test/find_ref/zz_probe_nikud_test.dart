import 'package:flutter_test/flutter_test.dart';

import 'support/seeded_reference_library.dart';

void main() {
  tearDown(resetSeededLibrary);
  test('probe', () async {
    seedLibrary(const [
      (
        id: 302,
        title: 'משנה תורה, הלכות תפילה וברכת כהנים',
        acronyms: ['רמב"ם', 'רמב"ם הלכות תפילה וברכת כהנים'],
      ),
      (id: 258, title: 'ויקרא רבה', acronyms: ['ויק"ר']),
      (id: 1, title: 'בראשית', acronyms: <String>[]),
    ]);
    final repo = buildFindRefRepo(
      tocEntries: {
        1: [
          {'reference': 'בראשית פרק ג', 'segment': 30, 'level': 2},
        ],
      },
    );
    for (final q in [
      'ויקרא רבה',
      'וַיִּקְרָא רַבָּה',
      'בראשית',
      'בְּרֵאשִׁית',
      'בְּרֵאשִׁ֖ית',
      'בראשית פרק ג',
      'בְּרֵאשִׁית פֶּרֶק ג',
      'רמב"ם ברכת כהנים',
      'רַמְבַּ"ם בִּרְכַּת כֹּהֲנִים',
    ]) {
      final r = await repo.findRefs(q);
      // ignore: avoid_print
      print(
        'FR q=$q -> ${r.map((x) => '${x.title}|${x.reference}').take(3).toList()}',
      );
    }
  });
}
