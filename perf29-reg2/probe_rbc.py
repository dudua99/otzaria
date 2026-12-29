p='/home/user/perf/lib/find_ref/repository/reference_books_cache.dart'
s=open(p).read()
def R(old,new):
    global s
    assert old in s, old[:50]; s=s.replace(old,new,1)
def acc(k): return f"PerfT.us['{k}'] = (PerfT.us['{k}'] ?? 0) + __s0.elapsedMicroseconds; PerfT.n['{k}'] = (PerfT.n['{k}'] ?? 0) + 1; __s0..reset()..start();"
a=s.index("    final scanByRaw = <String, _QueryScan?>{};")
s=s[:a]+"    final __s0 = Stopwatch()..start();\n"+s[a:]
R("    _onCatalogScan?.call();\n","    _onCatalogScan?.call();\n    "+acc('sb:setup')+"\n")
R("    final masks = List<int>.filled(active.length, 0);\n","    "+acc('sb:aliasMatches')+"\n    final masks = List<int>.filled(active.length, 0);\n")
R("    _extraBooks?.call(\n      active,","    "+acc('sb:loop')+" PerfT.n['sb:queries'] = (PerfT.n['sb:queries'] ?? 0) + active.length;\n    _extraBooks?.call(\n      active,")
R("""    for (final scan in active) {
      scan.select(limit);
    }
    return ReferenceBookSearchBatch._(scanByRaw, exactTitleBookIds);""","""    for (final scan in active) {
      scan.select(limit);
    }
    """+acc('sb:extra+select')+"""
    return ReferenceBookSearchBatch._(scanByRaw, exactTitleBookIds);""")
R("""      // התאמת ראשי תיבות — המונחים כבר מנורמלים בעת טעינת הקאש.
      final normalizedAcronyms = _aliasesOf(book.id);""","""      // התאמת ראשי תיבות — המונחים כבר מנורמלים בעת טעינת הקאש.
      final __ab = Stopwatch()..start();
      final normalizedAcronyms = _aliasesOf(book.id);
      PerfT.n['mb:acronymTerms'] = (PerfT.n['mb:acronymTerms'] ?? 0) + (normalizedAcronyms?.length ?? 0);""")
R("""      if (matchRank != null) mask = _acronymMay;
    }

    // הכותרת בלי מילות קישור היא כינוי בכללים""","""      if (matchRank != null) mask = _acronymMay;
      PerfT.us['mb:acronymBranch'] = (PerfT.us['mb:acronymBranch'] ?? 0) + __ab.elapsedMicroseconds; PerfT.n['mb:acronymBranch'] = (PerfT.n['mb:acronymBranch'] ?? 0) + 1;
    }

    // הכותרת בלי מילות קישור היא כינוי בכללים""")
R("""      if (matchRank > 0 && scan.mayHaveAcronymMatch(book.id)) {
        titleAliasMatch = _exactAcronymMatch(book.id, scan.acronymQueries);""","""      if (matchRank > 0 && scan.mayHaveAcronymMatch(book.id)) {
        PerfT.n['mb:exactAcr'] = (PerfT.n['mb:exactAcr'] ?? 0) + 1;
        titleAliasMatch = _exactAcronymMatch(book.id, scan.acronymQueries);""")
R("    final q = scan.mq;\n    final mt = _matchTitles[book.id] ?? bookNameMatchForm(t);","    PerfT.n['mb:calls'] = (PerfT.n['mb:calls'] ?? 0) + 1;\n    final q = scan.mq;\n    final mt = _matchTitles[book.id] ?? bookNameMatchForm(t);")
R("""    if (matchRank != null) {
      scan.add(hit(matchRank, matchedTerm, hasAlias: exactAlias));
    }""","""    if (matchRank != null) {
      PerfT.n['mb:hits'] = (PerfT.n['mb:hits'] ?? 0) + 1;
      scan.add(hit(matchRank, matchedTerm, hasAlias: exactAlias));
    }""")
s="import 'package:otzaria/core/perf_t.dart';\n"+s
open(p,'w').write(s)
