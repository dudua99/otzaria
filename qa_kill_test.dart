// QA size-growth (99-U1): the process is killed (-9) in the middle of writeCompactLibraryCopy.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/migration/database/database_compaction.dart';

void main() {
  test('copy to be killed', () async {
    final src = Platform.environment['SG_SRC']!;
    File('${Platform.environment['SG_OUT']}').writeAsStringSync('pid $pid start ${DateTime.now().toUtc()}\n');
    await writeCompactLibraryCopy(src, '$src.new');
    File('${Platform.environment['SG_OUT']}').writeAsStringSync('finished (not killed)\n', mode: FileMode.append);
  }, timeout: const Timeout(Duration(hours: 1)));
}
