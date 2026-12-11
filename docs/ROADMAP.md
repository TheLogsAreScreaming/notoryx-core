# NOTORYX Core roadmap

This replaces `BASTION_ROADMAP.md` (28 Sep 2026) as the working plan. The
ranking comes from the competitive research in
[`COMPETITIVE_MATRIX.md`](COMPETITIVE_MATRIX.md) (11 Dec 2026). Each item is
backed by public demand evidence, and the old roadmap's module list is now
largely shipped.

## Status

Only work that has merged into `dev`, or has an open merge request, is listed
as in progress. Everything else is still a proposal.

| # | Item | Status |
|---|---|---|
| 1 | Muted chats leave the unread counts | In progress: merge request `feat/muted-channels-not-unread` |
| 2 | Alert when the radio link drops | Proposed |
| 3 | Publish to Google Play, IzzyOnDroid / F-Droid, TestFlight | Blocked: needs the maintainer's store accounts |
| 4 | Performance budgets for big meshes, plus startup measurement | Proposed; needs a phone for startup numbers |
| 5 | TalkBack / VoiceOver walkthrough and fixes | Proposed; needs a phone |
| 6 | Reactions and replies that work with other MeshCore clients | Proposed |
| 7 | Longer telemetry history and graphs | Proposed |
| 8 | Notarize macOS; Windows and Linux releases | Blocked: needs Apple developer account and build machines |
| 9 | Encrypted storage on by default | Proposed |
| 10 | Power-off and quick radio controls on Home | Proposed |

**Reliability fixes from the same batch (not in the ranking):**
- Direct messages that arrived before their sender's contact had loaded were dropped for good. Fixed in merge request `fix/dm-dropped-during-contact-load`.
- Seasonal theme settings broke their layout on phones, and two checks failed (formatting, a flaky demo test). Fixed in !21.

## Release gates

A build moves up a stage only when all of the stage's gates hold. "CI" means
the GitLab or GitHub pipeline itself, not a run on a developer machine.

| Stage | Gates |
|---|---|
| Alpha | Analyzer clean (`--fatal-infos --fatal-warnings`), format clean, every test passing in CI. |
| Beta | Alpha, plus: installs and connects to a real radio over BLE on Android; no known data-loss bugs open; the known limitations are up to date. |
| Release candidate | Beta, plus: an on-device startup and memory baseline recorded; a TalkBack pass on the main screens; a signed build with published checksums. |
| Stable | RC, plus: a field test on at least two radios over several days with no crash or message-loss reports; release notes and changelog done. |

**Current state:** `dev` passes the Alpha checks on a developer machine
(Flutter 3.47.6), but GitLab CI has not run since 4 Dec 2026: pipelines stop
before any job starts. Until CI runs, no build meets Alpha.

---


## 1. Muted chats leave the unread counts ⭐ recommended first

- **What:** muted channels and chats stop adding to the Chats unread total and the app-icon badge. In the channel row they show a greyed count, or a dot, instead of the accent number.
  - Today `conversations_tab_screen.dart` (around line 124) counts every chat with unread > 0, muted included.
  - `channels_screen.dart` (around line 611) shows the count in the accent colour whatever the notify mode is [N4].
  - The badge total passed to `notification_service.dart` should be checked for the same problem.
- **Demand:**
  - [mc1722] has 11 👍: users asked the official app to stop showing unread counters for channels set to no notifications, because busy channels like `#ping` swamp the badge. It was closed as done on 2026-09-06.
  - Related: [mco91] (bring DMs to the top) and [mco418] (channel-list clutter).
- **Competitors:**
  - The official app now does this.
  - MeshCore Open: Unknown.
  - NOTORYX is behind the market leader here, even though its per-channel notification modes are otherwise as good or better.
- **Size:** S. It is one filter in two or three places, plus an optional setting ("Count muted chats in unread").
- **Verify:** Auto. A widget test with a fake connector: a muted channel with 50 unread adds nothing to the unread total or the badge, and a mentions-only channel still counts when you are mentioned. No hardware needed.
- **Why first:**
  - The demand is clear and specific.
  - The gap is confirmed in the code.
  - It is small and fully testable.
  - It stops the busiest public channels from swamping the badge.

## 2. Alert when the radio link drops

