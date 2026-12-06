# Acoustic Sense (mobile)

Companion app for engineers and technicians who monitor industrial machine
health. ESP32-S3 edge nodes listen to machine sound and detect anomalies on the
device with a tiny model. Only compact alert and telemetry messages leave the
node; raw audio never does. This app talks **only** to the backend REST API and
its real-time channel. It never connects to the nodes or the MQTT broker, and it
never holds broker credentials.

Flutter (Android first; the code also targets iOS), Material 3 with a custom
design system, Riverpod, go_router, Dio, freezed/json_serializable and Hive.

> **Location:** this repository was already a Flutter project (`acoustic_sense`)
> with nothing else in it, so the app is built here at the repository root
> instead of in a nested `mobile/` folder.

## Modes

| Mode | When | Data |
|------|------|------|
| **MOCK** (default) | No `API_BASE_URL`, or `USE_MOCK=true` | Built-in deterministic fake backend with a live ticker. No network. |
| **LIVE** | `API_BASE_URL` set | REST backend + WebSocket real-time channel |

Both modes use the same screens. Every screen reads data through repository
interfaces, and each interface has an `Api…Repository` and a `Mock…Repository`.

## Demo sign-in accounts — MOCK MODE ONLY

> These accounts exist only inside the in-app mock backend. They are **demo only**
> and are not real credentials for any server.

| Role | Email | Password |
|------|-------|----------|
| Admin (Hamza Ranjha) | `admin@acoustic.demo` | `Demo@12345` |
| Maintenance Engineer (Faaiz Khan, all sites) | `faaiz@acoustic.demo` | `Demo@12345` |
| Maintenance Engineer (Ayesha Tariq, Wah Plant) | `ayesha@acoustic.demo` | `Demo@12345` |
| Viewer (Usman Ali, Wah Plant) | `usman@acoustic.demo` | `Demo@12345` |
| Disabled (Bilal Ahmed) | `bilal@acoustic.demo` | `Demo@12345` → "account disabled" |
| Pending approval (Hira Saeed) | `hira@acoustic.demo` | `Demo@12345` → "Waiting for approval" |
| Rejected request (Zara Malik) | `zara@acoustic.demo` | `Demo@12345` → "request not approved" |

Five wrong passwords lock an account for 15 minutes; the sign-in screen counts
the remaining time down. In MOCK mode, the deep-link token `demo-valid` is
accepted for email verification and password reset; any other token shows the
"link expired" state.

## Setup

Requirements: Flutter 3.50+ / Dart 3.14+ (stable). For Android builds you also
need the Android SDK and JDK 17.

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
```

On Windows, enable **Developer Mode** (Settings → For developers). Flutter
needs symlink support to build plugins.

## Run in MOCK mode

```bash
flutter run                       # MOCK is the default
flutter run --dart-define=USE_MOCK=true
```

The mock ticker changes scores every 3 s and raises a new Warning alert about
once a minute, so the live behaviour shows during a demo. **My profile → Demo
tools → Simulate offline** demonstrates the offline banner, cached data and
queued acknowledgements.

## Run in LIVE mode

```bash
# Android emulator -> backend on your laptop (the emulator reaches the host at 10.0.2.2)
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000

# Real phone on the same Wi-Fi -> use the laptop's LAN IP
flutter run --dart-define=API_BASE_URL=http://192.168.1.50:8000

# Production
flutter run --release --dart-define=API_BASE_URL=https://api.example.com
```

* Cleartext `http://` is allowed **only in debug builds**
  (`android/app/src/debug/res/xml/network_security_config.xml`). Release builds
  allow HTTPS only, and the app refuses to start in release with an `http://`
  base URL.
* Certificate validation is always on.
* The real-time endpoint defaults to `wss://<host>/api/realtime` (or `ws://` for
  `http`). Override it with `--dart-define=REALTIME_PATH=/ws`.

### All configuration flags (`--dart-define`)

