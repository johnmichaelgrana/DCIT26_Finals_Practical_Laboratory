Map<String, dynamic> sampleJson({String first = 'Alex', String last = 'Morgan'}) => {
  'name': {'first': first, 'last': last},
  'picture': {'large': 'https://example.com/${Uri.encodeComponent(first.trim())}.jpg'},
  'email': 'sample@example.com',
  'phone': '555-0100',
  'location': {'city': 'Sample City', 'country': 'Sample Country'},
  'login': {
    'username': 'sample_user', 'uuid': 'sample-uuid',
    'password': 'fixture-only', 'salt': 'fixture-only',
    'md5': 'fixture-only', 'sha1': 'fixture-only', 'sha256': 'fixture-only',
  },
};