- **What:** a persistent banner in the app, plus a system notification (on by default, can be turned off) when the radio link drops and doesn't come back within N seconds while a trip or SOS is active, or the app is in the background.
  - Today this exists only as an opt-in automation trigger, "WHEN radio disconnects" [N4].
- **Demand:**
  - Official iOS review: no way to know the connection is down [O2].
  - [mt1533]: 14 👍, the second most-upvoted Meshtastic iOS issue.
  - [mco666] and [mco583] (reconnect less reliable), [mta913] (Bluetooth reconnect, 17 comments).
- **Competitors:**
  - The official app is criticised for exactly this.
  - MeshCore Open only shows "Reconnecting" in Chats [M2].
  - No client was found that alerts by default.
- **Size:** S–M.
- **Verify:** Auto for the logic: a fake transport drops, a timer runs, then a banner or notification appears, and it clears on reconnect. Hardware only for a final check with real Bluetooth drops and OS background limits [N2].

## 3. Publish to Google Play, IzzyOnDroid / F-Droid, and TestFlight

- **What:**
  - Follow `docs/STORE_RELEASE.md`, whose steps need only the maintainer's accounts.
  - The Lite build has no closed-source parts [N1], so it suits F-Droid and IzzyOnDroid.
  - Ship iOS to TestFlight; it already builds in CI [N2].
- **Demand:**
  - [mco113]: 11 👍, 16 comments.
  - [mta6]: 10 👍, 52 comments.
  - [mco323], [mco457] (Flathub), [mc728], [mta6245].
  - Store listings also give rating data, which the scorecard lacks for NOTORYX.
- **Competitors:**
  - Meshtastic is on every store [T2].
  - The official app is on Play and the App Store but not F-Droid.
  - MeshCore Open is on neither Play nor F-Droid.
  - NOTORYX could be the only feature-complete MeshCore client on F-Droid.
- **Size:** M. Mostly paperwork, listing assets and reproducible-build checks.
- **Verify:** Accounts. Not testable by code. Play Console then gives crash and ANR data [V1].

## 4. Performance budgets for big meshes, plus a startup measurement

- **What:**
  - Extend `test/performance` from 1,000 contacts to 5,000 nodes and 5,000 messages, matching the app's own 5,000-node memory [N1].
  - Add a profile-mode integration test that records cold-start time (TTID) and frame times.
  - Add a soak test of memory and idle CPU.
- **Demand:**
  - MT-i review: unstable with "more than 320 or so nodes" [T1].
  - [mt1040] (5 👍), [mta3534] (19 comments), [mta2659] (battery, 39 comments).
  - [mco202] (30% of a core when idle, upstream) and [mco500] (memory warning, upstream).
- **Competitors:** Meshtastic and the upstream MeshCore Open both have open complaints. No client publishes numbers.
- **Size:** M.
- **Verify:** Auto + device. The widget budgets run in CI; startup and memory need a reference phone, but no radio.
- **Targets:** see the scorecard. Cold start ≤2 s; Play's ceiling is 5 s [V2].

## 5. Screen-reader walkthrough and fixes (TalkBack and VoiceOver)

- **What:**
  - Finish the audit's layers 4–5 [N3]: connect, chat, SOS, map-as-a-list, at 200% text.
  - Fix the 22 tap areas and 6 images still flagged.
  - Announce new messages, SOS state and connection changes in live regions.
- **Demand:**
  - [mta2259] (10 comments), [mta1632] and [mta3894]: Meshtastic users who rely on TalkBack.
  - SOS is a safety feature, so it must work without sight.
- **Competitors:**
  - PommeCore and Meshtastic iOS advertise VoiceOver [P1] [T1].
  - The official app and MeshCore Open make no accessibility claims [O1] [M1].
  - NOTORYX's colour-blind theme is already ahead [N1].
- **Size:** M.
- **Verify:** Auto + device. Guideline tests in CI (tap target, labels, contrast) plus a manual walkthrough. No radio needed except to confirm the live SOS announcement.

## 6. Reactions and replies that work with other MeshCore clients

