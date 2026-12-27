import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tools/aramaic_dictionary/aramaic_dictionary_screen.dart';
import 'package:otzaria/tools/dictionary/repository/dictionary_lookup_repository.dart';
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('eq', () async {
    final repo = DictionaryLookupRepository();
    await repo.ensureAramaicLoaded();
    final m = mergeAramaicMatches(buildAramaicRows(repo.getAllAramaicEntries(), repo.getAramaicNormalizedKeys()))
      ..sort((a, b) => a['aramaicPlain']!.compareTo(b['aramaicPlain']!));
    final s = m.map((e) => '${e['aramaic']}\t${e['hebrew']}').join('\n');
    print('OLD n=${m.length} sha=${sha256.convert(utf8.encode(s))}');
  });
}
