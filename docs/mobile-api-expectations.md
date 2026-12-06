# Mobile API expectations

This repository contains no backend code or API docs. This file is the contract
the mobile app was built against: every endpoint the app calls, with the
request and response shapes it parses. Every endpoint is implemented by the
in-app MOCK backend (`lib/core/mock/mock_backend.dart`), so you can treat that
file as an executable reference for the rules described here.

Endpoints marked **GAP** are ones a typical backend for this system may not
have yet (mobile-specific or convenience endpoints). They work in MOCK mode
only until the backend adds them.

## Conventions

* Base URL from `--dart-define=API_BASE_URL`. All paths below are relative to it.
* JSON request and response bodies; field names are **camelCase**.
* Enum values are **snake_case** strings, e.g. `"anomaly"`, `"mqtt_live"`,
  `"push_and_email"`, `"engineer"`.
* Timestamps are ISO-8601 with an offset (UTC preferred). The app displays them in
  the organisation timezone (default Asia/Karachi).
* Auth: `Authorization: Bearer <accessToken>` on every call except those marked
  *public*.
* Lists that can grow are paginated:
  `?page=1&pageSize=24` → `{ "items": [...], "total": 132, "page": 1, "pageSize": 24 }`.
  Multi-value filters are comma-separated (`status=open,acknowledged`).
* Every result is scoped to the sites the caller can access. Admins see all
  sites.

### Error body (all non-2xx)

```json
{ "code": "invalid_credentials", "message": "Human readable text",
  "fieldErrors": { "email": "Already registered" }, "...extra": "..." }
```

| Status | App behaviour |
|--------|---------------|
| 400 / 422 | Validation. `fieldErrors` are shown under the matching form fields |
| 401 | Access token expired. Refresh **once**, replay the request; if refresh fails, sign out with "Your session expired" |
| 403 | "You do not have access" screen, or a message for actions |
| 404 | "This item no longer exists" |
| 409 | Conflict (e.g. alert already resolved). Message, then refresh |
| 410 | Expired deep-link token (verify / reset / set password) |
| 423 | Account locked (`retryAfterSeconds`) |
| 429 | Rate limited |
| 5xx / timeout | Friendly retry message; offline-queued actions are kept |

## Auth — `/api/auth/*`

| Method & path | Auth | Body | Response |
|---|---|---|---|
| `POST /api/auth/login` | public | `{email, password}` | `LoginResponse` |
| `POST /api/auth/refresh` | public | `{refreshToken}` | `{accessToken, refreshToken}`. The refresh token **rotates** |
| `POST /api/auth/logout` | bearer | `{refreshToken}` | 204. Revokes this session |
| `GET /api/auth/me` | bearer | – | `{user: AppUser, sessionTimeoutMinutes}` |
| `POST /api/auth/register` | public | `{name, email, password, requestedSiteIds[], reason?, acknowledged: true}` | 204 (same answer whether or not the email exists) |
| `POST /api/auth/resend-verification` | public | `{email}` | 204 |
| `POST /api/auth/verify-email` | public | `{token}` | 204, or 410 `link_expired` |
| `POST /api/auth/forgot-password` | public | `{email}` | 204 always (no account enumeration) |
| `POST /api/auth/reset-password` | public | `{token, password}` | 204, 410 `link_expired`, 422 `fieldErrors.password` |
| `POST /api/auth/set-password` | public | `{token, password}` | as above (administrator-created users) |
| `POST /api/auth/change-password` | bearer | `{currentPassword, newPassword}` | 204, 422 `fieldErrors.currentPassword/newPassword` |
| `GET /api/auth/password-policy` **GAP** | public | – | `{minLength, requireUpper, requireNumber, requireSymbol}` |
| `GET /api/auth/public-sites` **GAP** | public | – | `[{id, name}]` for the request-access form |
| `GET /api/auth/sessions` | bearer | – | `[{id, device, location?, lastActiveAt, current}]` |
| `DELETE /api/auth/sessions/{id}` | bearer | – | 204 |
| `POST /api/auth/sessions/revoke-all` | bearer | – | 204 ("Sign out everywhere") |

