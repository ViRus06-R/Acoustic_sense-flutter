import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderException;

enum ApiErrorKind {
  network,
  timeout,
  unauthorized,
  forbidden,
  notFound,
  conflict,
  validation,
  locked,
  rateLimited,
  server,
  cancelled,
  unknown,
}

/// A typed, user-presentable error. Repositories in both LIVE and MOCK mode
/// throw only this type.
class ApiException implements Exception {
  const ApiException(
    this.kind, {
    String? message,
    this.statusCode,
    this.code,
    this.fieldErrors = const {},
    this.data = const {},
  }) : _msg = message;

  final ApiErrorKind kind;
  final String? _msg;
  final int? statusCode;

  /// Machine-readable code from the server, e.g. `invalid_credentials`.
  final String? code;

  /// Server-side validation errors keyed by field name.
  final Map<String, String> fieldErrors;

  /// Extra payload (e.g. `attemptsLeft`, `retryAfterSeconds`).
  final Map<String, dynamic> data;

  const ApiException.network([String? message])
    : this(ApiErrorKind.network, message: message);

  bool get isNetwork =>
      kind == ApiErrorKind.network || kind == ApiErrorKind.timeout;

  /// 4xx-style rejections. A replayed offline action that fails with one of
  /// these is dropped, not retried.
  bool get isRejection => switch (kind) {
    ApiErrorKind.forbidden ||
    ApiErrorKind.notFound ||
    ApiErrorKind.conflict ||
    ApiErrorKind.validation ||
    ApiErrorKind.locked => true,
    _ => false,
  };

  String get message => _msg ?? defaultMessage(kind);

  static String defaultMessage(ApiErrorKind kind) => switch (kind) {
    ApiErrorKind.network => 'No connection. Check your network and try again.',
    ApiErrorKind.timeout =>
      'The server took too long to respond. Please try again.',
    ApiErrorKind.unauthorized => 'Your session expired. Please sign in again.',
    ApiErrorKind.forbidden => 'You do not have access to do that.',
    ApiErrorKind.notFound => 'This item no longer exists.',
    ApiErrorKind.conflict =>
      'Someone else changed this item. It has been refreshed.',
    ApiErrorKind.validation => 'Please correct the highlighted fields.',
    ApiErrorKind.locked => 'This account is temporarily locked.',
    ApiErrorKind.rateLimited =>
      'Too many requests. Please wait a moment and try again.',
    ApiErrorKind.server =>
      'Something went wrong on the server. Please try again shortly.',
    ApiErrorKind.cancelled => 'The request was cancelled.',
    ApiErrorKind.unknown => 'Something went wrong. Please try again.',
  };

  /// Maps any thrown object to an [ApiException].
  static ApiException from(Object error) {
    if (error is ApiException) return error;
    if (error is ProviderException) return from(error.exception);
    if (error is DioException) return fromDio(error);
    if (error is SocketException) return const ApiException.network();
    return ApiException(
      ApiErrorKind.unknown,
      message: null,
      data: {'cause': error.runtimeType.toString()},
    );
  }

  static ApiException fromDio(DioException e) {
    final inner = e.error;
    if (inner is ApiException) return inner;
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const ApiException(ApiErrorKind.timeout);
      case DioExceptionType.connectionError:
        return const ApiException.network();
      case DioExceptionType.cancel:
        return const ApiException(ApiErrorKind.cancelled);
      case DioExceptionType.badCertificate:
        return const ApiException(
          ApiErrorKind.network,
          message: 'The server certificate could not be verified.',
        );
      case DioExceptionType.badResponse:
      case DioExceptionType.unknown:
        break;
    }
    if (e.type == DioExceptionType.unknown && inner is SocketException) {
      return const ApiException.network();
    }
    final res = e.response;
    if (res == null) return const ApiException.network();
    return fromResponse(res.statusCode ?? 0, res.data);
  }

  /// Expected error body: `{ "code": "...", "message": "...",
  /// "fieldErrors": {"email": "..."}, ...extra }`.
  static ApiException fromResponse(int status, Object? body) {
    final map = body is Map
        ? Map<String, dynamic>.from(body)
        : <String, dynamic>{};
    final code = map['code'] as String?;
    final msg = map['message'] as String?;
    final fieldErrors = <String, String>{};
    final rawFields = map['fieldErrors'] ?? map['errors'];
    if (rawFields is Map) {
      rawFields.forEach((k, v) {
        fieldErrors['$k'] = v is List ? v.join(' ') : '$v';
      });
    }
    final kind = switch (status) {
      400 || 422 => ApiErrorKind.validation,
      401 => ApiErrorKind.unauthorized,
      403 => ApiErrorKind.forbidden,
      404 => ApiErrorKind.notFound,
      409 => ApiErrorKind.conflict,
      423 => ApiErrorKind.locked,
      429 => ApiErrorKind.rateLimited,
      >= 500 => ApiErrorKind.server,
      _ => ApiErrorKind.unknown,
    };
    return ApiException(
      kind,
      message: msg,
      statusCode: status,
      code: code,
      fieldErrors: fieldErrors,
      data: map,
    );
  }

  @override
  String toString() => 'ApiException($kind, $statusCode, $code)';
}
