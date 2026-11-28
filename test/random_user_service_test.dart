import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:campus_companion_finals/services/random_user_service.dart';

import 'support/random_user_fixture.dart';

http.Response jsonResponse(Object? body, {int status = 200}) => http.Response.bytes(
  utf8.encode(jsonEncode(body)), status,
  headers: {'content-type': 'application/json; charset=utf-8'},
);

Matcher failure(RandomUserFailure kind) => isA<RandomUserException>()
    .having((error) => error.kind, 'failure kind', kind);

RandomUserService withResponse(http.Response response) {
  final client = MockClient((_) async => response);
  addTearDown(client.close);
  return RandomUserService(client: client);
}

void main() {
  test('GET uses required HTTPS endpoint, field filtering and UTF-8', () async {
    final client = MockClient((request) async {
      expect(request.method, 'GET');
      expect(request.url.scheme, 'https');
      expect(request.url.host, 'randomuser.me');
      expect(request.url.path, '/api');
      expect(request.url.queryParameters['results'], '1');
      expect(request.url.queryParameters['inc'], 'name,picture,email,phone,location,login');
      return jsonResponse({'results': [sampleJson(first: 'José')]});
    });
    addTearDown(client.close);
    final service = RandomUserService(client: client);
    expect(service.timeout, const Duration(seconds: 15));
    expect((await service.fetch()).fullName, 'José Morgan');
  });

  test('Each refresh performs a new request and uses the returned data', () async {
    var count = 0;
    final client = MockClient((_) async {
      count++;
      return jsonResponse({'results': [sampleJson(first: count == 1 ? 'Alex' : 'Sam')]});
    });
    addTearDown(client.close);
    final service = RandomUserService(client: client);
    expect((await service.fetch()).firstName, 'Alex');
    expect((await service.fetch()).firstName, 'Sam');
    expect(count, 2);
  });

  test('Unsuccessful HTTP response maps to a readable server error', () async {
    await expectLater(withResponse(http.Response('not JSON', 503)).fetch(),
        throwsA(failure(RandomUserFailure.server)));
  });

  test('Malformed JSON is rejected', () async {
    await expectLater(withResponse(http.Response('{broken', 200)).fetch(),
        throwsA(failure(RandomUserFailure.invalid)));
  });

  test('Empty result list is rejected distinctly', () async {
    await expectLater(withResponse(jsonResponse({'results': []})).fetch(),
        throwsA(failure(RandomUserFailure.empty)));
  });

  test('Invalid root, results shape and user objects are rejected', () async {
    for (final value in [null, [], {}, {'results': 'bad'},
      {'results': [null]}, {'results': [{}]},
      {'results': [sampleJson(first: '')]}]) {
      await expectLater(withResponse(jsonResponse(value)).fetch(),
          throwsA(failure(RandomUserFailure.invalid)));
    }
  });

  test('API error envelope is rejected even if it includes a result', () async {
    await expectLater(withResponse(jsonResponse({
      'error': 'test error', 'results': [sampleJson()],
    })).fetch(), throwsA(failure(RandomUserFailure.invalid)));
  });

  test('Invalid UTF-8 response is rejected', () async {
    await expectLater(withResponse(http.Response.bytes([0xff], 200)).fetch(),
        throwsA(failure(RandomUserFailure.invalid)));
  });

  test('Client exception maps to a network failure', () async {
    final client = MockClient((_) async => throw http.ClientException('offline'));
    addTearDown(client.close);
    await expectLater(RandomUserService(client: client).fetch(),
        throwsA(failure(RandomUserFailure.network)));
  });

  test('Configured timeout maps to recoverable timeout failure', () async {
    final response = Completer<http.Response>();
    final client = MockClient((_) => response.future);
    addTearDown(client.close);
    final service = RandomUserService(client: client,
        timeout: const Duration(milliseconds: 10));
    await expectLater(service.fetch(), throwsA(failure(RandomUserFailure.timeout)));
    response.complete(jsonResponse({'results': [sampleJson()]}));
  });
}