`LoginResponse`:

```json
{ "accessToken": "…", "refreshToken": "…", "sessionTimeoutMinutes": 30,
  "user": { "id": "u-1", "name": "Hamza Ranjha", "email": "…", "role": "admin",
            "siteIds": ["site-wah"], "notifyVia": "push_and_email", "status": "active",
            "phone": null, "locked": false } }
```

Login failures (`code`). Account state is revealed **only after a correct
password**:

| code | status | extra |
|---|---|---|
| `invalid_credentials` | 401 | `attemptsLeft` (int) → "N attempts left before lock" |
| `account_locked` | 423 | `retryAfterSeconds` → "Account locked, try again in mm:ss" |
| `pending_approval` | 403 | `submittedAt`, `name` → "Waiting for approval" |
| `account_rejected` | 403 | `message` |
| `account_disabled` | 403 | `message` |
| `email_unverified` | 403 | – |

## Profile and devices

| Method & path | Body | Response |
|---|---|---|
| `PATCH /api/me/profile` **GAP** | `{name, phone?, notifyVia}` | `AppUser` |
| `POST /api/devices` **GAP** | `{token, platform: "android"|"ios"}` | 204 (register the FCM id for push) |
| `DELETE /api/devices/{token}` **GAP** | – | 204 |

## Sites

| Method & path | Notes |
|---|---|
| `GET /api/sites` | `[Site]` the caller can access: `{id, name, archived, lines: [{id, name, siteId, archived}]}` |
| `POST /api/sites` | admin; `{name}`; 422 `fieldErrors.name` if duplicate |
| `PATCH /api/sites/{id}` | admin; `{name}` |
| `POST /api/sites/{id}/archive` | admin; 409 if active machines remain |
| `POST /api/sites/{id}/lines` | admin; `{name}` → `Line` |
| `PATCH /api/lines/{id}` | admin; `{name}` |
| `POST /api/lines/{id}/archive` | admin; 409 if active machines remain |

## Dashboard

`GET /api/dashboard?siteId=&lineId=` **GAP** (a mobile aggregate; otherwise the
app would need four calls):

```json
{ "kpis": {"monitored":24,"healthy":19,"warning":3,"anomaly":1,"offline":1},
  "attention": [Machine…],            // anomaly, offline and warning; most severe first
  "recentAlerts": [Alert…],           // latest 5
  "fleetSeries": {"threshold":0.046,"points":[{"t":"…","score":0.021}]},  // mean score, 24 h, 15-min steps
  "updatedAt": "…" }
```

## Machines

| Method & path | Notes |
|---|---|
| `GET /api/machines` | `?siteId&lineId&q&type&status&sort&page&pageSize` (page size 24). `sort` = `severity`, `score`, `name`, `last_event`. Paginated `Machine` |
| `GET /api/machines/{id}` | `Machine` |
| `GET /api/machines/{id}/scores?range=1h|24h|7d|30d` **GAP** if absent | `{threshold, points:[{t, score}]}`. Suggested steps: 1 min / 15 min / 1 h / 4 h |
| `POST /api/machines` | admin; `MachineDraft {name, type, siteId, lineId, nodeId?, notes?}`. 422 `fieldErrors.name` when not unique per site, `fieldErrors.nodeId` when the node is already assigned |
| `PATCH /api/machines/{id}` | admin; `MachineDraft` |
| `POST /api/machines/{id}/archive` | admin |

`Machine`:

```json
{ "id":"m-p-101","name":"Pump P-101","type":"pump","siteId":"site-wah","siteName":"Wah Plant",
  "lineId":"line-a","lineName":"Line A","nodeId":"AS-N-007","status":"anomaly",
  "score":0.071,"threshold":0.045,"lastEventAt":"…","lastSeenAt":null,
  "sparkline":[0.02,…,0.071],          // ~24 recent points, oldest first
  "mountingNote":"mounted on drive-end bearing housing","notes":null,"archived":false }
```

