# 5-minute demo script (MOCK mode)

Setup: `flutter run` (MOCK is the default). Use a phone or emulator in portrait.

| Time | Do | Say |
|---|---|---|
| 0:00 | Launch. Splash, then Sign in. | "Acoustic Sense is the phone companion for edge sensor nodes. The nodes listen to machines and detect anomalies on the device; only small alert and telemetry messages reach the backend, never raw audio." |
| 0:20 | Type `usman@acoustic.demo` with a wrong password, twice. | "Failed sign-ins count down to a lockout. Account state, such as disabled or pending, is only revealed after a correct password." |
| 0:35 | Sign in as `faaiz@acoustic.demo` / `Demo@12345` (Maintenance Engineer). | "Access is role-based and approved by an administrator." |
| 0:45 | Dashboard: point at the KPI grid (24 / 19 / 3 / 1 / 1) and "updated x s ago". Wait a few seconds for a score to flash. | "This is live: scores stream in over the real-time channel and changed values flash." |
| 1:05 | Tap the **Warning** KPI. | "Each KPI opens Machines filtered to that status." Show search, filter chips, sort, and the card/list toggle. |
| 1:25 | Back on Dashboard, tap **Pump P-101** in Needs attention. | "Line A, node AS-N-007, mounted on the drive-end bearing housing." Switch the range chips 1h / 24h / 7d. "Teal is the anomaly score, the dashed red line is the calibrated threshold, red dots are windows above it." Scroll to the Edge node card: firmware, int8 model size, inference time, Wi-Fi RSSI, pending offline events. |
| 2:00 | Tap the newest detection event (score 0.071). | Read the red callout: "Score 0.071 vs threshold 0.045, +58 %, sustained for 9 consecutive windows, delivered live over MQTT." |
| 2:20 | Tap **Acknowledge**, then **Assign to…** → Ayesha Tariq. | "Every action is logged with user and time; see the activity timeline." |
| 2:40 | Fill **Resolve with maintenance record**: Bearing replaced, 45 min, SKF 6205, tick Recalibrate. Tap **Mark as resolved**. | "The fix is recorded, and it also flags the node for recalibration. No command is pushed to the device; the node picks the flag up on its next check-in." |
| 3:05 | Alerts tab: header counts, filter sheet, **swipe right** on an open alert. | "Swipe to acknowledge, for engineers and admins only." |
| 3:20 | Nodes tab: KPI chips, then open **AS-N-011**. | "Degraded: weak signal and 12 events waiting in its offline log." Show the RSSI and uptime charts and the Configuration card. |
| 3:45 | Profile (avatar) → Demo tools → **Simulate offline** on. Go to Alerts and acknowledge an alert. | "No network: cached data with a timestamp, and the acknowledgement is queued (Pending sync)." Switch it off: "It syncs automatically. If someone else had already resolved the alert, you would get a clear message instead." |
| 4:15 | Wait about a minute on Dashboard (or keep demoing): a new Warning alert and notification appear; the bell badge increments. Tap the notification. | "Push or in-app notifications deep-link straight to the alert." |
| 4:30 | More → Reports: Alert summary, 30 days → Generate → **Share as PDF**. | "Summary, chart and table, exported as CSV or PDF. Viewers can do this too." |
| 4:45 | Sign out; sign in as `admin@acoustic.demo`. More → Users → Pending requests → Approve Hira. Show Settings → Detection defaults. | "Admins approve access, manage roles and sites, and tune detection. The last admin can't be demoted or disabled." |
| 5:00 | End. | "Everything you saw runs against the real REST API with one flag: `API_BASE_URL`." |
