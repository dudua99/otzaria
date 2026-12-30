// Writes the documents a full index build of Otzaria's format feeds
// (IndexOptions(positions, keepMarks, textParts): footnotes laid out as Otzaria does, what
// Otzaria builds) for a seforim.db, one line per document, for the parity
// check against Kitvei HaKodesh's C# builder (kitveihakodesh/demo
// `otzaria-feed`, dev/otzaria-shared-index/check.py):
//   fingerprint <tab> <fp> <tab> notes <tab> 0|1
//   <line id> <tab> <position> <tab> <book id> <tab> <scope key> <tab> <no-cross 0|1> <tab> <base64 of the indexed text's UTF-8>
//   lines <tab> <count>
// Usage: dart run bin/otzaria_feed.dart <seforim.db> <out file> [max books]
import 'dart:convert';
import 'dart:io';

import 'package:otzaria_search/scope_keys.dart';
import 'package:otzaria_search/seforim_db_sqlite.dart';

void main(List<String> args) {
  final db = SeforimDb.opener(args[0])();
  final out = File(args[1]).openSync(mode: FileMode.write);
  final maxBooks = args.length > 2 ? int.parse(args[2]) : 0;
  try {
    db.checkNoteIds();
    out.writeStringSync('fingerprint\t${db.fingerprint()}\tnotes\t${db.hasNotes ? 1 : 0}\n');
    final rule = ScopeKeyRule(committedScopeOf: (_) => null, committedScopeBefore: (_, __) => null);
    var position = 0, books = 0;
    for (final bookId in fedBookOrder(db, null, true)) {
      if (maxBooks > 0 && books++ >= maxBooks) break;
      for (final d in bookLineDocuments(db, bookId, position, textParts: true, mayHaveNotes: db is! OwnBooksSource || (db as OwnBooksSource).bookHasNotes(bookId))) {
        position++;
        final key = rule.next(d.lineId, d.bookId, d.position, d.text, anchor: d.sectionOf, given: d.scopeKey);
        final text = base64.encode(utf8.encode(d.indexedText));
        out.writeStringSync('${d.lineId}\t${d.position}\t${d.bookId}\t$key\t${d.noCross ? 1 : 0}\t$text\n');
      }
    }
    out.writeStringSync('lines\t$position\n');
  } finally {
    out.closeSync();
    db.close();
  }
}
