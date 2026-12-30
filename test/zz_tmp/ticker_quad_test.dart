import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final n in [1000, 2000, 4000, 8000, 16000]) {
    testWidgets('dispose $n animated', (tester) async {
      final show = ValueNotifier(true);
      await tester.pumpWidget(Directionality(
        textDirection: TextDirection.ltr,
        child: ValueListenableBuilder<bool>(
          valueListenable: show,
          builder: (_, s, _) => s
              ? Column(children: [for (var i = 0; i < n; i++) const AnimatedOpacity(opacity: 1, duration: Duration(milliseconds: 1), child: SizedBox(height: 0))])
              : const SizedBox(),
        ),
      ));
      show.value = false;
      final sw = Stopwatch()..start();
      await tester.pump();
      sw.stop();
      // ignore: avoid_print
      print('QUAD n=$n unmount_ms=${sw.elapsedMilliseconds}');
    });
  }
}
