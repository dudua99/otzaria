import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/text_book/view/selection/selected_text_copy.dart';
import 'package:otzaria/text_display/text_display_exports.dart';

void main() {
  test('profiles', () async {
    const lines = ['<h1>ספר</h1>', 'אַחַת <b>מֻדְגָּשׁ</b>, שְׁתַּיִם <span style="color:#FF0000">אָדֹם</span> יהוה.', 'שׁוּרָה <i>נָטוּי</i>: סוף'];
    final variants = <String, TextDisplayProfile>{
      'defaults': TextDisplayProfile.defaults,
      'asIs': const TextDisplayProfile(holyName: HolyNameDisplay.asIs),
      'noNikud': const TextDisplayProfile(nikud: MarkVisibility.hide),
      'noPunct': const TextDisplayProfile(punctuation: MarkVisibility.hide),
    };
    for (final v in variants.entries) {
      for (final sel in [(1, 1, 'אַחַת מֻדְגָּשׁ, שְׁתַּיִם אָדֹם יהוה.'), (1, 2, 'מֻדְגָּשׁ, שְׁתַּיִם אָדֹם יהוה.\nשׁוּרָה נָטוּי'), (1,1,'מֻדְגָּשׁ, שְׁתַּיִם')]) {
        final c = await buildSelectedTextCopy(plainText: sel.$3, selectedIndex: sel.$1, selectionLineStart: sel.$1, selectionLineEnd: sel.$2, sourceContent: lines, textBookState: null, settingsState: SettingsState.initial(), copyProfile: v.value);
        print('${v.key} ${sel.$1}-${sel.$2}: ${c!.htmlText.replaceAll('\n', r'\n')}');
      }
    }
  });
}
