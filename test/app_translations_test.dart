import 'package:codivex_news/app/translations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('translations include English and Arabic', () {
    final translations = AppTranslations();

    expect(translations.keys.containsKey('en_US'), true);
    expect(translations.keys.containsKey('ar_SA'), true);
    expect(translations.keys['en_US']!['appTitle'], 'Codivex News');
    expect(
      translations.keys['ar_SA']!['appTitle'],
      isNot(translations.keys['en_US']!['appTitle']),
    );
  });
}
