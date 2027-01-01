shots7883 WIP: harness runs INSIDE the real app (flutter build linux --debug -t integration_test/shots_7883_main.dart), because the integration-test binding has no multi-window (hasRealPlatformDispatcher false).
BEFORE dev b4e7207779, AFTER fix/disabled-plugin-tabs-7883-v7 @ 71249c556.
Linux: plugin WebView paints above an app dialog in the same window -> dialog shots with the book tab active in main.
