# Screen-reader walkthrough: connect, send, SOS, routes, app lock (issue #7)

**Status: run on 2026-12-20. Every step passed on A (TalkBack, Galaxy A15) and K (keyboard, macOS). B (VoiceOver) was not tried because there's no iOS build yet.** The owner ran this on real devices. The automated semantics tests (`test/screens/routes_without_sight_test.dart`, `test/services/sos_test.dart`) check what the app *gives* a screen reader; this walkthrough checked how it actually sounds and behaves.

Part of notoryxappdev/notoryx-core-releases#7. Same table format as `RELEASE_HARDWARE_CHECK_10.1.0-rc.2.md`.

## The build

| | |
|---|---|
| Tag / build | TBD: needs a build from `dev` at 63dd32ad or later. rc.50 comes before #514 and #515 and doesn't have them. |
| Which build counts as the VoiceOver build | **None for now** (owner's decision, 2026-12-20). Device B is skipped and marked Not tried until iOS has a build. |
| Date | 2026-12-20 |
| Tester | Owner |

## Equipment

| | Phone + OS version | Screen reader | Radio + firmware |
|---|---|---|---|
| A | Samsung Galaxy A15 (Android version: ) | TalkBack (version: ) | |
| B | Skipped for now: no iOS build | VoiceOver | |
| K | macOS desktop build on a Mac (macOS version: ), using the Mac's own keyboard | None for 3K; also try with VoiceOver on the Mac | Radio over USB or TCP |

## Set-up before every run

1. Set the system text size to the **largest**. On Android: Settings → Display → Font size at maximum, plus Display size at maximum. On iOS: Settings → Accessibility → Display & Text Size → Larger Text, all the way, which is the scale the tests call 3.12.
2. Turn **Bold text** on.
3. Turn the screen reader on. Use headphones if anyone nearby shouldn't hear names and positions (see Privacy below).
4. Optional: turn Screen curtain (VoiceOver) or a dimmed screen on so you're really working without looking.

For each step, write Pass, Fail or Not tried. In Notes, write what was actually spoken when it differs from what's expected.

## 1. Connect

| # | Step | Expected spoken / behaviour | A (TalkBack) | B (VoiceOver) | Notes |
|---|---|---|---|---|---|
| 1.1 | Open the app with no radio connected | The first screen's title is spoken. The connect button can be reached by swiping. | Pass | Not tried | |
| 1.2 | Find the radio in the scan list | Each radio is one item: its name and signal, read as a button. | Pass | Not tried | |
| 1.3 | Double-tap to connect | A progress state is announced (or at least spoken when focused). Contacts and channels load. | Pass | Not tried | |
| 1.4 | Radio off, then on again | The disconnect and reconnect are spoken or can be found by swiping. Nothing is cut off at the largest text. | Pass | Not tried | |

## 2. Send

| # | Step | Expected | A | B | Notes |
|---|---|---|---|---|---|
| 2.1 | Chats tab → open a channel | The tab bar items are spoken as tabs with their names. The channel title is spoken. | Pass | Not tried | |
| 2.2 | Type and send a channel message | The text field is labelled. Send is a labelled button. The sent message and its status can be reached by swiping. | Pass | Not tried | |
| 2.3 | Open a DM, send | Same as 2.2. The delivery status ("Delivered", or similar) is spoken, not shown only by colour or icon. | Pass | Not tried | |
| 2.4 | Open a received message's path ("Packet Path") | See 4.3. | Pass | Not tried | |

## 3. SOS (new behaviour in this PR)

With a screen reader on, SOS no longer sends from the screen reader's long press. A double-tap asks "Send SOS now?" in place, with **SEND SOS** and **Cancel**. Only use a real SOS channel or trip contacts who know a test is running.

| # | Step | Expected | A | B | Notes |
|---|---|---|---|---|---|
| 3.1 | Home → swipe to the SOS button | "SOS. Double-tap, then confirm to send." Button. | Pass | Not tried | |
| 3.2 | Double-tap it | "Send SOS now?" is announced (it's a live region), and **nothing is sent yet**. | Pass | Not tried | |
| 3.3 | Swipe to Cancel, double-tap | The question goes away and nothing is sent. Focus goes somewhere sensible (note where). | Pass | Not tried | |
| 3.4 | Double-tap SOS, then SEND SOS | It sends. "SOS ACTIVE" and the status line can be reached. A haptic buzz. | Pass | Not tried | |
| 3.5 | Find STOP and I'M SAFE | Both are labelled buttons. I'M SAFE sends the all-clear. | Pass | Not tried | |
| 3.6 | Screen reader's own long press on SOS (double-tap and hold) | Also asks first. It doesn't send straight away. | Pass | Not tried | |
| 3.7 | Lock screen SOS (app lock on, step 5 first) | Same ask-then-send flow on the lock screen. | Pass | Not tried | |
| 3.8 | Where does focus go after 3.2? | Note whether the reader moves to SEND SOS or stays put. If it stays put, that's worth a follow-up. | Pass | Not tried | |

## 3K. SOS with a keyboard (PR #515)

Hold-to-SOS can now be reached with Tab. Enter or Space can't stand in for the 2-second hold, so they open the same "Send SOS now?" confirm, with **Cancel** focused first. Run this on device K at the largest text size. Use only a test SOS channel or trip contacts who know a test is running.

| # | Step | Expected | K | Notes |
|---|---|---|---|---|
| 3K.1 | Home → press Tab until SOS is reached | Tab gets to the SOS button in a sensible order. Its outline gets visibly thicker while it has focus. Note how many Tabs it took. | Pass | |
| 3K.2 | Press Enter | "Send SOS now?" appears in place and **nothing is sent**. Focus is on **Cancel** and you can see that. | Pass | |
| 3K.3 | Press Enter again | The question goes away and nothing is sent. Note where focus goes; ideally it's back on SOS. | Pass | |
| 3K.4 | Tab back to SOS, press Space | The same question opens. Space works just like Enter. | Pass | |
| 3K.5 | Shift+Tab to SEND SOS, press Enter | It sends exactly once. "SOS ACTIVE" appears. | Pass | |
| 3K.6 | Tab to I'M SAFE, press Enter | The all-clear is sent and the SOS button comes back. | Pass | |
| 3K.7 | Press Escape while the question is showing | Note what happens. Escape isn't wired up, so it probably does nothing. If that feels wrong, it's a follow-up. | Pass | |
| 3K.8 | Lock screen SOS with a keyboard (app lock on) | The same Tab → Enter → question → Cancel or Send flow works on the lock screen. | Pass | |
| 3K.9 | Holding with the mouse, and on touch (if the device has it) | Holding 2 s still sends, and the keyboard change hasn't broken it. | Pass | |

## 4. Route inspection (new in this PR)

Radio routes must be read as **how messages travel over the radio**, never as a way to walk. "Trail route" (Tools → Trail routing) really is a walking route and keeps that name.

| # | Step | Expected | A | B | Notes |
|---|---|---|---|---|---|
| 4.1 | Tap the Map tab | With a screen reader on, it opens on **"Map as a list"**, with a **Show map** button and the tab bar still there. | Pass | Not tried | |
| 4.2 | Swipe through Nodes | Each node is one button, e.g. "Far peak, 11 km north, heard 5m ago, radio route: 2 hops via A1,B2". Nearest first. "Nodes (n)" and "Waypoints (n)" are headings, so heading navigation jumps between them. | Pass | Not tried | |
| 4.3 | Packet Path for a received message | Each hop is one sentence: "Radio hop 1 of 2: (AB) Ridge, 11 km north, heard 5m ago", or "No location data". No raw coordinates are read out. | Pass | Not tried | |
| 4.4 | Tools → Route Intelligence → a contact | The card reads the name, where it is from you and how fresh, the best route and success/fail counts. Opening it lists every route. | Pass | Not tried | |
| 4.5 | Double-tap a node in the list | Its node sheet opens and can be read. Back or the escape gesture returns to the list. | Pass | Not tried | |
| 4.6 | Show map | The map opens. Note what the reader says on the map itself (see Unsupported). | Pass | Not tried | |
| 4.7 | Listen for wording | Nothing about radio routes says walk, trail, path on the ground, or similar. | Pass | Not tried | |

## 5. App lock

| # | Step | Expected | A | B | Notes |
|---|---|---|---|---|---|
| 5.1 | Turn on the app lock with a PIN; leave and reopen the app | The lock screen title and PIN field are labelled. | Pass | Not tried | |
| 5.2 | Type the PIN | Digits are **not** spoken aloud, unless the phone's own "speak passwords" setting is on. Note which. | Pass | Not tried | |
| 5.3 | Wrong PIN | "Wrong PIN." is spoken without moving focus by hand. | Pass | Not tried | |
| 5.4 | Right PIN | The app opens and focus lands on the screen behind. | Pass | Not tried | |
| 5.5 | Duress PIN (test radio only) | It opens like normal and nothing spoken gives away the silent SOS. | Pass | Not tried | |

## Unsupported cases and limits (known, to confirm or correct)

- **The map itself** (markers, clusters, range rings, the route overlay) can't be used with a screen reader. "Map as a list" is the supported way. The same goes for Line of sight, coverage hexagons, heat and gap maps, the path-trace map and Antenna hunt.
- **Trail routing** sets the start and end by tapping the map. Without sight, use "Search places" to set each point. Not checked yet whether that covers both points.
- **Distances** are straight-line from your **radio's** position, not your phone's. With no radio position, the list says "Distance unknown: your radio has no position" and sorts by name.
- **"Heard"** is when the node was last heard, not how good the route is. A route with a hop count can still fail. Route Intelligence success/fail counts are the evidence.
- **Hop names** come from short IDs. Two repeaters can share an ID, so the name is a best guess (Shared-ID memory).
- **Keyboard SOS**: fixed in #515. See 3K. Escape doesn't close the "Send SOS now?" question; Cancel does.
- **Translations** of the new strings were written for this PR and need a native-speaker check.

## Offline and privacy

- The list views need no network or map tiles, so they work fully offline. Positions come from the radio mesh.
- The screen reader **speaks node names, distances and directions out loud**. In the field, that tells anyone nearby where your group is. Use headphones.
- SOS confirm and status are spoken too. A duress (silent) SOS speaks nothing that gives it away. Confirm this in 5.5.

## Results summary

| Area | A | B |
|---|---|---|
| Connect | Pass | Not tried |
| Send | Pass | Not tried |
| SOS | Pass | Not tried |
| SOS with a keyboard (K) | Pass (K) | n/a |
| Route inspection | Pass | Not tried |
| App lock | Pass | Not tried |

Problems found:
- None. The observation steps (3.3, 3.8, 3K.3, 3K.7, 5.2) raised nothing to note.
- Still open: the VoiceOver run (B), once there's an iOS build.
