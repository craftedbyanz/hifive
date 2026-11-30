import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/community/community.dart';

void main() {
  test('the app scheme names a deck or a circle and its code', () {
    expect(appLinkIn('hifive://deck/ABC234'), (
      kind: AppLinkKind.deck,
      code: 'ABC234',
    ));
    expect(appLinkIn('hifive://circle/abc234'), (
      kind: AppLinkKind.circle,
      code: 'ABC234',
    ));
  });

  test('the home screen widget opens today', () {
    expect(appLinkIn('hifive://today')?.kind, AppLinkKind.today);
  });

  test('the shared pages open the same', () {
    expect(appLinkIn('https://hifive-api.example.dev/s/XYZ789'), (
      kind: AppLinkKind.deck,
      code: 'XYZ789',
    ));
    expect(
      appLinkIn('https://hifive-api.example.dev/c/XYZ789')?.kind,
      AppLinkKind.circle,
    );
  });

  test('anything else is not a link hifive opens', () {
    for (final url in [
      '',
      'hifive://deck/',
      'hifive://deck/ABC',
      'hifive://lesson/ABC234',
      'http://example.dev/s/ABC234',
      'https://example.dev/x/ABC234',
      'com.googleusercontent.apps.1:/oauth2redirect',
      'hifive://deck/OOOO00',
    ]) {
      expect(appLinkIn(url), isNull, reason: url);
    }
  });
}
