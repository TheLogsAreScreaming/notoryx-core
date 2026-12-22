# Radio check for everything since rc.2: results for 10.1.0-rc.51+152

Filled-in copy of [RADIO_CHECK_SINCE_RC2.md](RADIO_CHECK_SINCE_RC2.md) for one build. One phone and one radio only, so every row that needs a second node, a repeater or an uninstall is **Not tried**. Covers what has shipped since the last hardware session ([RELEASE_HARDWARE_CHECK_10.1.0-rc.2.md](RELEASE_HARDWARE_CHECK_10.1.0-rc.2.md)) and has only been tested in code. About two hours. Pair it with [TWO_RADIO_CHECK.md](TWO_RADIO_CHECK.md) for multiple radios and [REPEATER_AND_ROADMAP_CHECK.md](REPEATER_AND_ROADMAP_CHECK.md) for the repeater tools.

Mark each row **Pass**, **Fail** (say what happened) or **Not tried**. A row that wasn't tried stays **Not tried**, never Pass.

## Before you start

- **SOS and status checks send a real alert** to whoever is a trip contact or on the channel. Use only your own second phone and radio as the trip contact, tell anyone else who could hear, and cancel as soon as the row says so.
- Use the #testing channel and test words only. Do not name the app in any message sent over the air, and do not put real node names or IDs in the notes you share.
- Check first that notifications are allowed for Core in Android settings. Several rows depend on them.
- Turn **Remove old nodes automatically** off again after section D. It deletes contacts from the radio.

**You need:** phone A with Core and radio A, phone B with its own radio (the second node), and for section G one repeater you own. Sections marked *optional* need extra gear; skip them if you don't have it.

| | |
|---|---|
| Build tag + APK SHA-256 | 10.1.0-rc.51+152, installed through Obtainium. APK checksum not recorded |
| Date | 2026-12-22 |
| Tester | Owner, with Claude reading the screen over adb (read only, plus taps inside Core) |
| Phone A + OS | Galaxy A15 (SM-S156V), Android 17 |
| Radio A (model, firmware) | Seeed T1000-E, MeshCore v1.19.0, over Bluetooth |
| Phone B + OS | None |
| Radio B (model, firmware) | None |
| Repeater (model, firmware) | None |

## A. Re-check the two rc.2 failures

Both were fixed in code after the rc.2 session and never checked on hardware again.

| # | Check | Result | Notes |
|---|---|---|---|
| A1 | Connect radio A over Bluetooth, press Back on Home: the radio link stays up (Home still shows connected) | Pass | Back went to the launcher. Reopened about 14 minutes later: still connected over Bluetooth, and the Home numbers (SNR, RSSI, node count) had kept changing while the app was in the background. |
| A2 | Connect fresh and open Home and Diagnostics without opening Live radio stats: noise, RSSI and SNR show values, not blanks | Pass | Closed the app from recent apps and reopened it. SNR and RSSI showed a dash for about a minute, then real values, on Home, without Live radio stats ever being opened. Diagnostics showed noise floor, RSSI and SNR. |

## B. Messages must not be lost

| # | Check | Result | Notes |
|---|---|---|---|
| B1 | Phone B adds you as a new contact and DMs you straight away, while your contact list is still loading (reconnect radio A, then send at once): the message appears in the chat, once, after the list finishes loading | Not tried | No second phone or radio available. |
| B2 | Send a DM from B, then turn B's radio off and on so it retries: you get one notification and one message, not two | Not tried | No second phone or radio available. |
| B3 | Phone B posts in a channel that two repeaters can hear: one notification, not one per repeater | Not tried | No second phone or radio available. |
| B4 | Lock phone A for 15 minutes, DM from B: it still notifies. Reply from the notification: B gets it | Not tried | No second phone or radio available. |
| B5 | A channel message sent with a wrong phone clock shows at the time it arrived, not hours off | Not tried | No second phone or radio available. |

## C. Channel digest

| # | Check | Result | Notes |
|---|---|---|---|
| C1 | App Settings > Notifications > Summarise busy channels is on. From B, post 6 messages in #testing within 10 minutes: the first 5 alert, then they stop | Not tried | No second phone or radio available; the digest only counts received messages. |
| C2 | About 15 minutes after the first held message: one notification titled with the channel, saying how many more messages ("N more messages on this busy channel"). It shows no message text. Tapping it opens the channel | Not tried | No second phone or radio available; the digest only counts received messages. |
| C3 | While the channel is busy, post a message that mentions your node name: it alerts straight away | Not tried | No second phone or radio available; the digest only counts received messages. |
| C4 | A DM during the busy spell alerts straight away | Not tried | No second phone or radio available; the digest only counts received messages. |
| C5 | Turn the setting off and repeat 6 posts: every one alerts | Not tried | No second phone or radio available; the digest only counts received messages. |

## D. Remove old nodes automatically

Needs contacts the radio has not heard for a while. Check the Contacts list for ones with an old "last heard" time first, and favourite one of them to test the keep rule.

