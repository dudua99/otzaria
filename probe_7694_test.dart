// Local-only real-library probe for #7694 (never committed).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/find_ref/repository/find_ref_factory.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tour/models/tour_steps.dart';

const _out = String.fromEnvironment('OUT');

void _note(String s) {
  // ignore: avoid_print
  print('[PROBE] $s');
  File(_out).writeAsStringSync('$s\n', mode: FileMode.append);
}

const queries = [
  'תורת הבית ז ג',
  'תורת הבית בית ז שער ג',
  'תורת הבית בית שביעי שער שלישי',
  'תורת הבית שער שלישי',
  'תורת הבית הארוך ז ג',
  'תורת הבית הקצר ב א',
  'תורת הבית בית שביעי השער השלישי',
  'חובות הלבבות שער ג',
  'חובות הלבבות שער שלישי',
  'מורה נבוכים חלק ב',
  'שערי תשובה שער ג',
];

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  testWidgets('probe 7694', timeout: Timeout.none, (tester) async {
    app.main(const <String>[]);
    final end = DateTime.now().add(const Duration(minutes: 3));
    while (find.byType(App).evaluate().isEmpty && DateTime.now().isBefore(end)) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    for (var i = 0; i < 50; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    final repo = buildFindRefRepository();
    for (final q in queries) {
      final results = await tester.runAsync(() => repo.findRefs(q));
      _note('Q "$q" -> ${results!.take(5).map((r) => r.reference).toList()}');
    }
    _note('done');
  });
}
