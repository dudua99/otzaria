// LOCAL LEDGER PROBE (load-launch) - never committed.
import 'dart:async';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter_bloc/flutter_bloc.dart';

final String? _dir = Platform.environment['LEDGER_DIR'];
RandomAccessFile? _f;

String ledgerFrames([int skip = 0, int n = 4]) {
  final lines = StackTrace.current.toString().split('\n');
  final out = <String>[];
  for (final l in lines) {
    if (l.contains('ledger_probe') || l.contains('dart:') || l.trim().isEmpty) continue;
    if (l.contains('package:bloc/') || l.contains('package:flutter_bloc/')) continue;
    out.add(l.replaceFirst(RegExp(r'^#\d+\s+'), '').trim());
    if (out.length >= n) break;
  }
  return out.join(' <- ');
}

void ledger(String kind, String what, [int us = 0, String extra = '']) {
  final dir = _dir;
  if (dir == null) return;
  try {
    _f ??= File('$dir/app-$pid-${Isolate.current.debugName ?? 'iso'}.tsv')
        .openSync(mode: FileMode.append);
    _f!.writeStringSync(
      '${DateTime.now().microsecondsSinceEpoch}\t$kind\t$us\t${what.replaceAll(RegExp(r'\s+'), ' ')}\t$extra\n',
    );
  } catch (_) {}
}

bool get ledgerOn => _dir != null;

ZoneSpecification ledgerZone() => ZoneSpecification(
  createTimer: (self, parent, zone, duration, f) {
    ledger('timer', '${duration.inMilliseconds}ms', 0, ledgerFrames());
    return parent.createTimer(zone, duration, f);
  },
  createPeriodicTimer: (self, parent, zone, period, f) {
    final creator = ledgerFrames();
    ledger('periodic', '${period.inMilliseconds}ms', 0, creator);
    var ticks = 0;
    return parent.createPeriodicTimer(zone, period, (t) {
      ticks++;
      final sw = Stopwatch()..start();
      f(t);
      ledger('tick', '${period.inMilliseconds}ms#$ticks', sw.elapsedMicroseconds, creator);
    });
  },
);

class LedgerHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    final client = super.createHttpClient(context);
    final creator = ledgerFrames();
    client.findProxy = (uri) {
      ledger('http', uri.toString(), 0, creator);
      return HttpClient.findProxyFromEnvironment(uri);
    };
    return client;
  }
}

class LedgerBlocObserver extends BlocObserver {
  LedgerBlocObserver(this.inner);
  final BlocObserver inner;
  @override
  void onCreate(BlocBase<dynamic> bloc) {
    ledger('blocCreate', bloc.runtimeType.toString());
    inner.onCreate(bloc);
  }

  @override
  void onEvent(Bloc<dynamic, dynamic> bloc, Object? event) {
    ledger('blocEvent', '${bloc.runtimeType}.${event.runtimeType}', 0, ledgerFrames(0, 2));
    inner.onEvent(bloc, event);
  }

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    ledger('blocChange', '${bloc.runtimeType}:${change.nextState.runtimeType}');
    inner.onChange(bloc, change);
  }

  @override
  void onTransition(Bloc<dynamic, dynamic> bloc, Transition<dynamic, dynamic> transition) =>
      inner.onTransition(bloc, transition);

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) =>
      inner.onError(bloc, error, stackTrace);

  @override
  void onClose(BlocBase<dynamic> bloc) {
    ledger('blocClose', bloc.runtimeType.toString());
    inner.onClose(bloc);
  }

  @override
  void onDone(Bloc<dynamic, dynamic> bloc, Object? event, [Object? error, StackTrace? stackTrace]) =>
      inner.onDone(bloc, event, error, stackTrace);
}
