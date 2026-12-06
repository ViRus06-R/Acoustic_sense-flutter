import 'dart:convert';
import 'dart:typed_data';

import 'package:acoustic_sense/core/network/api_client.dart';
import 'package:acoustic_sense/core/network/api_exception.dart';
import 'package:acoustic_sense/core/network/auth_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

/// Fake transport: valid token is "new"; everything else gets 401.
class _FakeAdapter implements HttpClientAdapter {
  final requests = <String>[];
  String validToken = 'new';

  @override
  Future<ResponseBody> fetch(
    RequestOptions o,
    Stream<Uint8List>? body,
    Future<void>? cancel,
  ) async {
    final auth = o.headers['Authorization'] as String?;
    requests.add('${o.path} $auth');
    if (auth != 'Bearer $validToken') {
      return ResponseBody.fromString(
        jsonEncode({'code': 'token_expired'}),
        401,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );
    }
    return ResponseBody.fromString(
      jsonEncode({'ok': true, 'path': o.path}),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late Dio dio;
  late _FakeAdapter adapter;
  late AccessTokenHolder tokens;
  late int refreshCalls;
  late int failures;

  void build(Future<String?> Function() refresh) {
    dio = Dio(BaseOptions(baseUrl: 'https://api.test'));
    adapter = _FakeAdapter();
    dio.httpClientAdapter = adapter;
    tokens = AccessTokenHolder()..token = 'old';
    refreshCalls = 0;
    failures = 0;
    dio.interceptors.add(
      AuthInterceptor(
        dio: dio,
        tokens: tokens,
        refresh: () {
          refreshCalls++;
          return refresh();
        },
        onAuthFailure: () => failures++,
      ),
    );
  }

  test('401 refreshes once and replays the original request', () async {
    build(() async => 'new');
    final api = ApiClient(dio);
    final res = await api.get('/api/machines', parse: (d) => d as Map);
    expect(res['ok'], true);
    expect(refreshCalls, 1);
    expect(tokens.token, 'new');
    expect(adapter.requests, [
      '/api/machines Bearer old',
      '/api/machines Bearer new',
    ]);
    expect(failures, 0);
  });

  test('concurrent 401s share a single refresh', () async {
    build(() async {
      await Future<void>.delayed(const Duration(milliseconds: 20));
      return 'new';
    });
    final api = ApiClient(dio);
    final results = await Future.wait([
      api.get('/a', parse: (d) => d as Map),
      api.get('/b', parse: (d) => d as Map),
      api.get('/c', parse: (d) => d as Map),
    ]);
    expect(results, hasLength(3));
    expect(refreshCalls, 1);
  });

  test('refresh failure signs out and surfaces 401', () async {
    build(() async => throw const ApiException(ApiErrorKind.unauthorized));
    final api = ApiClient(dio);
    await expectLater(
      api.get('/api/alerts', parse: (d) => d),
      throwsA(
        isA<ApiException>().having(
          (e) => e.kind,
          'kind',
          ApiErrorKind.unauthorized,
        ),
      ),
    );
    expect(refreshCalls, 1);
    expect(failures, 1);
  });

  test(
    'a replayed request that is still 401 signs out without looping',
    () async {
      build(() async => 'also-bad');
      final api = ApiClient(dio);
      await expectLater(
        api.get('/x', parse: (d) => d),
        throwsA(isA<ApiException>()),
      );
      expect(refreshCalls, 1);
      expect(failures, 1);
      expect(adapter.requests.length, 2);
    },
  );

  test('requests marked skipAuth are not refreshed', () async {
    build(() async => 'new');
    final api = ApiClient(dio);
    await expectLater(
      api.post('/api/auth/login', skipAuth: true, parse: (d) => d),
      throwsA(isA<ApiException>()),
    );
    expect(refreshCalls, 0);
    expect(failures, 0);
  });
}
