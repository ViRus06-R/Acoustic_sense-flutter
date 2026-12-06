import 'dart:async';
import 'dart:io' show Platform;

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../utils/log.dart';

/// Push and local notification abstraction.
///
/// The app builds and runs WITHOUT Firebase credentials: by default only
/// local notifications are used (alerts raised while the app is open).
/// With `--dart-define=ENABLE_FIREBASE=true` and google-services.json added,
/// remote push (FCM) is enabled too.
abstract class PushService {
  Future<void> init();

  /// Whether the OS requires a runtime prompt (Android 13+, iOS).
  Future<bool> needsPermissionPrompt();
  Future<bool> requestPermission();

  /// Device token for remote push, or null when remote push is unavailable.
  Future<String?> deviceToken();
  Stream<String> get onTokenRefresh;

  /// Emits an alertId when the user taps a notification.
  Stream<String> get onAlertTapped;

  Future<void> showAlert({
    required String alertId,
    required String title,
    required String body,
  });
}

class NoopPushService implements PushService {
  final _taps = StreamController<String>.broadcast();
  final shown = <String>[];

  @override
  Future<void> init() async {}
  @override
  Future<bool> needsPermissionPrompt() async => false;
  @override
  Future<bool> requestPermission() async => true;
  @override
  Future<String?> deviceToken() async => null;
  @override
  Stream<String> get onTokenRefresh => const Stream.empty();
  @override
  Stream<String> get onAlertTapped => _taps.stream;
  @override
  Future<void> showAlert({
    required String alertId,
    required String title,
    required String body,
  }) async => shown.add(alertId);

  /// Test helper: simulate a notification tap.
  void simulateTap(String alertId) => _taps.add(alertId);
}

/// flutter_local_notifications + optional Firebase Cloud Messaging.
class DevicePushService implements PushService {
  DevicePushService({required this.enableFirebase});

  final bool enableFirebase;
  final _local = FlutterLocalNotificationsPlugin();
  final _taps = StreamController<String>.broadcast();
  bool _firebaseReady = false;
  bool _initialised = false;

  static const _channel = AndroidNotificationChannel(
    'machine_alerts',
    'Machine alerts',
    description: 'Anomaly, warning and offline alerts from monitored machines',
    importance: Importance.high,
  );

  @override
  Future<void> init() async {
    if (_initialised) return;
    _initialised = true;
    try {
      await _local.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
          iOS: DarwinInitializationSettings(
            requestAlertPermission: false,
            requestBadgePermission: false,
            requestSoundPermission: false,
          ),
        ),
        onDidReceiveNotificationResponse: (r) {
          final id = r.payload;
          if (id != null && id.isNotEmpty) _taps.add(id);
        },
      );
      await _local
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.createNotificationChannel(_channel);
      final launch = await _local.getNotificationAppLaunchDetails();
      final payload = launch?.notificationResponse?.payload;
      if ((launch?.didNotificationLaunchApp ?? false) && payload != null) {
        scheduleMicrotask(() => _taps.add(payload));
      }
    } catch (e) {
      Log.w('local notifications unavailable', e);
    }

    if (!enableFirebase) return;
    try {
      await Firebase.initializeApp();
      _firebaseReady = true;
      FirebaseMessaging.onMessageOpenedApp.listen((m) {
        final id = m.data['alertId'];
        if (id is String) _taps.add(id);
      });
      FirebaseMessaging.onMessage.listen((m) {
        final id = m.data['alertId'];
        if (id is String) {
          showAlert(
            alertId: id,
            title: m.notification?.title ?? 'Machine alert',
            body: m.notification?.body ?? '',
          );
        }
      });
      final initial = await FirebaseMessaging.instance.getInitialMessage();
      final id = initial?.data['alertId'];
      if (id is String) scheduleMicrotask(() => _taps.add(id));
    } catch (e) {
      // No google-services.json / GoogleService-Info.plist: stay local-only.
      Log.w('Firebase not configured; remote push disabled', e);
    }
  }

  @override
  Future<bool> needsPermissionPrompt() async {
    try {
      if (Platform.isAndroid) {
        final android = _local
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >();
        final enabled = await android?.areNotificationsEnabled();
        return enabled == false;
      }
      return Platform.isIOS;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<bool> requestPermission() async {
    try {
      if (Platform.isAndroid) {
        final granted = await _local
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >()
            ?.requestNotificationsPermission();
        return granted ?? false;
      }
      if (Platform.isIOS) {
        final granted = await _local
            .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin
            >()
            ?.requestPermissions(alert: true, badge: true, sound: true);
        if (_firebaseReady) {
          await FirebaseMessaging.instance.requestPermission();
        }
        return granted ?? false;
      }
    } catch (e) {
      Log.w('notification permission request failed', e);
    }
    return false;
  }

  @override
  Future<String?> deviceToken() async {
    if (!_firebaseReady) return null;
    try {
      // FCM v17: register() then receive the installation id on onRegistered.
      final id = FirebaseMessaging.instance.onRegistered.first.timeout(
        const Duration(seconds: 15),
      );
      await FirebaseMessaging.instance.register();
      return await id;
    } catch (_) {
      return null;
    }
  }

  @override
  Stream<String> get onTokenRefresh => _firebaseReady
      ? FirebaseMessaging.instance.onRegistered
      : const Stream.empty();

  @override
  Stream<String> get onAlertTapped => _taps.stream;

  var _nextId = 1;

  @override
  Future<void> showAlert({
    required String alertId,
    required String title,
    required String body,
  }) async {
    try {
      await _local.show(
        id: _nextId++,
        title: title,
        body: body,
        payload: alertId,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            _channel.id,
            _channel.name,
            channelDescription: _channel.description,
            importance: Importance.high,
            priority: Priority.high,
            category: AndroidNotificationCategory.alarm,
          ),
          iOS: const DarwinNotificationDetails(),
        ),
      );
    } catch (e) {
      Log.w('could not show notification', e);
    }
  }
}
