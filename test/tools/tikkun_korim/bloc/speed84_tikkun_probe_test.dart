// SPEED84 probe: nav saves per page turn. Not for a PR.
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tools/tikkun_korim/bloc/tikkun_korim_bloc.dart';
import 'package:otzaria/tools/tikkun_korim/repository/tikkun_contracts.dart';
import 'package:otzaria/tools/tikkun_korim/repository/tikkun_korim_repository.dart';

import '../support/tikkun_fakes.dart';

class _CountingStore extends FakeTikkunSettingsStore {
  int navSaves = 0;
  @override
  Future<void> saveNavState(TikkunNavState state) async {
    navSaves++;
    return super.saveNavState(state);
  }
}

void main() {
  test('nav saves per page turn', () async {
    final engine = FakeTikkunEngine();
    final data = FakeTikkunDataSource();
    final store = _CountingStore();
    final bloc = TikkunKorimBloc(
      repository: TikkunKorimRepository(
        engine: engine,
        data: data,
        textLoader: FakeTikkunTextLoader(),
        computeRunner: syncComputeRunner,
      ),
      data: data,
      settingsStore: store,
      upcomingParasha: (_, {required inIsrael}) => 'נח',
      widthModelOf: (_) => fakeWidths,
      measureRoofs: (_) async {},
    );
    bloc.add(const TikkunStarted());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    final before = store.navSaves;
    for (var i = 0; i < 5; i++) {
      bloc.add(const TikkunNextColumn());
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    // ignore: avoid_print
    print('SPEED84 tikkun: pages=${bloc.state.pages.length} col=${bloc.state.nav.currentColumnIndex} navSaves for 5 turns=${store.navSaves - before}');
    await bloc.close();
  });
}
