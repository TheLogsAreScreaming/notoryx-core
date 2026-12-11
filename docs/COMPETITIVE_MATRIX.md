# NOTORYX Core: competitive matrix

Researched 2026-12-11. Builds on the 2026-12-03 artifact "NOTORYX Core: MeshCore Competitor Research"; see [Check of the 3 December research](#check-of-the-3-december-research) for what changed.

**How to read the cells**

- **Yes / Partial / No / Unknown.** A bracketed tag such as [O1] points to the source list at the end.
- **No†** means the feature is not listed in that app's own changelog, README or store listing. It is not proof the feature is missing.
- **n/a** means the row doesn't apply (for example, MeshCore repeater admin in a Meshtastic app).
- NOTORYX Core claims come from its own README [N1], Known limitations [N2] and a read-only look at its source [N4]. They say what the code ships, not what has been field-tested. [N2] says real-hardware coverage is thin.

**Apps compared**

| Short name | App | Type | Source |
|---|---|---|---|
| **NOTORYX** | NOTORYX Core 10.0.0 stable / 10.1.0-rc.28 | Flutter, MIT, a fork of MeshCore Open | [N1] |
| **Official** | MeshCore app by Liam Cottle, 1.52.0 (23 Nov 2026) | Flutter, closed source | [O1] [O2] |
| **Off. web** | Official web build at app.meshcore.nz | Same app in a browser | [O3] |
| **MCO** | MeshCore Open, BETA-99.0.5 (8 Dec 2026) | Flutter, MIT | [M1] [M2] |
| **MC1** | MeshCore One | Swift, GPL-3.0, iOS/macOS | [C1] |
| **Pomme** | PommeCore 26.11.21 | SwiftUI, Apple platforms | [P1] |
| **KIEKR** | KIEKR 0.8.2 (Android) / 0.2.3 (iOS TestFlight) | Closed source | [K1] |
| **MT-A** | Meshtastic Android 2.8.5 (27 Nov 2026) | Kotlin, GPL-3.0; indirect competitor | [T2] |
| **MT-i** | Meshtastic iOS 2.7.30 | Swift; indirect competitor | [T1] |

The Off. web column says "= Official" only where the feature is plain UI. Anything that depends on the browser (background running, Bluetooth, notifications) is marked Unknown unless a source covers it.

There are about 50 more MeshCore clients: desktop, terminal, web and niche apps such as MeshCore SAR, MeshCore TEAM, Nelos, meshGO!, MeshMapper and Offband. They are listed in [O3] and left out of the matrix because they are niche or barely active.

---

## 1. Feature matrix

### Platforms and distribution

| Feature | NOTORYX | Official | Off. web | MCO | MC1 | Pomme | KIEKR | MT-A | MT-i |
|---|---|---|---|---|---|---|---|---|---|
| Android build released | Yes, APK + Obtainium [N1] | Yes [O3] | n/a | Yes, website/Obtainium [M1] | No | No | Yes [K1] | Yes [T2] | No |
| On Google Play | **No** [N1] | Yes [O3] | n/a | Unknown (request [mco323]) | n/a | n/a | Yes [K1] | Yes [T2] | n/a |
| On F-Droid / IzzyOnDroid | **No** [N1] | No (request [mc728]) | n/a | No (open request [mco113]) | n/a | n/a | Unknown | Yes [T2] | n/a |
| iOS released | **No**, builds in CI only [N2] | Yes, 4.4★ from 114 ratings [O2] | n/a | Yes, iOS 16.4+ [M1] | Yes, App Store + TestFlight [C1] | Yes, 4.4★ from 5 ratings [P1] | TestFlight beta [K1] | n/a | Yes, 4.1★ from 874 ratings [T1] |
| macOS | Yes, **not notarized** [N1] | Yes, signed and notarized since 1.51.1 [O1] | n/a | Yes [M1] | Yes, Apple silicon [C1] | Yes [P1] | Unknown | Yes, desktop [T2] | Yes [T1] |
| Windows / Linux released | **No**, builds in CI only [N2] | Yes [O1] [O3] | n/a | Yes, Linux AppImage [M1] [M3] | No | No | Unknown | Yes, plus Flathub [T2] | No |
| Web | No, builds in CI only [N2] | n/a | Yes [O3] | Yes [M1] | No | No | No | Opt-in Wasm [T2] | No |

### Connection

| Feature | NOTORYX | Official | Off. web | MCO | MC1 | Pomme | KIEKR | MT-A | MT-i |
|---|---|---|---|---|---|---|---|---|---|
| Bluetooth / USB / TCP | All three [N1] | All three; TCP since 1.11 [O1] | Bluetooth and USB on web [O1] | All three; no USB on iOS, no TCP on web [M1] | Bluetooth + Wi-Fi [C1] | Bluetooth, Wi-Fi, USB on Mac [P1] | Unknown | Bluetooth + Wi-Fi [mta3727] | Bluetooth [T1]; TCP was requested [mt296] |
| Several radios connected at once | Yes, not field-tested [N1] [N2] | No† [O1] | No† | No (open request [mco119]) | Unknown | Unknown | Unknown | Unknown | Unknown |
| Background link / service | Yes [N1] | Partial: faster iOS background Bluetooth in 1.46 [O1] | Web push since 1.48 [O1] | Yes, kept alive since 99.0.4 [M3] | Live Activity [C1] | Unknown | Unknown | Unknown | Unknown |
| Clear alert when the radio link drops | Partial: opt-in automation trigger "WHEN radio disconnects" [N4] | **Complaint**: no alert when the link is down [O2] | Unknown | Partial: shows "Reconnecting" [M2] | Unknown | Unknown | Unknown | Unknown | Complaint about being stuck on "connecting" [mt1533] |

### Messaging

| Feature | NOTORYX | Official | Off. web | MCO | MC1 | Pomme | KIEKR | MT-A | MT-i |
|---|---|---|---|---|---|---|---|---|---|
| Unified Chats inbox | Yes [N1] | Yes, 1.52 [O1] | = Official | Yes [M2] | Unknown | Unknown | Unknown | Conversations list [T4] | Unknown |
| Quick / canned messages | Yes [N1] | Yes, 1.51 [O1] | = Official | Unknown | Unknown | Unknown | Unknown | Yes, Quick chat [T4] | Unknown |
| Replies (quoted) | Yes [N1] | No†: tagging only [O1] | = Official | Yes [M1] | Unknown | Yes, works with MC1 [P1] | Regional reply [K1] | Yes [T4] | Unknown |
| Reactions | Yes [N1] | No† [O1] | = Official | Yes, but disputed format [mco109] | Yes [C1] | Yes, works with MC1 [P1] | Unknown | Yes [T4] | Unknown |
| @mentions | Yes [N1] | Yes, 1.27 [O1] | = Official | Yes [M3] | Yes [C1] | Unknown | Unknown | Unknown | Unknown |
| Message search | Yes [N1] | Yes, 1.43 [O1] | = Official | Unknown | Unknown | Unknown | Unknown | Per conversation [T4] | Unknown |
| Drafts | Yes, per chat [N1] | Yes, 1.44 [O1] | = Official | Unknown | Unknown | Unknown | Unknown | Unknown | Unknown |
| Scheduled send | Yes [N1] | No† | No† | No† | No† | No† | No† | No† | No† |
| Offline send queue | Yes [N1] | No† | No† | No†: retries only [M1] | Unknown | Unknown | Unknown | Unknown | Unknown |
| Reply from notification | Yes [N1] | No† [O1] | Unknown | Yes, Android only [M1] | Yes, quick reply [C1] | Unknown | Unknown | Unknown | Unknown |
| Per-channel notifications (all / mentions / none) | Yes [N1] | Yes [O1] | = Official | Yes, mute [M1] | Unknown | Per group [P1] | Unknown | Mute with a duration [T4] | Unknown |
| **Muted chats left out of unread counts** | **No**: muted chats still count and show a number [N4] | **Yes**, request closed as done 2026-09-06 [mc1722] | = Official | Unknown | Unknown | Unknown | Unknown | Unknown | Unknown |
| Configurable DM retries | Yes, "Max Message Retries" [N4] | Yes, 1.51 [O1] | = Official | Yes [M1] | Unknown | Auto retries [P1] | Unknown | n/a | n/a |
| Spam filter | Yes, on device [N1] | No†; block sender only [O1] | = Official | Yes, rules + learning [M1] [M2] | Filtering + blocking [C1] | Blocking [P1] | Unknown | Unknown | Unknown |
| Image messages | Yes [N1] | No† [O1] | = Official | Yes; UX called confusing [mco520] | Unknown | Unknown | Unknown | Unknown | Unknown |
| On-device message translation | Yes, full build only [N1] | No†: UI languages only [O1] | = Official | Yes, optional [M1] | Unknown | Unknown | Unknown | Unknown | Unknown |
| Delivery shown at observers / hops | Yes, observer reach [N1] | Unknown | Unknown | Open request [mco350] | Unknown | Unknown | Yes [K1] | Yes, "proven" delivery labels [T4] | Unknown |

### Maps, paths and coverage

| Feature | NOTORYX | Official | Off. web | MCO | MC1 | Pomme | KIEKR | MT-A | MT-i |
|---|---|---|---|---|---|---|---|---|---|
| Live node map | Yes [N1] | Yes [O1] | = Official | Yes [M1] | Yes [C1] | Yes, with trails [P1] | Live trail [K1] | Yes [T3] | Yes [T1] |
| Offline maps | Yes, offline packs [N1] | **Partial**: tile cache only; download "in development" [O1] | Unknown | Yes [M1] | Yes [C1] | Unknown | Unknown | Yes, MBTiles import [T3] | Yes, MBTiles/PMTiles [T1] |
| Path trace / path on map | Yes, traffic map and path graph [N1] | Yes; map view since 1.47 [O1] | = Official | Yes [M1] | Yes [C1] | Unknown | Yes, message paths [K1] | Traceroute [T5] | Unknown |
| Line of sight | Yes, with Fresnel zone [N1] | Yes [O1] | = Official | No† [M1] | Yes [C1] | Unknown | Unknown | Site Planner coverage only [T3] | Unknown |
| Wardriving | Yes, 4 modes [N1] | No†: antenna coverage tool only, 1.25 [O1] | No† | No† (the "MCO Advanced" fork adds it [O3]) | No† | No† | Coverage contribution [K1] | n/a | n/a |
| GPX / KML export | Yes [N1] | No† [O1] | No† | No† | Unknown | Unknown | CSV/JSON packet export [K1] | Unknown | KML import [T1] |
| Filter map by recency / favorites | Yes, stale fade + favorites only [N1] | Unknown | Unknown | Unknown | Unknown | Unknown | Unknown | Yes [T3] | Was requested [mt1126] |

### Network tools and administration

| Feature | NOTORYX | Official | Off. web | MCO | MC1 | Pomme | KIEKR | MT-A | MT-i |
|---|---|---|---|---|---|---|---|---|---|
| Repeater / room admin + CLI | Yes, free [N1] | Yes, **$7.99 in-app purchase** [O2] | Unknown whether paid | Yes, plus ACL and regions in 99.0.5 [M2] | Yes [C1] | Yes [P1] | Yes [K1] | Remote admin [T2] | Unknown |
| CLI for your own companion radio | Yes [N1] | Yes, 1.50 [O1] | = Official | Unknown | Yes [C1] | Unknown | Unknown | n/a | n/a |
| Telemetry history / graphs | Partial: 30-day repeater battery; other sensor readings kept 1 day [N1] [N4] | No†: cached only [O1] | = Official | No (open request [mco348]) | Yes, charts [C1] | Unknown | Yes, status history [K1] | Yes, charts [T5] | Yes, widgets [T1] |
| Noise floor | Yes [N1] | Yes, 1.16 [O1] | = Official | No† | Yes [C1] | Unknown | Yes [K1] | n/a | n/a |
| RX / packet log | Yes, live traffic [N1] | Yes, 1.33 [O1] | = Official | No† | Yes [C1] | Packet monitor [P1] | Yes, exportable [K1] | Debug logs [T5] | Unknown |
| Node discovery | Yes [N1] | Yes, 1.10 [O1] | = Official | Yes [M1] | Yes [C1] | Yes [P1] | Unknown | Yes [T2] | Unknown |
| MQTT / observer upload | Yes, opt-in [N1] | No† [O1] | No† | No† | Unknown | Unknown | Yes [K1] | Yes [T5] | Unknown |
| Firmware update | Guide only; never flashes [N1] | Unknown | Unknown | "Start OTA" for repeaters [M2] | Unknown | Over the air for ESP32 via Wi-Fi [P1] | Unknown | Yes, over Bluetooth [T5] | Unknown |
| Companion power-off button | No (repeater CLI help text only) [N4] | Open request [mc3628] | Unknown | Unknown | Unknown | Unknown | Unknown | n/a | n/a |

### Safety, security and privacy

| Feature | NOTORYX | Official | Off. web | MCO | MC1 | Pomme | KIEKR | MT-A | MT-i |
|---|---|---|---|---|---|---|---|---|---|
| SOS / check-ins / trip plans | Yes [N1] | No† [O1] | No† | No† [M1] | No† | No† | No† | Unknown | Unknown |
| App lock | Yes [N1] | No† [O1] | No† | No† [M1] | Unknown | Unknown | Unknown | Unknown | Unknown |
| Encrypted local storage | Yes, optional [N1] | No† [O1] | No† | No: messages kept as JSON in SharedPreferences [M1] | Unknown | Unknown | Unknown | Unknown | Unknown |
| Backup / restore | Yes, encrypted, includes history [N1] | Partial: config, identity key and SQLite export [O1] | Unknown | Yes [M2] | Yes [C1] | Radio profile export [P1] | JSON export [K1] | Encrypted key backup [T2] | Unknown |
| No analytics | Yes [N1] | Unknown | Unknown | Unknown | Unknown | Unknown | Yes [K1] | F-Droid flavor only [T2] | Unknown |

### Wearables, widgets, look and feel

| Feature | NOTORYX | Official | Off. web | MCO | MC1 | Pomme | KIEKR | MT-A | MT-i |
|---|---|---|---|---|---|---|---|---|---|
| Home-screen widget | Yes, Android [N1] | No† [O1] | n/a | No† | Unknown | Yes [P1] | Unknown | Yes [T5] | Yes [T1] |
| Watch / car | No | No† [O1] | n/a | Wear OS; Android Auto opt-in [M1] | Unknown | Apple Watch, $1.99 unlock [P1] | Unknown | Android Auto requested [mta969] | Watch + CarPlay [T1] |
| Themes | 5 themes, custom backgrounds [N1] | Light / dark / auto [O1] | = Official | Light / dark [M1] | Yes [C1] | Dark mode [P1] | Unknown | Unknown | Unknown |
| Languages | 18 [N1] | 18 named in changelog [O1] | = Official | 19 [M1] | Unknown | 12 [P1] | Unknown | Unknown | Unknown |
| Screen-reader support claimed | Labels exist; **no TalkBack/VoiceOver walkthrough yet** [N3] | Not mentioned; font-scaling fixes only [O1] | Unknown | Not mentioned [M1] | Unknown | VoiceOver + Dynamic Type [P1] | Unknown | Has had accessibility bugs [mta2259] | VoiceOver etc. on store label [T1] |

### Where NOTORYX is ahead

SOS and check-ins, wardriving, scheduled send, offline queue, several radios at once, encrypted storage, app lock, MQTT, free repeater admin, line of sight with Fresnel zone, 5 themes and GPX export. None of the other MeshCore clients has all of these. No other MeshCore client was found with SOS or trip features.

### Where NOTORYX is behind

- **Distribution:** no Play Store, F-Droid, App Store or Windows release; the macOS build is not notarized.
- **Field validation:** [N2] says hardware testing is thin.
- **Screen-reader validation:** no walkthrough yet [N3].
- **Muted unread counts:** muted chats still count as unread [N4].
- **Telemetry history:** sensor readings other than repeater battery are kept for only one day [N4].
- **Wearables:** no watch app.

---

## 2. Top user frustrations

**What the frequency signal means:** the number of distinct public threads found, plus their total 👍 reactions and comments, as of 2026-12-11.

**Gaps in the evidence:**
- **Reddit:** r/meshcore and r/meshtastic could not be reached. The research tooling's crawler is blocked from reddit.com.
- **Discord:** no public summary was found.
- **Play Store reviews:** the MeshCore listing could not be fetched.

So the frequencies below come from GitHub and App Store pages only, and community-chat complaints are not counted.

| # | Frustration | Evidence | Frequency signal | Who it affects | NOTORYX status |
|---|---|---|---|---|---|
| F1 | **Bluetooth link drops or hangs, with no clear alert** | Official iOS review: "There is no alert, or any way to know the connection is down" [O2]. Also [mt1533], [mco666], [mco583], [mco389], [mta913], [mta6685] | High: 7+ threads; [mt1533] alone has 14 👍 and 10 comments | Every client | Partial. Auto-reconnect exists; a disconnect alert is only an opt-in automation [N4] |
| F2 | **Messages stuck, failed or lost; retries too high** | [mco585], about 1 in 4 messages; [mco176]; [mta4247], 19 comments; Elecrow guide says a delivered message can be marked failed when the ACK is lost [E1] | Medium–high: 4+ threads | Every client | Good: "Not delivered" explanations, configurable retries, observer reach [N1]. Not validated on hardware [N2] |
| F3 | **App not on the user's store** (F-Droid, Play, Flathub, App Store) | [mco113] 11 👍 16 comments; [mta6] 10 👍 52 comments; [mco323] 8 comments; [mc728]; [mco457]; [mta6245] | High: 6 threads, among the most-upvoted | MCO, official (F-Droid), NOTORYX | **No store listing at all** [N1]. iOS and Windows not released [N2] |
| F4 | **Slow, laggy or heavy with big meshes**, plus CPU, memory and battery drain | MT-i review: unstable with "more than 320 or so nodes" [T1]; [mt1040]; [mta3534] 19 comments; [mta2659] battery drain, 39 comments; [mco202] 30% of a core on Linux; [mco500] memory warning | High: 6+ threads | Meshtastic, MCO (and so NOTORYX's upstream) | Has budget tests for 1,000 contacts and a busy chat [N4]. Up to 5,000 nodes are remembered. No startup, memory or idle-CPU measurement found |
| F5 | **Unread badges on muted or noisy channels** | [mc1722] 11 👍 (official fixed it Sep 2026); [mco91]; [mco418] | Medium: 3 threads, 11 👍 on the main one | Official (fixed), NOTORYX | **Still happens**: muted chats count in the Chats unread total, and the channel row shows the count [N4] |
| F6 | **Remote management unresponsive or paywalled** | [mc1140] 23 comments, timeouts; [mc1800] complaint after purchase; $7.99 in-app purchase [O2] | Medium: 2 threads + paywall | Official | Free in NOTORYX [N1] |
| F7 | **Confusing or cluttered UI** (images, settings, groups) | [mco520] "images feature is extremely confusing"; [mco480] 16 comments; [mco133]; Pomme review: settings "a little rough" [P1]; MT-i review asking for user-friendly sorting [T1] | Medium: 5 threads | Every client | Unknown. No usability test of NOTORYX found. The More screen holds every tool, with search [N1] |
| F8 | **Reactions / replies don't work across clients** | [mco109] 7 👍, airtime and regulatory concern; [mco521] 3 👍; Pomme advertises compatibility with MC1 [P1] | Medium: 2 threads, 10 👍 | MCO-family (including NOTORYX), Apple clients | Unknown. NOTORYX inherited MCO reactions; compatibility with MC1/Pomme not checked |
| F9 | **Screen-reader and accessibility bugs** | [mta2259] 10 comments; [mta1632]; [mta3894] | Low–medium: 3 threads (Meshtastic only) | Meshtastic; others untested | First pass done from code only; no device walkthrough [N3] |
| F10 | **Telemetry: no history or graph** | [mco348] 4 👍 9 comments: "get a graph for battery percentage like the Mt app"; [mta860] 7 👍; Meshtastic telemetry redesign complaint on Play (via a third-party aggregator) [A1] | Medium: 3 threads | MCO, official | Partial: 30-day repeater battery only [N1] [N4] |

## 3. Most requested features

| # | Request | Evidence (👍 / comments) | Who has it | NOTORYX |
|---|---|---|---|---|
| R1 | Store distribution: F-Droid, Play, Flathub | [mco113] 11/16; [mta6] 10/52; [mco323] 3/8; [mco457]; [mc728] 3/1 | Meshtastic (all stores) [T2]; official (Play, App Store) | **No** |
| R2 | 2-byte addresses / multi-byte paths | [mco421] 16/3, the most-upvoted open MCO issue | Official presets include path hash size, 1.49 [O1] | Yes: presets carry `pathHashBytes` [N1] |
| R3 | Hide unread for muted channels | [mc1722] 11/4 | Official (closed as done) | **No** [N4] |
| R4 | Connect to more than one radio | [mco119] 4/0; [mc1455] 7/4 (MeshOS) | — | Yes, not field-tested [N2] |
| R5 | Telemetry graphs / history | [mco348] 4/9; [mta860] 7/4 | MC1, KIEKR, Meshtastic | Partial |
| R6 | Hops / RF-vs-MQTT shown on each message | [mt1546] 9/0; [mt1611] 5/1; [mta896] 10/0; [mta922] 19/6 | Meshtastic (partly) | Yes: hop badge, "via MQTT" [N1] |
| R7 | Location from phone GPS; better location sharing | [mco451] 5/1; [mco395] 1/4; [mt1088] 6/0 | Various | Yes: phone GPS and team tracking (full build) [N1] |
| R8 | Widgets, Android Auto, CarPlay, watch | [mta745] 10/0; [mta969] 15/4; [mt231] 9/3; [mt601] 3/7 | MT-i, MCO, Pomme | Widget yes; watch and car **no** |
| R9 | Mentions, keyword blocking, user block | [mco80] 4/2; [mco140] 2/3; [mco340] 1/1 | Most | Yes, except keyword blocking (Unknown) |
| R10 | Easy companion power-off | [mc3628] 2/0; official iOS review asks for "hibernate/sleep/power down" [O2] | None found | **No** |
| R11 | Filter nodes by last heard | [mta1714] 11/1; [mt1126] 8/5 | Meshtastic | Yes: stale badges and favorites filter [N1] |
| R12 | Warn about old firmware | [mta1031] 12/2 | Meshtastic | Yes: firmware update guide [N1] |

---

## 4. Scorecard: target metrics for NOTORYX Core

**How the targets were set:**
- **Hard ceilings** come from published platform thresholds and are cited.
- **Proposed** targets are the author's suggestions, set inside those ceilings. They are not industry data.
- **Evidence missing** means no competitor or user data was found to compare against.

No startup, memory, battery or frame-time measurements of NOTORYX or any competitor were found in public sources.

| Dimension | Metric | Target | Basis | How to measure | Evidence status |
|---|---|---|---|---|---|
| Visual design | Text and control contrast in all 5 themes | ≥4.5:1 text, ≥3:1 non-text UI | WCAG 2.x AA. README claims 4.5:1 is met [N1] | Golden + `textContrastGuideline` widget tests per theme | Competitor data missing. No user rating data, since NOTORYX has no store listing |
| Visual design | Screens visually checked per theme, light/dark × largest text | 100% of top-level tabs | Proposed | `test/preview` renders [N1] | Missing: no rating or review data |
| Startup speed | Cold-start time to first frame (TTID), mid-range Android | Ceiling <5 s; **proposed target ≤2 s** | Play vitals calls ≥5 s cold, ≥2 s warm, ≥1.5 s hot "excessive" [V2] | `adb shell am start -W`, macrobenchmark | **Missing** for NOTORYX and all competitors |
| Startup speed | Warm / hot start | Ceiling <2 s / <1.5 s; proposed ≤1 s / ≤0.5 s | [V2] | As above | Missing |
| Responsiveness | Chat with 5,000 messages and node list with 5,000 nodes: frame build time | Proposed: 95th percentile ≤16 ms, no frame >100 ms | Users report lag with big meshes [T1] [mt1040] [mta3534] | Extend `test/performance` budgets (now 1,000 contacts in <10 s, lazy rows) [N4]; profile-mode integration test | Competitor frame data missing |
| Responsiveness | Tap to visible feedback | Proposed ≤100 ms | Proposed | Widget test with fake clock; manual check on a device | Missing |
| Ease of use | Install to first channel message sent, new user | Proposed ≤3 min, with no help docs | Onboarding work in official 1.45 and 1.52 [O1] shows it is a focus area | Moderated test with 5 users | **Missing**: no usability data for any client |
| Ease of use | Settings and tools findable | Proposed: ≥90% of 10 named tasks done without help | UI clutter complaints (F7) | Task-based test | Missing |
| Feature quality | DM delivery-status accuracy (a delivered message never shown as failed) | Proposed: 0 false "failed" in a 100-message simulator run | ACK-loss false negatives [E1]; [mco585] | Mesh simulator with ACK drop [N2] | Simulator yes; on air **needs hardware** |
| Reliability | User-perceived crash rate | Ceiling <1.09% overall, <8% per phone model; proposed <0.5% | Play core vitals [V1] | Play Console once listed; crash log until then | Missing: not on Play |
| Reliability | ANR rate | Ceiling <0.47%; proposed <0.2% | [V1] | Play Console | Missing |
| Reliability | Reconnect after the Bluetooth link returns | Proposed ≤10 s, ≥95% of 50 drop cycles | F1 complaints | Fake-transport test, then a real radio | Logic is testable; **real Bluetooth needs hardware** |
| Resource efficiency | Background memory (Anonymous RSS + swap) | Ceiling 1.0 GB on 4 GB phones [V1]; proposed ≤250 MB after 8 h | [mco500] memory warning on the upstream codebase | `dumpsys meminfo` soak test | Missing |
| Resource efficiency | Desktop idle CPU | Proposed ≤2% of one core when idle | [mco202] reports ~30% on a low-end CPU (upstream) | `top`/`perf` on Linux/macOS | Missing for NOTORYX |
| Resource efficiency | Battery: excessive partial wake locks | Ceiling <5% of sessions [V1] | [mta2659] battery drain thread | Play vitals; Battery Historian | Missing; **needs hardware** for a real link |
| Customization | Themes; per-chat notification modes; rule-based automation | Keep the lead: ≥5 themes, 3 notification modes, muted chats left out of counts | [N1]; official has 3 theme modes [O1] | Feature checklist | Have data; muted-count gap open |
| Accessibility | Interactive elements with a label (from `tool/a11y_scan.py`) | 100%; 0 left to review | [N3]: 22 tap areas and 6 images still flagged | Scanner in CI | Data exists [N3] |
| Accessibility | Flutter guideline tests (tap target 48 dp Android / 44 pt iOS, labels, contrast) | Pass on all top-level screens | [N3]: only 7 test files today | `meetsGuideline` widget tests | Data exists |
| Accessibility | TalkBack and VoiceOver walkthrough of the core flows (connect, message, SOS) | Complete, with 0 blockers | [N3] says not done | Manual on a device; **no radio needed** for most of it | **Missing** |
| Accessibility | 200% text without clipped critical text | 0 clipped labels on core screens | [N3]: 104 ellipsis uses | Golden tests at textScaler 2.0 | Partly known |
| Security / privacy | Known-vulnerable dependencies | 0 high/critical in OSV scan of `pubspec.lock` | Proposed | `osv-scanner` in CI | Missing (not run here) |
| Security / privacy | Secrets at rest | Encrypted storage **on by default** (now optional) | [N1]; MCO stores JSON in SharedPreferences [M1] | Code review + test | Have data |
| Security / privacy | Release provenance | Every artifact has a checksum, a manifest and its commit | Already done [N1] | CI | Have data |
| Documentation | Features with a user-facing guide page | 100% of README features | Proposed | Docs audit | Missing |
| Documentation | Known-limitations page matches each release | Updated every release | [N2] exists | Release checklist | Have data |

---

## Check of the 3 December research

| Claim in the artifact | Status 2026-12-11 |
|---|---|
| Official app reached 1.52 (Chats tab, QR/deep-link setup) | **Still current.** 1.52.0 (23 Nov) is the latest in the changelog [O1]; the App Store shows the same [O2] |
| 1.51 added quick messages, configurable DM attempts, GPS button | Confirmed [O1] |
| MCO latest is BETA-99.0.4 | **Out of date**: BETA-99.0.5 shipped 2026-12-08 [M2] |
| MCO has 232+ merged PRs | Not checked. The README page shows 698 stars and 111 open issues [M1] |
| NOTORYX Core already ships every item in that report | Mostly matches the README [N1]. That report missed one gap: muted chats still count as unread, which the official app fixed [mc1722] [N4] |
| Ecosystem table (8 apps) | Incomplete. It is missing MeshCore One, PommeCore and KIEKR (as an app), plus about 40 others in [O3] |
| Not-recommended: web client is out of scope | Still a judgment call. NOTORYX has a web build in CI [N2] |

---

## Sources

**NOTORYX Core** (this repository)
- [N1] `README.md`
- [N2] `docs/KNOWN_LIMITATIONS.md`
- [N3] `docs/ACCESSIBILITY_AUDIT.md`
- [N4] Source look-ups:
  - `lib/screens/conversations_tab_screen.dart` around line 124: `unreadTotal` counts every chat with unread > 0, muted included.
  - `lib/screens/channels_screen.dart` around line 611: the unread count is shown whatever the notify mode.
  - `lib/l10n/app_en.arb`: `appSettings_maxMessageRetries`, `fieldOps_triggerDisconnect`, `sensorHistory_empty` ("kept here for a day"), and `repeater_cliHelpPowerOff` (repeater only).
  - `test/performance/*_budget_test.dart`.

**Official MeshCore app**
- [O1] https://app.meshcore.nz/assets/CHANGELOG.md
- [O2] https://apps.apple.com/us/app/meshcore/id6742354151
- [O3] https://github.com/meshcore-ita/awesome-meshcore (README)

**MeshCore Open**
- [M1] https://github.com/zjs81/meshcore-open
- [M2] https://github.com/zjs81/meshcore-open/releases/tag/BETA-99.0.5
- [M3] https://github.com/zjs81/meshcore-open/releases/tag/BETA-99.0.4

**Other MeshCore clients**
- [C1] https://github.com/Avi0n/MeshCoreOne
- [P1] https://apps.apple.com/us/app/meshcore/id6760626211 (listing titled PommeCore)
- [K1] https://kiekr.app/

**Meshtastic**
- [T1] https://apps.apple.com/us/app/meshtastic/id1586432531
- [T2] https://github.com/meshtastic/Meshtastic-Android
- [T3] https://meshtastic.org/docs/software/android/user/map-and-waypoints/
- [T4] https://meshtastic.org/docs/software/android/user/messages-and-channels/
- [T5] https://meshtastic.org/docs/software/android/user/

**Other**
- [A1] https://apppricinglab.com/app/google_play/com.geeksville.mesh (third-party aggregator: 3.7★, 4.6K reviews; data dated Feb–Mar 2026)
- [E1] https://www.elecrow.com/download/product/LMM16509D/MeshCore_APP_Guide.pdf (a summary of it was seen; the PDF was not opened)
- [V1] https://developer.android.com/topic/performance/vitals
- [V2] https://developer.android.com/google/play/vitals/launch-time

**GitHub issues.** 👍 and comment counts were read through the public GitHub API on 2026-12-11.

MeshCore firmware repository:
- [mc618] https://github.com/meshcore-dev/MeshCore/issues/618
- [mc728] https://github.com/meshcore-dev/MeshCore/issues/728
- [mc1140] https://github.com/meshcore-dev/MeshCore/issues/1140
- [mc1455] https://github.com/meshcore-dev/MeshCore/issues/1455
- [mc1722] https://github.com/meshcore-dev/MeshCore/issues/1722
- [mc1800] https://github.com/meshcore-dev/MeshCore/issues/1800
- [mc3225] https://github.com/meshcore-dev/MeshCore/issues/3225
- [mc3628] https://github.com/meshcore-dev/MeshCore/issues/3628

MeshCore Open:
- [mco80] https://github.com/zjs81/meshcore-open/issues/80
- [mco91] https://github.com/zjs81/meshcore-open/issues/91
- [mco109] https://github.com/zjs81/meshcore-open/issues/109
- [mco113] https://github.com/zjs81/meshcore-open/issues/113
- [mco119] https://github.com/zjs81/meshcore-open/issues/119
- [mco133] https://github.com/zjs81/meshcore-open/issues/133
- [mco140] https://github.com/zjs81/meshcore-open/issues/140
- [mco176] https://github.com/zjs81/meshcore-open/issues/176
- [mco202] https://github.com/zjs81/meshcore-open/issues/202
- [mco323] https://github.com/zjs81/meshcore-open/issues/323
- [mco340] https://github.com/zjs81/meshcore-open/issues/340
- [mco348] https://github.com/zjs81/meshcore-open/issues/348
- [mco350] https://github.com/zjs81/meshcore-open/issues/350
- [mco389] https://github.com/zjs81/meshcore-open/issues/389
- [mco395] https://github.com/zjs81/meshcore-open/issues/395
- [mco418] https://github.com/zjs81/meshcore-open/issues/418
- [mco421] https://github.com/zjs81/meshcore-open/issues/421
- [mco451] https://github.com/zjs81/meshcore-open/issues/451
- [mco457] https://github.com/zjs81/meshcore-open/issues/457
- [mco480] https://github.com/zjs81/meshcore-open/issues/480
- [mco500] https://github.com/zjs81/meshcore-open/issues/500
- [mco520] https://github.com/zjs81/meshcore-open/issues/520
- [mco521] https://github.com/zjs81/meshcore-open/issues/521
- [mco583] https://github.com/zjs81/meshcore-open/issues/583
- [mco585] https://github.com/zjs81/meshcore-open/issues/585
- [mco666] https://github.com/zjs81/meshcore-open/issues/666

Meshtastic Android:
- [mta6] https://github.com/meshtastic/Meshtastic-Android/issues/6
- [mta745] https://github.com/meshtastic/Meshtastic-Android/issues/745
- [mta860] https://github.com/meshtastic/Meshtastic-Android/issues/860
- [mta896] https://github.com/meshtastic/Meshtastic-Android/issues/896
- [mta913] https://github.com/meshtastic/Meshtastic-Android/issues/913
- [mta922] https://github.com/meshtastic/Meshtastic-Android/issues/922
- [mta969] https://github.com/meshtastic/Meshtastic-Android/issues/969
- [mta1031] https://github.com/meshtastic/Meshtastic-Android/issues/1031
- [mta1632] https://github.com/meshtastic/Meshtastic-Android/issues/1632
- [mta1714] https://github.com/meshtastic/Meshtastic-Android/issues/1714
- [mta2259] https://github.com/meshtastic/Meshtastic-Android/issues/2259
- [mta2659] https://github.com/meshtastic/Meshtastic-Android/issues/2659
- [mta3534] https://github.com/meshtastic/Meshtastic-Android/issues/3534
- [mta3727] https://github.com/meshtastic/Meshtastic-Android/issues/3727
- [mta3894] https://github.com/meshtastic/Meshtastic-Android/issues/3894
- [mta4247] https://github.com/meshtastic/Meshtastic-Android/issues/4247
- [mta6245] https://github.com/meshtastic/Meshtastic-Android/issues/6245
- [mta6685] https://github.com/meshtastic/Meshtastic-Android/issues/6685

Meshtastic iOS:
- [mt231] https://github.com/meshtastic/Meshtastic-Apple/issues/231
- [mt296] https://github.com/meshtastic/Meshtastic-Apple/issues/296
- [mt601] https://github.com/meshtastic/Meshtastic-Apple/issues/601
- [mt1040] https://github.com/meshtastic/Meshtastic-Apple/issues/1040
- [mt1088] https://github.com/meshtastic/Meshtastic-Apple/issues/1088
- [mt1126] https://github.com/meshtastic/Meshtastic-Apple/issues/1126
- [mt1533] https://github.com/meshtastic/Meshtastic-Apple/issues/1533
- [mt1546] https://github.com/meshtastic/Meshtastic-Apple/issues/1546
- [mt1611] https://github.com/meshtastic/Meshtastic-Apple/issues/1611

**Not reachable:**
- reddit.com: blocked to the research crawler.
- The Google Play page for the MeshCore app: no content returned.
- The `notoryxappdev/notoryx-core-releases` issues API: returned 404, so NOTORYX's own user reports could not be read.
