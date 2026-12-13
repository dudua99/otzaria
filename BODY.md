<!-- NOT READY: MAINTAINER DECISION (design) — see VERDICT.md -->
## בדיקת ההוכחה (upstream/dev 6f0668b34)

```dart
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/theme/app_tokens.dart';
import 'package:otzaria/widgets/feedback/edge_scrollbar_behavior.dart';

import 'contract_harness.dart';

void main() {
  const listWidth = 400.0;
  for (final y in [60.0, 300.0]) for (final dx in [listWidth - 0.5, listWidth - AppTokens.scrollbarMargin - 4]) {
    testWidgets('mouse tap at x=$dx y=$y beside thumb', (tester) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      tester.view.physicalSize = const Size(listWidth, 600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(MaterialApp(
        theme: appTheme(Brightness.light).copyWith(platform: TargetPlatform.windows),
        scrollBehavior: const EdgeScrollbarBehavior.right(),
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            body: ListView.builder(
              controller: controller,
              itemCount: 100,
              itemBuilder: (c, i) => SizedBox(height: 40, child: Text('שורה $i')),
            ),
          ),
        ),
      ));
      await tester.pump();
      final p = Offset(dx, y);
      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: p - const Offset(0, 5));
      await tester.pump();
      await gesture.moveTo(p);
      await tester.pumpAndSettle();
      await gesture.down(p);
      await tester.pump();
      await gesture.up();
      await tester.pumpAndSettle();
      debugPrint('PROBE y=$y dx=$dx offset=${controller.offset}');
    });
  }
}
```

פלט:
```
PROBE y=60.0 dx=399.5 offset=480.0
PROBE y=60.0 dx=394.0 offset=0.0
PROBE y=300.0 dx=399.5 offset=480.0
PROBE y=300.0 dx=394.0 offset=480.0
```

Refs #7114
