# Architecture note

## Layers (feature-first)

```
lib/
  main.dart              bootstrap: config → Hive → ProviderScope overrides
  app.dart               MaterialApp.router, theme, 1.3× text clamp, SessionGuard
  core/
    config/              AppConfig from --dart-define (LIVE vs MOCK, flags)
    theme/app_theme.dart the ONE theme file: colour/spacing/radius/text tokens + ThemeData
    models/              freezed + json_serializable models, enums, query objects
    domain/              shared rules: evaluateSeverity, deriveNodeStatus, rssiBucket, Permissions
    network/             Dio client, ApiException mapping, AuthInterceptor (refresh once + replay)
    storage/             KeyValueStore (Hive / memory), TokenStore (secure storage), CacheStore
    offline/             ActionQueue (persistent FIFO of safe write actions)
    realtime/            RealtimeEvent types, WebSocket channel with backoff
    application/         cross-feature state: connectivity, site scope, cache-through fetch,
                         sync/replay, realtime controller
    push/                PushService (Noop / local notifications + optional FCM)
    security/            biometrics, FLAG_SECURE screens
    mock/                deterministic MockBackend, MockGateway, mock real-time ticker
    router/              go_router with auth/role guards and deep links
    widgets/             design-system widgets (cards, pills, KPI, charts, states)
  features/<name>/
    data/                Repository interface + Api… (LIVE) + Mock… implementation
    application/         Riverpod Notifiers / AsyncNotifiers (business logic)
    presentation/        screens and small widgets (no business logic)
```

## Key decisions

* **One UI, two data sources.** Every repository has an `Api` and a `Mock`
  implementation; `core/providers.dart` chooses between them from
  `AppConfig.mode`. The mock enforces the server rules (roles, site access,
  lockout, last-admin, validation, 409 conflicts), so the error handling is
  exercised without a backend.
* **Riverpod 3 Notifiers** hold the state. Lists are `AsyncNotifier`s that
  (1) fetch through `cachedFetch` (network first, falling back to the Hive
  snapshot when offline), (2) subscribe to real-time events and patch items in
  place, (3) re-fetch when `dataRefreshProvider` is bumped after a reconnect or
  replay.
* **Auth.** The access token lives in memory (`AccessTokenHolder`); the refresh
  token is in `flutter_secure_storage`, written only when "Remember me" is on.
  `AuthInterceptor` shares one refresh between concurrent 401s, replays the
  failed request, and calls `expireSession()` when the refresh fails. The
  router then sends the user to sign-in with "Your session expired" and returns
  them to the previous screen afterwards. `SessionGuard` enforces the server
  idle timeout, the biometric lock after N minutes in the background, and pauses
  real-time in the background.
* **Offline.** `isOnlineProvider` = device connectivity AND NOT the demo switch.
  Offline screens show the cached snapshot read-only under the banner
  "Offline. Showing last saved data (updated HH:mm)". Only acknowledge and
  mark-read actions can be queued; destructive admin actions cannot even be
  expressed in `PendingActionType`. Replay removes successes, drops 4xx
  rejections with a clear message ("…someone else already updated it"), and
  stops at the first network failure.
* **Severity rule in one place.** `evaluateSeverity` is used by the mock seed and
  ticker, and the unit tests check that it produces the 24/19/3/1/1 fleet.
* **Push** sits behind `PushService`. Without Firebase files the app still builds
  and shows local notifications for live alerts while it is open, respecting the
  user's *Notify via* and the severity × channel matrix. Taps go to `/alert/:id`.
* **Design system.** Every colour is a token in `AppColors`. Status is always a
  dot **and** text (`StatusPill`), scores use tabular figures and three decimals,
  charts carry text descriptions for TalkBack, touch targets are ≥ 48 dp, and
  text scaling is clamped at 1.3×. A smoke test renders every screen at 1.3× on
  a 360 dp phone.
* **Security.** No secrets in the repository; certificate validation is on;
  cleartext HTTP only in debug builds (`src/debug` network security config);
  release refuses an `http://` base URL; logs carry no headers or bodies and pass
  through a redactor (tokens, passwords, emails); `debugPrint` is a no-op in
  release; FLAG_SECURE on the sign-in and Users screens; `allowBackup=false`.

## Data flow example: acknowledge an alert

```
AlertDetailScreen ─tap─▶ AlertDetailController.acknowledge()
  └▶ AlertActions.acknowledge(alert)
       online:  AlertsRepository.acknowledge → patch list + invalidate counts/dashboard
       offline: ActionQueue.enqueue(acknowledgeAlert) → optimistic "Acknowledged" + "Pending sync"
  connectivity back ─▶ PendingSync.replay() ─▶ success | 409 message ─▶ dataRefresh.bump()
```
