// Local-only probe for #7050 (never committed): library emissions at startup
// with an attached library (link + mergeIntoLibrary).
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/attached_libraries/models/attached_library.dart';
import 'package:otzaria/attached_libraries/repository/attached_libraries_repository.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/library/bloc/library_bloc.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:path/path.dart' as p;

import '../test/helpers/seforim_fixture_db.dart';

const _dir = String.fromEnvironment('SHOTS_DIR', defaultValue: '/tmp/probe');
final _sw = Stopwatch()..start();

void _note(String s) {
  final line = '[PROBE ${_sw.elapsedMilliseconds}ms] $s';
  // ignore: avoid_print
  print(line);
  File('$_dir/log.txt').writeAsStringSync('$line\n', mode: FileMode.append);
}

class _Obs extends BlocObserver {
  _Obs(this.prev);
  final BlocObserver prev;
  @override
  void onEvent(Bloc bloc, Object? event) {
    if (bloc is LibraryBloc) _note('LibraryBloc event ${event.runtimeType} $event');
    prev.onEvent(bloc, event);
  }

  @override
  void onChange(BlocBase bloc, Change change) => prev.onChange(bloc, change);
  @override
  void onTransition(Bloc bloc, Transition t) => prev.onTransition(bloc, t);
  @override
  void onError(BlocBase bloc, Object e, StackTrace s) => prev.onError(bloc, e, s);
  @override
  void onCreate(BlocBase bloc) => prev.onCreate(bloc);
  @override
  void onClose(BlocBase bloc) => prev.onClose(bloc);
}

String _lib(AttachedLibrary l) =>
    '${l.slug} status=${l.status.name} mode=${l.mode.name} placement=${l.placement.name} '
    'fp=${l.fingerprint?.size}/${l.fingerprint?.modifiedMs}/${l.fingerprint?.dbVersion} '
    'usp=${l.updateSourceProbed} rfp=${l.rootFolderProbed} books=${l.bookCount} imm=${l.immutable}';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('7050 probe', timeout: Timeout.none, (tester) async {
    Directory(_dir).createSync(recursive: true);
    _note('---- run start');
    final sub = AttachedLibrariesRepository.instance.changes.listen(
      (s) => _note('attached changes $s'),
    );
    app.main(const <String>[]);
    while (find.byType(App).evaluate().isEmpty) {
      await tester.pump(const Duration(milliseconds: 20));
    }
    Bloc.observer = _Obs(Bloc.observer);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    _note('App up; root=${await AppPaths.getDataRootPath()}');
    final ctx = tester.element(find.byType(App));
    LibraryBloc? bloc;
    Object? lastLib;
    bool? lastLoading;
    var emissions = 0;
    for (final l in AttachedLibrariesRepository.instance.libraries) {
      _note('attached at start: ${_lib(l)}');
    }
    final end = _sw.elapsedMilliseconds + 15000;
    while (_sw.elapsedMilliseconds < end) {
      try {
        bloc ??= ctx.read<LibraryBloc>();
      } catch (_) {}
      final st = bloc?.state;
      if (st != null &&
          (!identical(st.library, lastLib) || st.isLoading != lastLoading)) {
        if (!identical(st.library, lastLib) && st.library != null) emissions++;
        lastLib = st.library;
        lastLoading = st.isLoading;
        _note(
          'LibraryState isLoading=${st.isLoading} library#${identityHashCode(st.library)} '
          'top=${st.library?.subCategories.length} emissions=$emissions',
        );
      }
      await tester.pump(const Duration(milliseconds: 20));
    }
    for (final l in AttachedLibrariesRepository.instance.libraries) {
      _note('attached at end: ${_lib(l)}');
    }
    if (AttachedLibrariesRepository.instance.libraries.isEmpty &&
        const bool.fromEnvironment('ATTACH')) {
      final dir = Directory(p.join(Platform.environment['HOME']!, 'unofficial'))
        ..createSync(recursive: true);
      final created = SeforimFixtureDb.create(dir, SeforimFixtureVariant.full);
      final path = p.join(dir.path, 'otzarya-unofficial-books.db');
      File(created).renameSync(path);
      final r = await AttachedLibrariesRepository.instance.importFile(
        path,
        mode: AttachedLibraryMode.link,
      );
      _note('import ok=${r.isOk} ${r.problem}');
      await AttachedLibrariesRepository.instance.setPlacement(
        r.library!,
        AttachedLibraryPlacement.mergeIntoLibrary,
      );
      for (var i = 0; i < 100; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      for (final l in AttachedLibrariesRepository.instance.libraries) {
        _note('attached after import: ${_lib(l)}');
      }
    }
    _note('total library emissions=$emissions');
    await sub.cancel();
  });
}