| # | Check | Result | Notes |
|---|---|---|---|
| D1 | App Settings, **Remove old nodes automatically** (off by default; periods start at 3 days). If it is already on, switch it off first so the confirmation dialog shows. Turn it on with a period short enough to catch an old contact: the confirmation says how many contacts will go right now, and Cancel leaves everything alone | Not tried | The setting was already on at 3 days (turned on by the owner a few days earlier), so the confirmation dialog was not seen. |
| D2 | Confirm: those contacts are removed from the radio and from the list. Their chats on the phone go too, as the confirmation said | Not tried | Not proven. The radio contact count fell from 514 to 484 within a minute of a fresh reconnect, which fits a removal run. Chat deletion not checked. |
| D3 | A favourite that is past the period stays | Not tried | No favourites on this radio. |
| D4 | A contact with unread messages that is past the period stays | Not tried | Could not see which contacts were removed. |
| D5 | A contact whose last heard time is unknown stays | Not tried | Could not see which contacts were removed. |
| D6 | With no radio connected, turn it on: the dialog says removal starts the next time a radio connects, and nothing is removed until then | Not tried | Needs the setting switched off and on again. |
| D7 | Turn the setting off again when done | Not tried | Left on at 3 days, as the owner uses it. |

## E. Look-alike names (PR 520)

You need at least one favourite, and a second contact whose name differs only by look-alike letters, for example one name and a copy with a zero for the letter o. Names are yours; use made-up names.

| # | Check | Result | Notes |
|---|---|---|---|
| E1 | Contacts list: the non-favourite copy shows "Name looks like <favourite>"; the favourite itself shows nothing | Not tried | No favourites, so the warning cannot fire on real data. |
| E2 | Open the copy's chat: a banner explains it is a different radio with a name that looks almost the same | Not tried | No favourites, so the warning cannot fire on real data. |
| E3 | Discovered contacts (Discovery): a discovered node that looks like a favourite is marked the same way | Not tried | No favourites, so the warning cannot fire on real data. |
| E4 | Two numbered units of one group (for example "Relay 1" and "Relay 2") are not marked | Not tried | No favourites, so the warning cannot fire on real data. |
| E5 | A repeater and a chat contact with the same name are not marked against each other | Not tried | No favourites, so the warning cannot fire on real data. |

## F. Safety features

**Warning: these send real alerts.** Trip contact = your phone B only.

| # | Check | Result | Notes |
|---|---|---|---|
| F1 | Send **Need help** as a check-in to phone B: B receives it and it carries your position | Not tried | No second phone or radio available, and no SOS recipients set. |
| F2 | Send **Pick me up** the same way: B receives it with your position | Not tried | No second phone or radio available, and no SOS recipients set. |
| F3 | Field ops > **Are you OK? sweep** > Ask everyone: confirm the prompt, then B sees "<name> asks: are you OK?" with one-tap answers | Not tried | No second phone or radio available, and no SOS recipients set. |
| F4 | Answer from B: A shows B as answered. With a second trip contact that does not answer, **Ask the ones who have not answered** asks only them | Not tried | No second phone or radio available, and no SOS recipients set. |
| F5 | **Clear** resets the sweep | Not tried | No second phone or radio available, and no SOS recipients set. |
| F6 | Security: the Duress PIN row is hidden until App lock is on and an unlock PIN is set. Turn on App lock, set an unlock PIN, then set a different duress PIN | Pass | The Duress PIN row appeared only after App lock was on and an unlock PIN was set. After setting a duress PIN it read On. |
| F7 | Lock the app, unlock with your normal PIN: opens normally, nothing sent | Pass | After the normal PIN the app opened on Home, still connected, with no SOS banner. The lock screen itself was not viewed, only the result. |
| F8 | Lock the app, unlock with the duress PIN: the app opens as usual with no banner, no chat entry and no log line, and phone B receives the quiet alert (or the one message you wrote). Cancel the alert on B afterwards | Partial | Screen part passed: after the duress PIN the app opened as normal, no banner, chat count unchanged. Not checked: the log line (debug logging off). No SOS recipients were set, so nothing was sent and no second phone could receive anything. |
| F8a | While the app is open on the duress PIN, Security shows no sign that a duress PIN exists. Lock and unlock with your normal PIN: it shows again | Pass | During the duress session Security listed no Duress PIN row. After unlocking with the own PIN the row (On) was back. No SOS banner appeared after that, which fits having no SOS recipients. |
| F9 | Hold the SOS button: B receives it. Cancel it | Not tried | No second phone or radio available, and no SOS recipients set. |
| F10 | Link watchdog (App Settings, **Silent link check**, note the time set): with radio A connected, make it stop answering while the link stays up (for example a radio that has hung, or the TCP link to a radio whose network was cut). After the set time the app shows "Connected but silent" and a **Reconnect** button. If you can't make a radio go silent without dropping the link, mark Not tried | Not tried | Could not make the radio go silent without dropping the link. |
| F11 | Tap **Reconnect** from F10: the link comes back and the notice clears | Not tried | Could not make the radio go silent without dropping the link. |

