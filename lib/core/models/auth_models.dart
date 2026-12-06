import 'package:freezed_annotation/freezed_annotation.dart';

import 'models.dart';

part 'auth_models.freezed.dart';
part 'auth_models.g.dart';

@freezed
abstract class AuthTokens with _$AuthTokens {
  const factory AuthTokens({
    required String accessToken,
    required String refreshToken,
  }) = _AuthTokens;

  factory AuthTokens.fromJson(Map<String, dynamic> json) =>
      _$AuthTokensFromJson(json);
}

@freezed
abstract class LoginResponse with _$LoginResponse {
  const factory LoginResponse({
    required String accessToken,
    required String refreshToken,
    required AppUser user,
    @Default(30) int sessionTimeoutMinutes,
  }) = _LoginResponse;

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);
}

@freezed
abstract class MeResponse with _$MeResponse {
  const factory MeResponse({
    required AppUser user,
    @Default(30) int sessionTimeoutMinutes,
  }) = _MeResponse;

  factory MeResponse.fromJson(Map<String, dynamic> json) =>
      _$MeResponseFromJson(json);
}

@freezed
abstract class RegistrationRequest with _$RegistrationRequest {
  const factory RegistrationRequest({
    required String name,
    required String email,
    required String password,
    @Default(<String>[]) List<String> requestedSiteIds,
    String? reason,
    required bool acknowledged,
  }) = _RegistrationRequest;

  factory RegistrationRequest.fromJson(Map<String, dynamic> json) =>
      _$RegistrationRequestFromJson(json);
}

@freezed
abstract class ActiveSession with _$ActiveSession {
  const factory ActiveSession({
    required String id,
    required String device,
    String? location,
    required DateTime lastActiveAt,
    @Default(false) bool current,
  }) = _ActiveSession;

  factory ActiveSession.fromJson(Map<String, dynamic> json) =>
      _$ActiveSessionFromJson(json);
}

/// Public sign-up options (site names for the request-access form).
@freezed
abstract class PublicSite with _$PublicSite {
  const factory PublicSite({required String id, required String name}) =
      _PublicSite;

  factory PublicSite.fromJson(Map<String, dynamic> json) =>
      _$PublicSiteFromJson(json);
}

@freezed
abstract class ProfileUpdate with _$ProfileUpdate {
  const factory ProfileUpdate({
    required String name,
    String? phone,
    required NotifyVia notifyVia,
  }) = _ProfileUpdate;

  factory ProfileUpdate.fromJson(Map<String, dynamic> json) =>
      _$ProfileUpdateFromJson(json);
}