`status`: `normal` (shown as Healthy), `warning`, `anomaly`, `offline`.
`type`: `pump`, `fan`, `motor`, `gearbox`, `compressor`, `conveyor`.

## Alerts

| Method & path | Notes |
|---|---|
| `GET /api/alerts` | `?siteId&lineId&status&severity&machineId&nodeId&from&to&page&pageSize` (30). Paginated, newest first |
| `GET /api/alerts/counts?siteId&lineId` **GAP** | `{open, acknowledged, resolvedThisMonth}` (header and tab badge) |
| `GET /api/alerts/{id}` | `Alert` |
| `POST /api/alerts/{id}/acknowledge` | engineer/admin → `Alert`. Idempotent if already acknowledged; **409** if resolved |
| `GET /api/alerts/{id}/assignees` **GAP** | active engineers/admins with access to the alert's site → `[AppUser]` |
| `POST /api/alerts/{id}/assign` | `{userId}` → `Alert`; 422 `fieldErrors.assignee`; 409 if resolved |
| `POST /api/alerts/{id}/resolve` | `MaintenanceRecord` → `Alert`; 409 if already resolved |

`Alert`:

```json
{ "id":"A-2311","machineId":"m-p-101","machineName":"Pump P-101","nodeId":"AS-N-007",
  "siteId":"site-wah","lineName":"Line A","score":0.071,"threshold":0.045,
  "severity":"anomaly","status":"open","detectedAt":"…","durationSec":5760,
  "consecutiveWindows":9,"deliveredVia":"mqtt_live","assigneeId":null,"assigneeName":null,
  "maintenanceRecord":null,
  "timeline":[{"type":"created","at":"…","actorName":null,"detail":"Detected on AS-N-007 · MQTT live"}] }
```

* `severity`: `warning`, `anomaly`, `offline`. `status`: `open`, `acknowledged`, `resolved`.
* `deliveredVia`: `mqtt_live`, `offline_log_sync`.
* `timeline[].type`: `created`, `acknowledged`, `assigned`, `resolved`, `note`.
* `MaintenanceRecord`: `{action, notes?, downtimeMinutes?, parts?, recalibrateAfterFix}`.
  `action` is one of `bearing_replaced, lubricated, realigned, rebalanced,
  belt_replaced, seal_replaced, tightened, cleaned, inspected_no_fault,
  sensor_remounted, other`. When `recalibrateAfterFix` is true, the server sets
  the node's `recalibrationRequested` flag.

## Nodes

| Method & path | Notes |
|---|---|
| `GET /api/nodes` | `?siteId&lineId&status&firmware&outdated=true&pendingLogs=true` → `[EdgeNode]` (not paginated; one site has tens of nodes) |
| `GET /api/nodes/summary?siteId&lineId` **GAP** | `{total, online, offline, degraded, offlineLogsPending, firmwareOutdated}` |
| `GET /api/nodes/firmware` **GAP** | `["1.4.2","1.3.0",…]` for the filter |
| `GET /api/nodes/{id}` | `EdgeNode` |
| `GET /api/nodes/{id}/metrics?range=` **GAP** | `[{t, rssi, uptimePct, heartbeats}]` (RSSI and heartbeat/uptime charts) |
| `GET /api/nodes/{id}/sync-history` **GAP** | `[{syncedAt, events, from, to}]` offline log sync batches |
| `PATCH /api/nodes/{id}/config` | engineer/admin; `{threshold, persistenceWindows, heartbeatIntervalS}`; 422 `fieldErrors.*` |
| `POST /api/nodes/{id}/recalibration` | engineer/admin; **sets a flag only**, never a live command to the device → `EdgeNode` |
| `POST /api/nodes` | admin; `{id:"AS-N-025", siteId, lineId?, machineId?, mountingNote?}` → `NodeCredentials` **returned once** |
| `POST /api/nodes/{id}/rotate-credentials` | admin → `NodeCredentials` (returned once) |
| `POST /api/nodes/{id}/decommission` | admin |