## G. Repeater tools (one repeater you own)

| # | Check | Result | Notes |
|---|---|---|---|
| G1 | Repeater settings > Regions card loads the repeater's region tree (no "No reply") | Not tried | No repeater available. |
| G2 | Turn flooding off for one region, Apply: the repeater's region list shows it denied. Revert puts it back | Not tried | No repeater available. |
| G3 | A long reply is not cut off (the card completes it from the repeater's allowed and denied lists) | Not tried | No repeater available. |

## H. Quiet radio alert

| # | Check | Result | Notes |
|---|---|---|---|
| H1 | Notifications must be allowed for Core in Android settings, and the radio must hear nothing for the whole wait (for example a shielded radio). App Settings, **Quiet radio alert**: note the setting (default 45 minutes, can be changed or turned off). Set it to the shortest option and leave radio A connected in a place that hears nothing, with the phone locked | Not tried | Notifications for Core were off in Android settings, and this radio hears dozens of nodes, so it never goes quiet. |
| H2 | After that time, a notification titled "Your radio has gone quiet" says nothing was heard for that many minutes. The app was not open | Not tried | Notifications for Core were off in Android settings, and this radio hears dozens of nodes, so it never goes quiet. |
| H3 | Any received packet pushes the alert back (check by receiving a message before the time is up: no alert) | Not tried | Notifications for Core were off in Android settings, and this radio hears dozens of nodes, so it never goes quiet. |
| H4 | Put the setting back to your normal value | Not tried | Notifications for Core were off in Android settings, and this radio hears dozens of nodes, so it never goes quiet. |

## I. Backup and restore with contacts

| # | Check | Result | Notes |
|---|---|---|---|
| I1 | Make an encrypted backup (saved to a place you choose on Android, with a passphrase). Uninstall, reinstall, restore: messages, settings **and contacts** all come back | Not tried | Needs an uninstall; not done on the owner's main phone. |
| I2 | Restart the app after the restore: the contacts are still there, and contacts you removed earlier stay removed | Not tried | Needs an uninstall; not done on the owner's main phone. |
| I3 | Install this build over the previous release: contacts and history kept | Pass | First installed 2026-11-04, updated 2026-12-21 over the previous build through Obtainium. Chats and contacts present afterwards. |
| I4 | Android's own cloud backup is off: Settings > System > Backup shows nothing for this app (the in-app encrypted backup is separate and still works) | Pass | Checked with adb: the package has no allow-backup flag and is not in the system backup list. Not looked at in the Settings app. |

## J. Optional gear

| # | Check | Result | Notes |
|---|---|---|---|
| J1 | A check-in sent by another app as a channel datagram (family check-in, "I'm safe" or "Need help") shows as a post in its channel; if the same check-in also arrives as text, it shows once. Read only: nothing is sent back | Not tried | Extra gear not available. |
| J2 | Share with TAK on: with a TAK app on the same network, the radio and nodes heard in the last day appear on its map; the screen reports points sent | Not tried | Extra gear not available. |
| J3 | Radio firmware update through a GDFU proxy to a **spare** nRF52840 repeater in its bootloader. Only with a board you can afford to lose. This has only run against a simulated proxy | Not tried | Extra gear not available. |

## K. Two radios on one phone (see TWO_RADIO_CHECK.md for the full list)

| # | Check | Result | Notes |
|---|---|---|---|
| K1 | With two radios added, DM radio 2 from phone B, then switch to radio 1 and tap the notification: it opens the chat on radio 2 | Not tried | Only one radio on the phone. |
| K2 | Reply from the notification while a different radio is active: the reply goes out from the radio the message arrived on | Not tried | Only one radio on the phone. |
| K3 | Remove radio 2 and add another: the new slot does not get a stale reply meant for the removed radio | Not tried | Only one radio on the phone. |

## Result

- Supported combinations (only those that passed): Galaxy A15, Android 17, Seeed T1000-E v1.19.0, Bluetooth.
- Known failures: none seen in the rows that were tried.
- Decision: **not yet.** Most rows could not be tried with one phone. Both rc.2 failures (Back dropping the link, no signal data on Home and Diagnostics) are confirmed fixed on hardware. The duress PIN works as described. Messages, digest, safety alerts, repeater tools and backup restore still need a second phone and radio.

## Observations (not rows)

- **Notifications were switched off for Core** in Android settings on this phone. That blocks every row that depends on a notification, and nothing in the app told the tester at the time. Worth checking whether Core should warn when it cannot notify.
- **Contact count above the limit.** Home briefly read "514 of 500 contacts" right after a fresh reconnect, then 484 within a minute. Likely the contact list syncing, then automatic removal running, but not confirmed.
- **Quiet radio alert can't be tested on a busy mesh.** A radio that hears dozens of nodes never goes quiet, so row H needs a shielded radio.
- **Row F6 wording** in the template was wrong and has been corrected: the Duress PIN row is hidden, not greyed with a message, until App lock and an unlock PIN are set.
