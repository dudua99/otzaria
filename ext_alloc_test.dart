import 'dart:developer';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/attached_libraries/repository/external_link_core.dart';
import 'package:otzaria/utils/text/ref_key.dart';
import 'package:vm_service/vm_service.dart' as vms;
import 'package:vm_service/vm_service_io.dart';

import '../helpers/seforim_fixture_db.dart';

const n = 40000;

Future<int> _runWorker(String a, List<ExternalTargetDb> t) =>
    Isolate.run(() => _worker((a, t)));

int _worker((String, List<ExternalTargetDb>) args) {
  var c = 0;
  readResolvedExternalLinks(
    source: (path: args.$1, untrusted: true, immutable: false),
    sourceWireKey: 'att',
    targets: args.$2,
    onRow: (_) => c++,
  );
  return c;
}


List<String> refs() => [
  for (var i = 0; i < n; i++)
    switch (i % 4) {
      0 => 'בראשית א, ${i % 3 == 0 ? 'ב' : 'ג'}',
      1 => 'בראשית ${['ב', 'יג', 'קכ'][i % 3]}.',
      2 => 'בראשית ${['ג', 'כד', 'קיא'][i % 3]}:, א',
      _ => 'בראשית פרק ${['א', 'ב'][i % 2]} פסוק ${['א', 'ב', 'ג'][i % 3]}',
    },
];

Future<int> allocated(vms.VmService svc, String id, void Function() work) async {
  await svc.getAllocationProfile(id, gc: true, reset: true);
  final before = await svc.getAllocationProfile(id);
  int sum(vms.AllocationProfile p) =>
      p.members!.fold<int>(0, (a, m) => a + (m.accumulatedSize ?? 0));
  work();
  final after = await svc.getAllocationProfile(id, gc: true);
  return sum(after) - sum(before);
}

void main() {
  late Directory dir;
  late String official;
  late String attached;
  vms.VmService? svc;
  String id = "";

  setUpAll(() async {
    dir = Directory.systemTemp.createTempSync('ext8280');
    official = SeforimFixtureDb.create(dir, SeforimFixtureVariant.full);
    SeforimFixtureDb.fillLineRef(official);
    final sub = Directory('${dir.path}/att')..createSync();
    attached = SeforimFixtureDb.create(sub, SeforimFixtureVariant.full);
    final r = refs();
    SeforimFixtureDb.addExternalLinks(attached, [
      for (var i = 0; i < n; i++)
        (
          sourceBookId: SeforimFixtureIds.rashiId,
          sourceLineIndex: i % 2,
          targetSource: 'official',
          targetTitle: SeforimFixtureIds.bereshitTitle,
          targetRef: r[i],
          targetLineIndex: null,
          connectionType: 'SOURCE',
        ),
    ]);
  });

  List<ExternalTargetDb> targets() => [
    (
      wireKey: 'official',
      slug: null,
      target: (path: official, untrusted: false, immutable: false),
      version: '1',
    ),
  ];

  var resolved = 0;
  void sync() {
    resolved = 0;
    readResolvedExternalLinks(
      source: (path: attached, untrusted: true, immutable: false),
      sourceWireKey: 'att',
      targets: targets(),
      onRow: (_) => resolved++,
    );
  }

  test(skip: true, 'allocations', () async {
    sync();
    final r = refs();
    for (var k = 0; k < 2; k++) {
      final sw = Stopwatch()..start();
      final whole = await allocated(svc!, id, sync);
      final t1 = sw.elapsedMilliseconds;
      final tok = await allocated(svc!, id, () {
        for (final ref in r) {
          final key = buildLineRefKey(ref, [SeforimFixtureIds.bereshitTitle]);
          if (key != null) refKeyTokens(key);
        }
      });
      print('RESULT rows=$n resolved=$resolved sync_bytes_per_row=${whole ~/ n} '
          'refkey_bytes_per_row=${tok ~/ n} sync_ms=$t1');
    }
  });

  test(timeout: const Timeout(Duration(minutes: 5)), 'ui pause', () async {
    Future<int> maxGap(Future<void>? worker) async {
      var maxUs = 0;
      final sw = Stopwatch()..start();
      var last = sw.elapsedMicroseconds;
      var done = false;
      worker?.then((_) => done = true);
      final end = sw.elapsedMilliseconds + 4000;
      var sink = 0;
      while ((worker == null && sw.elapsedMilliseconds < end) ||
          (worker != null && !done)) {
        final l = <Object>[];
        for (var i = 0; i < 64; i++) {
          l.add([i, 'x$i']);
        }
        sink += l.length;
        final now = sw.elapsedMicroseconds;
        if (now - last > maxUs) maxUs = now - last;
        last = now;
        if (sink % 4096 == 0) await Future<void>.delayed(Duration.zero);
      }
      return maxUs;
    }

    final keep = [for (var i = 0; i < 3000000; i++) ['line $i', i, <int>[i]]];
    final a = attached, t = targets();
    print('RESULT ui_max_gap_us idle=${await maxGap(null)}');
    for (var k = 0; k < 3; k++) {
      final g = await maxGap(_runWorker(a, t));
      print('RESULT ui_max_gap_us with_sync=$g keep=${keep.length}');
      print('RESULT ui_max_gap_us idle_again=${await maxGap(null)}');
    }
  });
}