- **What:** document NOTORYX's reaction and reply wire format, and match or accept the formats from MeshCore One and PommeCore, which say they work with each other [P1]. Show other clients' reactions as reactions rather than raw text.
- **Demand:**
  - [mco109]: 7 👍; incompatible with other clients and wastes airtime.
  - [mco521]: 3 👍; support MeshCore One's replies and reactions.
  - [mc618]: 5 👍; reply in the official app.
- **Competitors:** the official app has neither feature [O1]. The MeshCore Open family uses its own format.
- **Size:** M.
- **Verify:** Auto. Golden test vectors that parse each client's payloads and encode NOTORYX's own. A two-app on-air check is nice to have, not required.

## 7. Longer telemetry history and graphs

- **What:** keep sensor and repeater telemetry (temperature, humidity, voltage, noise floor) for 30 days instead of 1, and chart it.
  - Today only repeater battery voltage gets 30 days; other readings are "kept here for a day" [N4].
- **Demand:**
  - [mco348]: 4 👍, 9 comments, asking for a battery graph "like the Mt app".
  - [mta860]: 7 👍.
- **Competitors:**
  - MeshCore One, KIEKR and Meshtastic have charts or history [C1] [K1] [T5].
  - The official app has none [O1]; MeshCore Open's request is still open.
- **Size:** M.
- **Verify:** Auto. Storage, pruning and chart widget tests with synthetic readings.

## 8. Notarize macOS and release Windows and Linux builds

- **What:** sign and notarize the macOS build (today users must "Open Anyway" [N1]), and publish the Windows and Linux builds that already compile in CI [N2]. Add an idle-CPU check, because the upstream code has a reported idle-CPU problem [mco202].
- **Demand:**
  - [mco457] (Flathub).
  - [mta6245] (Meshtastic tracker for desktop signing and stores).
  - Official 1.51.1 made notarization a release note [O1].
- **Competitors:** the official app (notarized, Windows and Linux), MeshCore Open (AppImage) and Meshtastic (Flathub) all ship desktop builds. NOTORYX ships only an un-notarized Mac build.
- **Size:** M.
- **Verify:** Accounts (Apple Developer, code signing) + device.

## 9. Encrypted storage on by default

- **What:** switch encrypted message, contact and key storage from optional to the default for new installs [N1], with a tested migration for existing installs.
- **Demand:** indirect.
  - The privacy-hardened forks exist because people want this: the Keystore-only "hardened" client [O3].
  - MeshCore Open keeps messages as JSON in SharedPreferences [M1].
  - No direct user thread was found, so demand is **weaker** than items 1–8.
- **Competitors:** the official app and MeshCore Open have no encrypted storage listed [O1] [M1].
- **Size:** M. The migration and its rollback need care.
- **Verify:** Auto. Migration tests over fixture databases; OS secure-storage behaviour varies by vendor and needs device spot checks.

## 10. Power-off and quick radio controls on Home

- **What:** a confirm-guarded **Power off radio** action (firmware 1.18+, per [mc3628]) and buzzer/LED toggles on the Home radio card.
- **Demand:**
  - [mc3628]: 2 👍.
  - Official iOS review asking for an in-app way to "hibernate/sleep/power down" [O2].
- **Competitors:** none found offering it. This would be a small first.
- **Size:** S.
- **Verify:** Auto for the frame encoding and the confirm flow; **hardware** to confirm the radio actually powers off. The feature-probe pattern already used for other features applies [N2].

---

### Considered and left out

- **Watch, Android Auto and CarPlay.** Clear demand ([mta969] 15 👍, [mt231], [mt601]), but L size and hard to test.
- **Wardriving, path and coverage tools.** NOTORYX already leads.
- **Configurable DM retries, quick messages, Chats tab.** Already shipped [N1] [N4].
- **2-byte paths** ([mco421], 16 👍). Already covered by `pathHashBytes` presets [N1]. Worth one simulator test confirming every path view handles 2- and 3-byte hashes.
- **Firmware-originated message sync** ([mc3225]). Blocked on firmware.

### Evidence gaps that affect this ranking

- **Reddit and Discord:** not reachable or not public.
- **NOTORYX's own issue tracker:** returned 404 (`notoryxappdev/notoryx-core-releases`), so NOTORYX users' own complaints are not counted. Check those issues before committing to the order of items 2–10.
- **Store and performance numbers:** no measurements exist for any MeshCore client.
