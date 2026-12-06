import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../config/app_config.dart';
import 'api_exception.dart';
import 'auth_interceptor.dart';

/// Thin wrapper over Dio that converts every failure into [ApiException].
class ApiClient {
  ApiClient(this.dio);

  final Dio dio;

  static Dio createDio(AppConfig config) {
    final dio = Dio(
      BaseOptions(
        baseUrl: config.apiBaseUrl,
        connectTimeout: config.connectTimeout,
        receiveTimeout: config.receiveTimeout,
        sendTimeout: config.receiveTimeout,
        contentType: Headers.jsonContentType,
        responseType: ResponseType.json,
        headers: {'Accept': 'application/json'},
      ),
    );
    if (!kReleaseMode) dio.interceptors.add(SafeLogInterceptor());
    // Certificate validation stays ON: no badCertificateCallback override.
    return dio;
  }

  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? query,
    required T Function(dynamic data) parse,
  }) async {
    try {
      final res = await dio.get<dynamic>(path, queryParameters: _clean(query));
      return parse(res.data);
    } catch (e) {
      throw ApiException.from(e);
    }
  }

  Future<T> post<T>(
    String path, {
    Object? body,
    bool skipAuth = false,
    required T Function(dynamic data) parse,
  }) async {
    try {
      final res = await dio.post<dynamic>(
        path,
        data: body,
        options: Options(extra: {AuthInterceptor.skipAuthKey: skipAuth}),
      );
      return parse(res.data);
    } catch (e) {
      throw ApiException.from(e);
    }
  }

  Future<void> postVoid(String path, {Object? body, bool skipAuth = false}) =>
      post<void>(path, body: body, skipAuth: skipAuth, parse: (_) {});

  Future<T> put<T>(
    String path, {
    Object? body,
    required T Function(dynamic data) parse,
  }) async {
    try {
      final res = await dio.put<dynamic>(path, data: body);
      return parse(res.data);
    } catch (e) {
      throw ApiException.from(e);
    }
  }

  Future<T> patch<T>(
    String path, {
    Object? body,
    required T Function(dynamic data) parse,
  }) async {
    try {
      final res = await dio.patch<dynamic>(path, data: body);
      return parse(res.data);
    } catch (e) {
      throw ApiException.from(e);
    }
  }

  Future<void> delete(String path) async {
    try {
      await dio.delete<dynamic>(path);
    } catch (e) {
      throw ApiException.from(e);
    }
  }

  static Map<String, dynamic>? _clean(Map<String, dynamic>? q) {
    if (q == null) return null;
    final out = <String, dynamic>{};
    q.forEach((k, v) {
      if (v == null) return;
      if (v is String && v.isEmpty) return;
      if (v is Iterable) {
        if (v.isEmpty) return;
        out[k] = v.join(',');
        return;
      }
      out[k] = v is DateTime ? v.toUtc().toIso8601String() : v;
    });
    return out;
  }
}

/// Helpers for parsing JSON payloads.
Map<String, dynamic> asMap(dynamic d) =>
    d is Map<String, dynamic> ? d : Map<String, dynamic>.from(d as Map);

List<T> asList<T>(dynamic d, T Function(Map<String, dynamic>) f) {
  final list = d is Map ? (d['items'] ?? d['data'] ?? const []) : d;
  return [for (final e in (list as List? ?? const [])) f(asMap(e))];
}

/// A page of results. Server shape: `{items, total, page, pageSize}`.
class Paged<T> {
  const Paged({
    required this.items,
    required this.total,
    required this.page,
    required this.pageSize,
  });

  final List<T> items;
  final int total;
  final int page;
  final int pageSize;

  bool get hasMore => page * pageSize < total;

  static Paged<T> parse<T>(dynamic d, T Function(Map<String, dynamic>) f) {
    final m = asMap(d);
    final items = asList(m['items'], f);
    return Paged(
      items: items,
      total: (m['total'] as num?)?.toInt() ?? items.length,
      page: (m['page'] as num?)?.toInt() ?? 1,
      pageSize: (m['pageSize'] as num?)?.toInt() ?? items.length,
    );
  }
}
