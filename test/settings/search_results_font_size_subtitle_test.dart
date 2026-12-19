import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/settings/search/settings_search_index.g.dart';
import 'package:otzaria/settings/view/settings_screen.dart';

void main() {
  test('תיאור "גודל הכתב בתוצאות החיפוש" בנוסח שביקש Bshlomecha', () {
    final entry = kGeneratedSettingsSearchEntries.singleWhere(
      (entry) => entry.id == 'text.font.search_results_size',
    );

    expect(entry.title, 'גודל הכתב בתוצאות החיפוש');
    expect(
      entry.subtitle,
      'גודל הכתב ברשימת תוצאות החיפוש, בשונה מגודל הכתב בגוף הספר',
    );
    expect(entry.tab, SettingsTab.text);
    expect(entry.matchScore('גודל'), greaterThan(0));
  });
}
