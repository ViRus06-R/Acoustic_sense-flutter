// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthTokens _$AuthTokensFromJson(Map<String, dynamic> json) => _AuthTokens(
  accessToken: json['accessToken'] as String,
  refreshToken: json['refreshToken'] as String,
);

Map<String, dynamic> _$AuthTokensToJson(_AuthTokens instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
    };

_LoginResponse _$LoginResponseFromJson(Map<String, dynamic> json) =>
    _LoginResponse(
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
      user: AppUser.fromJson(json['user'] as Map<String, dynamic>),
      sessionTimeoutMinutes:
          (json['sessionTimeoutMinutes'] as num?)?.toInt() ?? 30,
    );

Map<String, dynamic> _$LoginResponseToJson(_LoginResponse instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
      'user': instance.user.toJson(),
      'sessionTimeoutMinutes': instance.sessionTimeoutMinutes,
    };

_MeResponse _$MeResponseFromJson(Map<String, dynamic> json) => _MeResponse(
  user: AppUser.fromJson(json['user'] as Map<String, dynamic>),
  sessionTimeoutMinutes: (json['sessionTimeoutMinutes'] as num?)?.toInt() ?? 30,
);

Map<String, dynamic> _$MeResponseToJson(_MeResponse instance) =>
    <String, dynamic>{
      'user': instance.user.toJson(),
      'sessionTimeoutMinutes': instance.sessionTimeoutMinutes,
    };

_RegistrationRequest _$RegistrationRequestFromJson(Map<String, dynamic> json) =>
    _RegistrationRequest(
      name: json['name'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
      requestedSiteIds:
          (json['requestedSiteIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      reason: json['reason'] as String?,
      acknowledged: json['acknowledged'] as bool,
    );

Map<String, dynamic> _$RegistrationRequestToJson(
  _RegistrationRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'email': instance.email,
  'password': instance.password,
  'requestedSiteIds': instance.requestedSiteIds,
  'reason': ?instance.reason,
  'acknowledged': instance.acknowledged,
};

_ActiveSession _$ActiveSessionFromJson(Map<String, dynamic> json) =>
    _ActiveSession(
      id: json['id'] as String,
      device: json['device'] as String,
      location: json['location'] as String?,
      lastActiveAt: DateTime.parse(json['lastActiveAt'] as String),
      current: json['current'] as bool? ?? false,
    );

Map<String, dynamic> _$ActiveSessionToJson(_ActiveSession instance) =>
    <String, dynamic>{
      'id': instance.id,
      'device': instance.device,
      'location': ?instance.location,
      'lastActiveAt': instance.lastActiveAt.toIso8601String(),
      'current': instance.current,
    };

_PublicSite _$PublicSiteFromJson(Map<String, dynamic> json) =>
    _PublicSite(id: json['id'] as String, name: json['name'] as String);

Map<String, dynamic> _$PublicSiteToJson(_PublicSite instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_ProfileUpdate _$ProfileUpdateFromJson(Map<String, dynamic> json) =>
    _ProfileUpdate(
      name: json['name'] as String,
      phone: json['phone'] as String?,
      notifyVia: $enumDecode(_$NotifyViaEnumMap, json['notifyVia']),
    );

Map<String, dynamic> _$ProfileUpdateToJson(_ProfileUpdate instance) =>
    <String, dynamic>{
      'name': instance.name,
      'phone': ?instance.phone,
      'notifyVia': _$NotifyViaEnumMap[instance.notifyVia]!,
    };

const _$NotifyViaEnumMap = {
  NotifyVia.push: 'push',
  NotifyVia.email: 'email',
  NotifyVia.pushAndEmail: 'push_and_email',
};
