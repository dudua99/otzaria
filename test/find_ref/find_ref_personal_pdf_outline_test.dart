import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/find_ref/repository/find_ref_db_isolate.dart';
import 'package:otzaria/find_ref/repository/find_ref_repository.dart';
import 'package:otzaria/utils/text/find_ref_text_matching.dart';

class _MockDataRepository extends Mock implements DataRepository {}

/// issue #8237: איתור מוצא סימניות (outline) של PDF גם בספר אישי מהמסד,
/// כמו ב-PDF של הספרייה.
void main() {
  const pdfPath = 'c:/books/mishna_berura.pdf';
  final pdfBook = (
    id: 31,
    title: 'משנה ברורה',
    filePath: pdfPath,
    fileType: 'pdf',
    orderIndex: 1.0,
    folderTitles: const <String>[],
  );
  const rawOutline = ['משנה ברורה', 'סימן א', 'סימן ב', 'סימן קכח'];
  final outline = [
    for (var i = 0; i < rawOutline.length; i++)
      (normalizeForFindRefMatch(rawOutline[i]), rawOutline[i], i * 10 + 1),
  ];

  late List<String> outlineRequests;

  FindRefRepository buildRepo({
    String fileType = 'pdf',
    int copies = 1,
    Future<void> Function()? beforeOutline,
  }) => FindRefRepository(
    dataRepository: _MockDataRepository(),
    isReferenceBooksCacheLoaded: () => true,
    warmUpReferenceBooksCache: () async {},
    searchReferenceBooks: (_, {limit = 50}) => const [],
    getTocEntriesForReference: (_, _, {queryTokens}) async => const [],
    getAllUserBooks: () async => [
      for (var i = 0; i < copies; i++)
        (
          id: pdfBook.id + i,
          title: pdfBook.title,
          filePath: i == 0 ? pdfBook.filePath : 'c:/books/copy_$i.pdf',
          fileType: fileType,
          orderIndex: pdfBook.orderIndex + i,
          folderTitles: pdfBook.folderTitles,
        ),
    ],
    getUserBookTocEntries: (_, _, {queryTokens}) async => const [],
    getPdfOutlineEntries: (path) async {
      outlineRequests.add(path);
      await beforeOutline?.call();
      return outline;
    },
  );

  setUp(() => outlineRequests = []);

  test('שם הסימנייה ב-PDF אישי מחזיר את הסימנייה ואת העמוד שלה', () async {
    final results = await buildRepo().findRefs(
      'משנה ברורה סימן קכח',
      includePersonalBooks: true,
    );
    final hit = results.where((r) => r.reference == 'משנה ברורה סימן קכח');
    expect(hit, hasLength(1), reason: '${results.map((r) => r.reference)}');
    expect(hit.single.segment, 31);
    expect(hit.single.isPdf, isTrue);
    expect(hit.single.filePath, pdfPath);
    expect(hit.single.bookId, pdfBook.id);
    expect(outlineRequests, [pdfPath]);
  });

  test('סימנייה שלא מתאימה לזנב אינה מוחזרת', () async {
    final refs = (await buildRepo().findRefs(
      'משנה ברורה סימן ב',
      includePersonalBooks: true,
    )).map((r) => r.reference).toList();
    expect(refs, contains('משנה ברורה סימן ב'));
    expect(refs, isNot(contains('משנה ברורה סימן קכח')));
    expect(refs, isNot(contains('משנה ברורה סימן א')));
  });

  test('בלי זנב — רק הספר, בלי לקרוא את ה-outline', () async {
    final refs = (await buildRepo().findRefs(
      'משנה ברורה',
      includePersonalBooks: true,
    )).map((r) => r.reference).toList();
    expect(refs, ['משנה ברורה']);
    expect(outlineRequests, isEmpty);
  });

  test('ספר אישי שאינו PDF אינו פונה ל-outline', () async {
    await buildRepo(fileType: 'txt').findRefs(
      'משנה ברורה סימן קכח',
      includePersonalBooks: true,
    );
    expect(outlineRequests, isEmpty);
  });

  test('הרבה PDF אישיים באותו שם: מספר הקבצים שנקראים חסום', () async {
    await buildRepo(copies: 200).findRefs(
      'משנה ברורה סימן קכח',
      includePersonalBooks: true,
    );
    expect(
      outlineRequests.length,
      lessThanOrEqualTo(FindRefRepository.maxSecondaryTocLookups),
    );
  });

  test('שאילתה שבוטלה אינה קוראת קבצים נוספים', () async {
    final entered = Completer<void>();
    final gate = Completer<void>();
    final repo = buildRepo(
      copies: 20,
      beforeOutline: () {
        if (!entered.isCompleted) entered.complete();
        return gate.future;
      },
    );
    final old = expectLater(
      repo.findRefs('משנה ברורה סימן קכח', includePersonalBooks: true),
      throwsA(isA<FindRefQueryCancelled>()),
    );
    await entered.future;
    repo.cancelPendingSearch();
    gate.complete();
    await old;
    expect(outlineRequests, hasLength(1));
  });
}
