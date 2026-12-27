// Scout for issue #8329: which quick drags give no drag image and no text.
import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
// ignore: depend_on_referenced_packages
import 'package:irondash_message_channel/irondash_message_channel.dart';
import 'package:super_native_extensions/src/native/context.dart';
import 'package:otzaria/text_book/view/selection/selected_text_drag.dart';

const _content = (
  plainText: 'drag text',
  htmlText: '<b>drag text</b>',
  fontFamily: 'Arial',
  fontSize: 16.0,
);

void main() {
  final mock = MockMessageChannelContext();
  setContextOverride(mock);
  final messages = <String>[];
  final startArgs = <Object?>[];
  var sessions = 0;

  setUp(() {
    messages.clear();
    startArgs.clear();
    mock.registerMockMethodCallHandler('DataProviderManager', (call) {
      messages.add(call.method);
      return call.method == 'registerDataProvider' ? 1 : null;
    });
    mock.registerMockMethodCallHandler('DragManager', (call) {
      messages.add(call.method);
      if (call.method == 'needsCombinedDragImage') return true;
      if (call.method == 'startDrag') {
        startArgs.add(call.arguments);
        return ++sessions;
      }
      return null;
    });
  });

  Future<void> pumpRegion(
    WidgetTester tester,
    Future<SelectedTextDragContent?> Function() prepare,
  ) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('dev.irondash.engine_context'),
      (_) async => 1,
    );
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(platform: TargetPlatform.windows),
        home: Scaffold(
          body: SelectedTextDragRegion(
            selectedText: () => 'drag text',
            captureContent: (_) => prepare,
            child: const DragPreservingSelectionArea(child: Text('drag text')),
          ),
        ),
      ),
    );
    tester
        .state<SelectionAreaState>(find.bySubtype<SelectionArea>())
        .selectableRegion
        .selectAll();
    await tester.pump();
  }

  Future<void> realTime(WidgetTester tester, int ms) async {
    await tester.runAsync(
      () => Future<void>.delayed(Duration(milliseconds: ms)),
    );
    await tester.pump();
  }

  testWidgets('S1 release while the content is being prepared', (
    tester,
  ) async {
    final prepare = Completer<SelectedTextDragContent?>();
    await pumpRegion(tester, () => prepare.future);
    final g = await tester.startGesture(
      const Offset(20, 8),
      kind: PointerDeviceKind.mouse,
    );
    await g.moveBy(const Offset(20, 0));
    await g.moveBy(const Offset(200, 0));
    await g.up();
    prepare.complete(_content);
    await realTime(tester, 200);
    debugPrint('S1 messages: $messages');
    expect(messages, isEmpty);
  });

  testWidgets('S2 release right after the threshold, fast prepare', (
    tester,
  ) async {
    await pumpRegion(tester, () async => _content);
    final g = await tester.startGesture(
      const Offset(20, 8),
      kind: PointerDeviceKind.mouse,
    );
    await g.moveBy(const Offset(20, 0));
    // One frame of motion later the button is up: the preview image is still
    // being rasterised (toImage runs outside the fake clock).
    await g.up();
    await realTime(tester, 200);
    debugPrint('S2 messages: $messages');
    expect(messages, isNot(contains('startDrag')));
  });

  testWidgets('S3 held through a slow prepare, pointer leaves the region', (
    tester,
  ) async {
    final prepare = Completer<SelectedTextDragContent?>();
    await pumpRegion(tester, () => prepare.future);
    final g = await tester.startGesture(
      const Offset(20, 8),
      kind: PointerDeviceKind.mouse,
    );
    await g.moveBy(const Offset(20, 0));
    await g.moveBy(const Offset(500, 300));
    prepare.complete(_content);
    await realTime(tester, 300);
    debugPrint('S3 messages: $messages');
    expect(messages, contains('startDrag'));
    final args = startArgs.single! as Map;
    debugPrint('S3 position: ${args['position']}');
    debugPrint(
      'S3 combinedDragImage present: ${args['combinedDragImage'] != null}',
    );
    expect(args['combinedDragImage'], isNotNull);
    await mock.invokeMethod('DragManager', 'dragSessionDidEnd', {
      'sessionId': sessions,
      'dropOperation': 'copy',
    });
    await mock.invokeMethod('DragManager', 'releaseDataProvider', 1);
    await g.up();
    await tester.pump();

    // S4: the next drag right after still starts.
    messages.clear();
    startArgs.clear();
    tester
        .state<SelectionAreaState>(find.bySubtype<SelectionArea>())
        .selectableRegion
        .selectAll();
    await tester.pump();
    final g2 = await tester.startGesture(
      const Offset(20, 8),
      kind: PointerDeviceKind.mouse,
    );
    await g2.moveBy(const Offset(20, 0));
    await realTime(tester, 300);
    debugPrint('S4 messages: $messages');
    expect(messages, contains('startDrag'));
    await mock.invokeMethod('DragManager', 'dragSessionDidEnd', {
      'sessionId': sessions,
      'dropOperation': 'userCancelled',
    });
    await mock.invokeMethod('DragManager', 'releaseDataProvider', 1);
    await g2.up();
    await tester.pump();
  });
}
