import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';

import '../test_helpers/memory_cache_provider.dart';

void main() {
  test('cost of one ExternalSettingChanged round', () async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    final repo = SettingsRepository();
    final bloc = SettingsBloc(repository: repo, initialSettings: repo.readSettings(), ensureFontLoaded: (_) async {});
    Future<double> run(int n) async {
      final sw = Stopwatch()..start();
      for (var i = 0; i < n; i++) {
        bloc.add(const ExternalSettingChanged('unrelated_key'));
      }
      // let every handler run
      for (var i = 0; i < 20; i++) {
        await Future<void>.delayed(Duration.zero);
      }
      return sw.elapsedMicroseconds / n;
    }
    await run(2000);
    final us = await run(5000);
    final sw = Stopwatch()..start();
    for (var i = 0; i < 5000; i++) {
      repo.readSettings();
    }
    // ignore: avoid_print
    print('PROBE per event ${us.toStringAsFixed(1)} us; readSettings ${(sw.elapsedMicroseconds / 5000).toStringAsFixed(1)} us');
    await bloc.close();
  });
}
