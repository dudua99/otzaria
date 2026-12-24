"""Mutation run for btn-comm3: replace one condition at a time with `true`, run the tests, restore."""
import subprocess, sys, os
F = 'lib/text_book/bloc/text_book_bloc.dart'
orig = open(F).read()
muts = [
 ('!_isLoadingLinks &&\n        _pendingLinksReload == null', 'true &&\n        _pendingLinksReload == null'),
 ('_pendingLinksReload == null &&\n        _pendingForceLoadIndices == null &&\n        _loadedLinksBookTitle == bookTitle', 'true &&\n        _pendingForceLoadIndices == null &&\n        _loadedLinksBookTitle == bookTitle'),
 ('_pendingForceLoadIndices == null &&\n        _loadedLinksBookTitle == bookTitle', 'true &&\n        _loadedLinksBookTitle == bookTitle'),
 ('_loadedLinksBookTitle == bookTitle &&\n        _loadedLinksTargetBookTitlesSignature ==\n            _allTargetBookTitlesSignature &&', 'true &&\n        _loadedLinksTargetBookTitlesSignature ==\n            _allTargetBookTitlesSignature &&'),
 ('_loadedLinksTargetBookTitlesSignature ==\n            _allTargetBookTitlesSignature &&\n        applied?.signature', 'true &&\n        applied?.signature'),
 ('applied?.signature == _allTargetBookTitlesSignature &&\n        start != null', 'true &&\n        start != null'),
 ('applied?.bounds == (start: start, end: end) &&', 'true &&'),
 ('window.start >= start &&\n        window.end <= end;', 'true &&\n        window.end <= end;'),
 ('window.start >= start &&\n        window.end <= end;', 'window.start >= start &&\n        true;'),
 ('if (!currentState.linksLoading &&\n        !currentState.awaitingInitialLinks', 'if (true &&\n        !currentState.awaitingInitialLinks'),
 ('!currentState.awaitingInitialLinks &&\n        event.indices.isNotEmpty', 'true &&\n        event.indices.isNotEmpty'),
]
tests = sys.argv[1:]
out = open('/tmp/w/mutation.txt', 'w')
try:
    for i, (a, b) in enumerate(muts):
        assert orig.count(a) == 1, (i, orig.count(a))
        open(F, 'w').write(orig.replace(a, b))
        r = subprocess.run(['flutter', 'test', *tests], capture_output=True, text=True)
        last = [l for l in r.stdout.splitlines() if l.strip()][-1:] 
        res = 'KILLED' if r.returncode != 0 else 'SURVIVED'
        out.write(f'{i}\t{res}\t{a.splitlines()[0].strip()} -> true\t{last}\n'); out.flush()
finally:
    open(F, 'w').write(orig)
