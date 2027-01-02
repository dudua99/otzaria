// cnttwo0101: a local tool only, never in a PR. Builds the 0.9.98.3 index
// with the app's own headless release-index builder.
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/indexing/services/release_index_builder_cli.dart';

void main() {
  test('build old index', () async {
    final code = await ReleaseIndexBuilderCli.run(const [
      '--library=/work/lib44',
      '--index=/work/oldidx44',
      '--data=/work/olddata44',
    ]);
    expect(code, 0);
  }, timeout: Timeout.none);
}
