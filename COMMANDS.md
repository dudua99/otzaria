git clone --filter=blob:none https://github.com/Otzaria/flutter_inappwebview iaw && cd iaw
git checkout -b fix/linux-unicode-keysym-74 221e46ed214e6d37082b17771df943acf94c7e77
# edit flutter_inappwebview_linux/lib/src/in_app_webview/key_mappings.dart + new test/key_mappings_test.dart
cd flutter_inappwebview_linux && flutter pub get
flutter test test/key_mappings_test.dart                      # fix: 5/5
flutter test test/key_mappings_test.dart test/custom_platform_view_keyboard_test.dart   # 14/14
# base: same test file with lib/ at 221e46ed -> +2 -3
dart analyze lib/src/in_app_webview/key_mappings.dart test/key_mappings_test.dart
git format-patch -1 HEAD
# apply: git am 0001-fix-linux-keysym-Latin-1-0x01000000.patch
