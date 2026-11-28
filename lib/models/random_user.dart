// Lab 7: keep only the nine approved profile fields, never raw API data.
class RandomUser {
  const RandomUser({
    required this.firstName,
    required this.lastName,
    required this.pictureUrl,
    required this.email,
    required this.phone,
    required this.city,
    required this.country,
    required this.username,
    required this.uuid,
  });

  final String firstName;
  final String lastName;
  final String pictureUrl;
  final String email;
  final String phone;
  final String city;
  final String country;
  final String username;
  final String uuid;

  String get fullName => '$firstName $lastName';

  static Map<String, dynamic> _object(Object? value) =>
      value is Map<String, dynamic> ? value : const {};

  static String _text(Object? value) => value is String ? value.trim() : '';

  factory RandomUser.fromJson(Map<String, dynamic> json) {
    final name = _object(json['name']);
    final picture = _object(json['picture']);
    final location = _object(json['location']);
    final login = _object(json['login']);
    final firstName = _text(name['first']);
    final lastName = _text(name['last']);
    final pictureUrl = _text(picture['large']);
    final uri = Uri.tryParse(pictureUrl);

    if (firstName.isEmpty || lastName.isEmpty || uri == null ||
        uri.scheme != 'https' ||
        !uri.hasAuthority || uri.host.isEmpty || uri.userInfo.isNotEmpty ||
        RegExp(r'^https://[^/?#]*@', caseSensitive: false).hasMatch(pictureUrl) ||
        (uri.hasPort && (uri.port < 1 || uri.port > 65535)) ||
        RegExp(r'[\s\x00-\x1f\x7f]').hasMatch(pictureUrl)) {
      throw const FormatException('Incomplete profile identity or image URL');
    }

    // Missing individual details remain empty for the UI to handle gracefully.
    return RandomUser(
      firstName: firstName,
      lastName: lastName,
      pictureUrl: pictureUrl,
      email: _text(json['email']),
      phone: _text(json['phone']),
      city: _text(location['city']),
      country: _text(location['country']),
      username: _text(login['username']),
      uuid: _text(login['uuid']),
    );
  }
}
