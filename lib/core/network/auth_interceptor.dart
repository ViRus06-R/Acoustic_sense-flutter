import 'dart:async';

import 'package:dio/dio.dart';

import '../utils/log.dart';

/// Holds the short-lived access token in memory only.
class AccessTokenHolder {
  String? token;
}

/// Attaches the access token, and on a 401:
///  1. refreshes the token ONCE (concurrent 401s share one refresh),
///  2. replays the failed request with the new token,
///  3. if the refresh fails, calls [onAuthFailure] (sign out) and rejects.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this.dio,
    required this.tokens,
    required this.refresh,
    required this.onAuthFailure,
  });

  final Dio dio;
  final AccessTokenHolder tokens;

  /// Performs the refresh and returns the new access token, or null.
  final Future<String?> Function() refresh;
  final void Function() onAuthFailure;

  static const _retriedKey = 'as_retried';
  static const skipAuthKey = 'as_skip_auth';

  Completer<String?>? _inflight;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final skip = options.extra[skipAuthKey] == true;
    final t = tokens.token;
    if (!skip && t != null) {
      options.headers['Authorization'] = 'Bearer $t';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final req = err.requestOptions;
    final is401 = err.response?.statusCode == 401;
    final skip = req.extra[skipAuthKey] == true;
    final alreadyRetried = req.extra[_retriedKey] == true;
    if (!is401 || skip) return handler.next(err);
    if (alreadyRetried) {
      onAuthFailure();
      return handler.next(err);
    }

    final newToken = await _refreshOnce();
    if (newToken == null) {
      onAuthFailure();
      return handler.next(err);
    }

    try {
      final opts = req.copyWith(
        headers: {...req.headers, 'Authorization': 'Bearer $newToken'},
        extra: {...req.extra, _retriedKey: true},
      );
      final res = await dio.fetch<dynamic>(opts);
      return handler.resolve(res);
    } on DioException catch (e) {
      return handler.next(e);
    }
  }

  Future<String?> _refreshOnce() async {
    final existing = _inflight;
    if (existing != null) return existing.future;
    final c = Completer<String?>();
    _inflight = c;
    try {
      final t = await refresh();
      tokens.token = t;
      c.complete(t);
    } catch (e) {
      Log.w('token refresh failed', e);
      c.complete(null);
    } finally {
      _inflight = null;
    }
    return c.future;
  }
}

/// Logs method, path and status only - never headers or bodies.
class SafeLogInterceptor extends Interceptor {
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    Log.d(
      '${response.requestOptions.method} ${response.requestOptions.path} '
      '-> ${response.statusCode}',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    Log.d(
      '${err.requestOptions.method} ${err.requestOptions.path} '
      '-> ${err.response?.statusCode ?? err.type.name}',
    );
    handler.next(err);
  }
}
