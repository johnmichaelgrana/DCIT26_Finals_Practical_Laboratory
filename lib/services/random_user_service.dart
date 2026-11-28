import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/random_user.dart';

enum RandomUserFailure { server, empty, invalid, network, timeout }

class RandomUserException implements Exception {
  const RandomUserException(this.kind);

  final RandomUserFailure kind;

  String get message {
    switch (kind) {
      case RandomUserFailure.server:
        return 'The service could not complete the request. Please retry.';
      case RandomUserFailure.empty:
        return 'No community profile was returned. Please try again.';
      case RandomUserFailure.invalid:
        return 'The service returned incomplete or unexpected profile data.';
      case RandomUserFailure.network:
        return 'Check your internet connection and try again.';
      case RandomUserFailure.timeout:
        return 'The request timed out. Please try again.';
    }
  }
}

// Lab 7: HTTP and JSON processing are independent of the widget tree.
class RandomUserService {
  const RandomUserService({
    this.client,
    this.timeout = const Duration(seconds: 15),
  });

  // An injected client belongs to its caller. Otherwise each request owns one.
  final http.Client? client;
  final Duration timeout;

  static final Uri endpoint = Uri.https('randomuser.me', '/api', {
    'results': '1',
    'inc': 'name,picture,email,phone,location,login',
  });

  Future<RandomUser> fetch() async {
    final requestClient = client ?? http.Client();
    try {
      final response = await requestClient.get(endpoint).timeout(timeout);
      if (response.statusCode != 200) {
        throw const RandomUserException(RandomUserFailure.server);
      }
      final Object? decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic> || decoded.containsKey('error')) {
        throw const RandomUserException(RandomUserFailure.invalid);
      }
      final results = decoded['results'];
      if (results is! List) {
        throw const RandomUserException(RandomUserFailure.invalid);
      }
      if (results.isEmpty) {
        throw const RandomUserException(RandomUserFailure.empty);
      }
      final first = results.first;
      if (first is! Map<String, dynamic>) {
        throw const RandomUserException(RandomUserFailure.invalid);
      }
      // Do not retain or log the response or unused nested login fields.
      return RandomUser.fromJson(first);
    } on RandomUserException {
      rethrow;
    } on TimeoutException {
      throw const RandomUserException(RandomUserFailure.timeout);
    } on FormatException {
      throw const RandomUserException(RandomUserFailure.invalid);
    } on Exception {
      throw const RandomUserException(RandomUserFailure.network);
    } finally {
      if (client == null) requestClient.close();
    }
  }
}