`EdgeNode`:

```json
{ "id":"AS-N-007","siteId":"site-wah","siteName":"Wah Plant","lineId":"line-a","lineName":"Line A",
  "machineId":"m-p-101","machineName":"Pump P-101","status":"online","lastHeartbeat":"…",
  "firmware":"1.4.2","latestFirmware":"1.4.2","model":"AE-MFCC v3 · int8 · 58 KB",
  "threshold":0.045,"thresholdCalibratedAt":"…","inferenceMs":14,"rssi":-58,
  "offlineEventsPending":0,"mountingNote":"…","recalibrationRequested":false,
  "persistenceWindows":3,"heartbeatIntervalS":30,"uptimePct":99.6 }
```

`NodeCredentials`: `{nodeId, username, password, brokerHost}`. The app shows
these once, with copy buttons, and never stores them.

## Notifications

| Method & path | Notes |
|---|---|
| `GET /api/notifications?page&pageSize` | Paginated `{id, alertId?, title, body, severity, createdAt, read}`, newest first |
| `GET /api/notifications/unread-count` **GAP** | `{unread}` |
| `POST /api/notifications/{id}/read` | 204 (may be replayed from the offline queue) |
| `POST /api/notifications/read-all` | 204 (may be replayed from the offline queue) |

## Reports

`POST /api/reports/generate` **GAP** (the server computes the report; the phone
only renders it and builds CSV/PDF locally):

Request `ReportRequest`:
`{type: alert_summary|machine_health|downtime|node_availability, period: last7_days|last30_days|this_month|custom, from, to, siteId?, lineId?, machineIds[], severity?}`

Response `ReportResult`:

```json
{ "id":"R-…","title":"Alert summary","request":{…},"generatedAt":"…",
  "filters":["1 Dec 2026 - 5 Dec 2026","Wah Plant"],
  "summary":[{"label":"Total alerts","value":"42"}],
  "chartTitle":"Alerts by machine (top 8)","chart":[{"label":"P-101","value":7}],
  "columns":["Alert","Machine",…],"rows":[["#A-2311","Pump P-101",…]] }
```

Viewers may generate and export reports for their sites. The last 20 reports
are kept on the device.

## Users and audit (admin)

| Method & path | Notes |
|---|---|
| `GET /api/users?q=` | `[AppUser]` excluding pending requests |
| `GET /api/users/requests` | pending access requests (`requestReason`, `requestedSiteIds`, `createdAt`) |
| `POST /api/users` | `UserDraft {name, email, role, siteIds, notifyVia, phone?}`; the server emails a set-password link |
| `PATCH /api/users/{id}` | `UserDraft`; **422/409 when demoting the last active admin** |
| `POST /api/users/{id}/password-reset` | sends a reset link |
| `POST /api/users/{id}/disable` / `enable` | **409 for self-disable or the last active admin** |
| `POST /api/users/{id}/unlock` | clears lockout |
| `POST /api/users/requests/{id}/approve` | `{role, siteIds, notifyVia}` |
| `POST /api/users/requests/{id}/reject` | `{reason?}` |
| `GET /api/audit?q&action&from&to&page&pageSize` | paginated `{id, at, actorName, action, target, detail?}`; `action` is filtered by prefix (`alert`, `user`, `node`, …) |

## Settings (admin)

| Method & path | Notes |
|---|---|
| `GET /api/settings` | `OrgSettings` |
| `PUT /api/settings/{general|detection|notifications|security|retention}` | The section body below → full `OrgSettings`; 422 with `fieldErrors` keyed by field name (`k`, `persistenceWindows`, `heartbeatTimeoutS`, `minLength`, `lockoutAttempts`, `sessionTimeoutMinutes`, `retentionDays`, `organisation`) |
| `GET /api/settings/notifications` **GAP** (readable by **every** role) | `NotificationMatrix`. The app uses it to decide which alerts may raise a push or local notification |
| `GET /api/settings/broker-status` | `{connected, uptimeSec, nodesOnline, nodesTotal, host, checkedAt}` (read-only) |
| `POST /api/settings/broker-status/test` | same shape plus `latencyMs`. The **backend** runs the test; the app never connects to the broker |
| `POST /api/settings/retention/purge` | `{confirm: "PURGE", olderThanDays}` → `{removed}` |

