import 'dart:async';
import 'dart:isolate';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/search_engine_gateway.dart';
import 'package:otzaria/search/seforim/seforim_backend.dart';

import '../../support/search_engine_test_init.dart';
import '../../support/seforim_test_library.dart';

/// Every form within two edits of [word] of the kinds a big library holds:
/// two letters replaced, or one letter added and one replaced.
List<String> _neighbours(String word) {
  const letters = 'אבגדהוזחטיכלמנסעפצקרשת';
  final out = <String>{};
  for (var i = 0; i < word.length; i++) {
    for (var j = i + 1; j < word.length; j++) {
      for (final a in letters.split('')) {
        for (final b in letters.split('')) {
          out.add(
            word.substring(0, i) +
                a +
                word.substring(i + 1, j) +
                b +
                word.substring(j + 1),
          );
        }
      }
    }
  }
  for (var i = 0; i <= word.length; i++) {
    for (final a in letters.split('')) {
      final longer = word.substring(0, i) + a + word.substring(i);
      for (var j = 0; j < longer.length; j++) {
        for (final b in letters.split('')) {
          out.add(longer.substring(0, j) + b + longer.substring(j + 1));
        }
      }
    }
  }
  return out.toList();
}

void _ping(SendPort port) =>
    Timer.periodic(const Duration(milliseconds: 5), (_) => port.send(null));

/// Issue #8566: the window froze for 11.4 s when the results of a six-word
/// fuzzy search arrived. The reader's highlight pattern is prepared then, on
/// the UI isolate, from every index term each word matched (up to 50,000 per
/// word), and deduplicating those terms was quadratic.
Future<void> main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final ready = await tryInitSearchEngine();

  const query = 'שמעון יוחנן אלעזר יהודה נחמיה זכריה';
  group('six fuzzy words of about 16,000 index terms each', () {
    late SeforimTestLibrary fixture;
    setUpAll(() async {
      final words = [for (final w in query.split(' ')) ..._neighbours(w)];
      fixture = await SeforimTestLibrary.create([
        TestLibraryBook(1, 'ספר', [
          for (var i = 0; i < words.length; i += 200)
            words.sublist(i, (i + 200).clamp(0, words.length)).join(' '),
        ]),
      ]);
    });
    tearDownAll(() => fixture.dispose());

    test(
      'preparing the highlight of a six-word fuzzy search does not stall the UI isolate',
      () async {
        final ops = await SeforimBackend.instance.operations();
        // a second isolate pings the UI isolate every 5 ms; the longest gap
        // between pings it answered is the longest stall
        final pings = ReceivePort();
        final total = Stopwatch()..start();
        var longest = Duration.zero;
        var last = Duration.zero;
        pings.listen((_) {
          final now = total.elapsed;
          if (now - last > longest) longest = now - last;
          last = now;
        });
        final pinger = await Isolate.spawn(_ping, pings.sendPort);
        final prepared = await ops.primeReaderHighlightPattern(
          SearchEngineRequest(
            query: query,
            facets: const ['/'],
            searchMode: SearchMode.fuzzy,
            distance: 2,
            cancelRequestId: LexicalSearchRequestIds.next(),
          ),
          SearchQuerySemantics.regular,
        );
        // the ping queued during a stall is handled after the prime's own
        // continuation: let it arrive
        await Future<void>.delayed(const Duration(milliseconds: 100));
        pinger.kill();
        pings.close();
        expect(prepared, isTrue);
        // quadratic: about 8 s here; linear: a few hundred ms
        expect(
          longest,
          lessThan(const Duration(seconds: 3)),
          reason: '$longest',
        );
      },
      timeout: const Timeout(Duration(minutes: 5)),
    );
  }, skip: ready ? false : searchEngineSkipReason);
}