| Flag | Default | Meaning |
|------|---------|---------|
| `API_BASE_URL` | empty | Backend base URL; empty = MOCK |
| `USE_MOCK` | `false` | Force MOCK even with a base URL |
| `REALTIME_PATH` | `/api/realtime` | WebSocket path |
| `ENABLE_FIREBASE` | `false` | Enable FCM remote push (needs Firebase files, below) |
| `SECURE_SCREENS` | `true` | Hide sign-in and Users from the app switcher and screenshots (Android FLAG_SECURE) |
| `BIOMETRIC_LOCK_MINUTES` | `2` | Background time before biometric unlock (if the user switched it on) |

## Push notifications (Firebase, optional)

The app builds and runs **without** Firebase. In that case alerts that arrive
while the app is open are shown as local notifications (flutter_local_notifications),
and tapping one opens Alert detail.

To enable remote push (FCM):

1. Create a Firebase project and add an Android app with package
   `com.acousticsense.mobile` (and an iOS app with bundle id
   `com.acousticsense.mobile` if needed).
2. Download `google-services.json` to `android/app/google-services.json`
   (iOS: `GoogleService-Info.plist` into `ios/Runner/` via Xcode). **Do not commit
   these files.**
3. Apply the Google services Gradle plugin:
   * `android/settings.gradle.kts` → `plugins { id("com.google.gms.google-services") version "4.4.4" apply false }`
   * `android/app/build.gradle.kts` → `plugins { id("com.google.gms.google-services") }`
4. Run with `--dart-define=ENABLE_FIREBASE=true`.

After sign-in, the app registers the FCM installation id with
`POST /api/devices`. Push payloads must include `data.alertId`; tapping the
notification deep-links to Alert detail. Before the Android 13+ permission
prompt, the app shows a short explanation. Notifications respect the user's
*Notify via* preference and the organisation's severity × channel matrix.

## Deep links

Scheme `acousticsense://app/...` (Android intent filter and iOS URL type):

* `acousticsense://app/verify-email?token=...`
* `acousticsense://app/reset-password?token=...`
* `acousticsense://app/set-password?token=...` (administrator-created users)
* `acousticsense://app/alert/A-2311`

Test on an emulator with:

```bash
adb shell am start -a android.intent.action.VIEW -d "acousticsense://app/reset-password?token=demo-valid"
```

## Build an APK

```bash
flutter build apk --debug                                              # MOCK
flutter build apk --release --dart-define=API_BASE_URL=https://api.example.com
# output: build/app/outputs/flutter-apk/
```

The release build is currently signed with the debug key (Flutter default).
Before distributing, add your own signing config to `android/app/build.gradle.kts`.

## Tests

```bash
flutter test                                       # unit + widget + headless end-to-end flow
flutter test integration_test/app_flow_test.dart  # same flow on a device or emulator
```

* `test/unit`: severity rule, node status derivation, RSSI buckets, mock seed
  totals, token-refresh interceptor, role visibility and last-admin rules,
  offline action queue, CSV escaping, log redaction, config, route guards.
* `test/widget`: sign in (valid / invalid / lockout / disabled / pending),
  dashboard in MOCK mode, resolve-form validation, role-gated buttons,
  offline + real-time behaviour, and a smoke test of every screen at 1.3×
  text on a 360 dp phone.
* `integration_test`: sign in → dashboard → Pump P-101 → alert → acknowledge →
  resolve with a maintenance record → sign out. The same flow also runs
  headless in `test/flows/`.

## Project layout

```
lib/
  core/       config, theme (design tokens), models, domain rules, network,
              storage, offline queue, real-time, push, security, mock backend,
              router, shared widgets
  features/   auth, dashboard, machines, alerts, nodes, notifications, reports,
              users, settings, profile, shell    (data / application / presentation)
docs/         mobile-api-expectations.md, architecture.md, demo-script.md
```

More detail is in [docs/architecture.md](docs/architecture.md), the backend
contract in [docs/mobile-api-expectations.md](docs/mobile-api-expectations.md),
and a 5-minute walkthrough in [docs/demo-script.md](docs/demo-script.md).