```json
{ "general":{"organisation":"…","timezone":"Asia/Karachi"},
  "detection":{"thresholdMethod":"mean_k_std","k":3.0,"persistenceWindows":3,"heartbeatTimeoutS":120,"warningRule":"both"},
  "notifications":{"anomaly":{"inApp":true,"push":true,"email":true},"warning":{…},"offline":{…}},
  "security":{"passwordPolicy":{"minLength":10,"requireUpper":true,"requireNumber":true,"requireSymbol":true},
              "lockoutAttempts":5,"lockoutMinutes":15,"sessionTimeoutMinutes":30,"selfRegistration":"request_access"},
  "retention":{"retentionDays":365} }
```

`selfRegistration`: `off`, `request_access`, `invite_only`.
`warningRule`: `rising_trend`, `brief_exceedance`, `both`.
`thresholdMethod`: `mean_k_std`, `percentile`.

## Real-time channel

`GET {ws|wss}://<host>/api/realtime` (path configurable) with header
`Authorization: Bearer <accessToken>`. The server sends events only for the
caller's sites. Each message is one JSON object:

```json
{ "type": "machine.updated", "data": { "machineId":"m-p-101","score":0.072,"status":"anomaly","threshold":0.045,"at":"…" } }
```

| type | data |
|---|---|
| `machine.updated` | `{machineId, score, status, threshold?, at}` (frequent; patched in place) |
| `alert.created` | `Alert` |
| `alert.updated` | `Alert` |
| `node.updated` | `{nodeId, status, lastHeartbeat?, rssi?}` |
| `notification.created` | `AppNotification` |
| `notification.count` | `{unread}` |

The client reconnects with exponential backoff (1 s → 30 s, with jitter) and
re-fetches visible data after reconnecting. It disconnects while the app is in
the background and reconnects in the foreground. Clients ignore unknown event
types.

## Severity rule (shared)

Implemented once in `lib/core/domain/health_rules.dart` (`evaluateSeverity`).
The server should apply the same rule:

* no heartbeat within `heartbeatTimeoutS` (default 120 s) → **Offline**
* score above threshold for `persistenceWindows` consecutive windows → **Anomaly**
* briefly above threshold, or a rising trend whose latest score is at least 75 % of the threshold → **Warning**
* otherwise → **Normal** (shown as Healthy)

Node status (`deriveNodeStatus`): Offline when the heartbeat is past the timeout;
Degraded when heartbeats are late (> 2 intervals), RSSI < -80 dBm, or offline
events are pending; otherwise Online.

## Gap summary

1. `GET /api/dashboard` (aggregate)
2. `GET /api/machines/{id}/scores?range=` (if score history is not exposed)
3. `GET /api/alerts/counts`
4. `GET /api/alerts/{id}/assignees`
5. `GET /api/nodes/summary`
6. `GET /api/nodes/firmware`
7. `GET /api/nodes/{id}/metrics?range=`
8. `GET /api/nodes/{id}/sync-history`
9. `GET /api/notifications/unread-count`
10. `POST /api/reports/generate`
11. `GET /api/settings/notifications` readable by all roles
12. `PATCH /api/me/profile`
13. `POST /api/devices`, `DELETE /api/devices/{token}`
14. `GET /api/auth/password-policy`, `GET /api/auth/public-sites` (public)
15. Mobile-friendly pagination (`page`/`pageSize` + `total`) on machines, alerts, notifications and audit
16. Real-time endpoint with Bearer-header auth and the event types above
