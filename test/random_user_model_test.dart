import 'package:flutter_test/flutter_test.dart';
import 'package:campus_companion_finals/models/random_user.dart';

import 'support/random_user_fixture.dart';

void main() {
  test('Parses all nine approved fields and derives full name', () {
    final user = RandomUser.fromJson(sampleJson());
    expect(user.firstName, 'Alex');
    expect(user.lastName, 'Morgan');
    expect(user.fullName, 'Alex Morgan');
    expect(user.pictureUrl, 'https://example.com/Alex.jpg');
    expect(user.email, 'sample@example.com');
    expect(user.phone, '555-0100');
    expect(user.city, 'Sample City');
    expect(user.country, 'Sample Country');
    expect(user.username, 'sample_user');
    expect(user.uuid, 'sample-uuid');
  });

  test('Missing or wrongly typed individual details become empty strings', () {
    final json = sampleJson()..remove('email')..remove('login');
    json['phone'] = 123;
    json['location'] = [];
    final user = RandomUser.fromJson(json);
    expect([user.email, user.phone, user.city, user.country,
      user.username, user.uuid], everyElement(isEmpty));
    expect(user.fullName, 'Alex Morgan');
  });

  test('Trims name fields and preserves Unicode', () {
    final user = RandomUser.fromJson(sampleJson(first: '  José  ', last: '李'));
    expect(user.fullName, 'José 李');
  });

  test('Rejects empty objects and incomplete or malformed names', () {
    for (final json in <Map<String, dynamic>>[
      {}, sampleJson(first: ''), sampleJson(last: '  '),
      sampleJson()..['name'] = 3,
      sampleJson()..['name'] = {'first': true, 'last': 'Morgan'},
    ]) {
      expect(() => RandomUser.fromJson(json), throwsFormatException);
    }
  });

  test('Rejects missing, relative, unsupported and malformed image URLs', () {
    for (final url in ['', '/photo.jpg', 'file:///photo.jpg', 'https://',
      'https://user:secret@example.com/a.jpg', 'https://example.com/a b.jpg',
      'http://example.com/a.jpg', 'https://@example.com/a.jpg',
      'https://example.com:99999/a.jpg', 'https://example.com:0/a.jpg']) {
      final json = sampleJson()..['picture'] = {'large': url};
      expect(() => RandomUser.fromJson(json), throwsFormatException);
    }
  });

  test('Restricted login fields are not mapped into approved fields', () {
    final json = sampleJson();
    final user = RandomUser.fromJson(json);
    expect([user.firstName, user.lastName, user.pictureUrl, user.email,
      user.phone, user.city, user.country, user.username, user.uuid],
      isNot(contains('fixture-only')));
    // Structural inspection complements this behavior check: the model
    // declares only the approved fields and retains no raw JSON map.
    expect(user.username, 'sample_user');
    expect(user.uuid, 'sample-uuid');
  });
}
