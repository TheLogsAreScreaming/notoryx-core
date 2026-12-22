# Radio check for everything since rc.2

Covers what has shipped since the last hardware session ([RELEASE_HARDWARE_CHECK_10.1.0-rc.2.md](RELEASE_HARDWARE_CHECK_10.1.0-rc.2.md)) and has only been tested in code. About two hours. Pair it with [TWO_RADIO_CHECK.md](TWO_RADIO_CHECK.md) for multiple radios and [REPEATER_AND_ROADMAP_CHECK.md](REPEATER_AND_ROADMAP_CHECK.md) for the repeater tools.

Mark each row **Pass**, **Fail** (say what happened) or **Not tried**. A row that wasn't tried stays **Not tried**, never Pass.

## Before you start

- **SOS and status checks send a real alert** to whoever is a trip contact or on the channel. Use only your own second phone and radio as the trip contact, tell anyone else who could hear, and cancel as soon as the row says so.
- Use the #testing channel and test words only. Do not name the app in any message sent over the air, and do not put real node names or IDs in the notes you share.
- Check first that notifications are allowed for Core in Android settings. Several rows depend on them.
- Turn **Remove old nodes automatically** off again after section D. It deletes contacts from the radio.

**You need:** phone A with Core and radio A, phone B with its own radio (the second node), and for section G one repeater you own. Sections marked *optional* need extra gear; skip them if you don't have it.

| | |
|---|---|
| Build tag + APK SHA-256 | |
| Date | |
| Tester | |
| Phone A + OS | |
| Radio A (model, firmware) | |
| Phone B + OS | |
| Radio B (model, firmware) | |
| Repeater (model, firmware) | |

## A. Re-check the two rc.2 failures

Both were fixed in code after the rc.2 session and never checked on hardware again.

| # | Check | Result | Notes |
|---|---|---|---|
| A1 | Connect radio A over Bluetooth, press Back on Home: the radio link stays up (Home still shows connected) | | |
| A2 | Connect fresh and open Home and Diagnostics without opening Live radio stats: noise, RSSI and SNR show values, not blanks | | |

## B. Messages must not be lost

| # | Check | Result | Notes |
|---|---|---|---|
| B1 | Phone B adds you as a new contact and DMs you straight away, while your contact list is still loading (reconnect radio A, then send at once): the message appears in the chat, once, after the list finishes loading | | |
| B2 | Send a DM from B, then turn B's radio off and on so it retries: you get one notification and one message, not two | | |
| B3 | Phone B posts in a channel that two repeaters can hear: one notification, not one per repeater | | |
| B4 | Lock phone A for 15 minutes, DM from B: it still notifies. Reply from the notification: B gets it | | |
| B5 | A channel message sent with a wrong phone clock shows at the time it arrived, not hours off | | |

## C. Channel digest

| # | Check | Result | Notes |
|---|---|---|---|
| C1 | App Settings > Notifications > Summarise busy channels is on. From B, post 6 messages in #testing within 10 minutes: the first 5 alert, then they stop | | |
| C2 | About 15 minutes after the first held message: one notification titled with the channel, saying how many more messages ("N more messages on this busy channel"). It shows no message text. Tapping it opens the channel | | |
| C3 | While the channel is busy, post a message that mentions your node name: it alerts straight away | | |
| C4 | A DM during the busy spell alerts straight away | | |
| C5 | Turn the setting off and repeat 6 posts: every one alerts | | |

## D. Remove old nodes automatically

Needs contacts the radio has not heard for a while. Check the Contacts list for ones with an old "last heard" time first, and favourite one of them to test the keep rule.

| # | Check | Result | Notes |
|---|---|---|---|
| D1 | App Settings, **Remove old nodes automatically** (off by default; periods start at 3 days). If it is already on, switch it off first so the confirmation dialog shows. Turn it on with a period short enough to catch an old contact: the confirmation says how many contacts will go right now, and Cancel leaves everything alone | | |
| D2 | Confirm: those contacts are removed from the radio and from the list. Their chats on the phone go too, as the confirmation said | | |
| D3 | A favourite that is past the period stays | | |
| D4 | A contact with unread messages that is past the period stays | | |
| D5 | A contact whose last heard time is unknown stays | | |
| D6 | With no radio connected, turn it on: the dialog says removal starts the next time a radio connects, and nothing is removed until then | | |
| D7 | Turn the setting off again when done | | |

## E. Look-alike names (PR 520)

You need at least one favourite, and a second contact whose name differs only by look-alike letters, for example one name and a copy with a zero for the letter o. Names are yours; use made-up names.

| # | Check | Result | Notes |
|---|---|---|---|
| E1 | Contacts list: the non-favourite copy shows "Name looks like <favourite>"; the favourite itself shows nothing | | |
| E2 | Open the copy's chat: a banner explains it is a different radio with a name that looks almost the same | | |
| E3 | Discovered contacts (Discovery): a discovered node that looks like a favourite is marked the same way | | |
| E4 | Two numbered units of one group (for example "Relay 1" and "Relay 2") are not marked | | |
| E5 | A repeater and a chat contact with the same name are not marked against each other | | |

## F. Safety features

**Warning: these send real alerts.** Trip contact = your phone B only.

| # | Check | Result | Notes |
|---|---|---|---|
| F1 | Send **Need help** as a check-in to phone B: B receives it and it carries your position | | |
| F2 | Send **Pick me up** the same way: B receives it with your position | | |
| F3 | Field ops > **Are you OK? sweep** > Ask everyone: confirm the prompt, then B sees "<name> asks: are you OK?" with one-tap answers | | |
| F4 | Answer from B: A shows B as answered. With a second trip contact that does not answer, **Ask the ones who have not answered** asks only them | | |
| F5 | **Clear** resets the sweep | | |
| F6 | Security: the Duress PIN row is hidden until App lock is on and an unlock PIN is set. Turn on App lock, set an unlock PIN, then set a different duress PIN | | |
| F7 | Lock the app, unlock with your normal PIN: opens normally, nothing sent | | |
| F8 | Lock the app, unlock with the duress PIN: the app opens as usual with no banner, no chat entry and no log line, and phone B receives the quiet alert (or the one message you wrote). Cancel the alert on B afterwards | | |
| F8a | While the app is open on the duress PIN, Security shows no sign that a duress PIN exists. Lock and unlock with your normal PIN: it shows again | | |
| F9 | Hold the SOS button: B receives it. Cancel it | | |
| F10 | Link watchdog (App Settings, **Silent link check**, note the time set): with radio A connected, make it stop answering while the link stays up (for example a radio that has hung, or the TCP link to a radio whose network was cut). After the set time the app shows "Connected but silent" and a **Reconnect** button. If you can't make a radio go silent without dropping the link, mark Not tried | | |
| F11 | Tap **Reconnect** from F10: the link comes back and the notice clears | | |

## G. Repeater tools (one repeater you own)

| # | Check | Result | Notes |
|---|---|---|---|
| G1 | Repeater settings > Regions card loads the repeater's region tree (no "No reply") | | |
| G2 | Turn flooding off for one region, Apply: the repeater's region list shows it denied. Revert puts it back | | |
| G3 | A long reply is not cut off (the card completes it from the repeater's allowed and denied lists) | | |

## H. Quiet radio alert

| # | Check | Result | Notes |
|---|---|---|---|
| H1 | Notifications must be allowed for Core in Android settings, and the radio must hear nothing for the whole wait (for example a shielded radio). App Settings, **Quiet radio alert**: note the setting (default 45 minutes, can be changed or turned off). Set it to the shortest option and leave radio A connected in a place that hears nothing, with the phone locked | | |
| H2 | After that time, a notification titled "Your radio has gone quiet" says nothing was heard for that many minutes. The app was not open | | |
| H3 | Any received packet pushes the alert back (check by receiving a message before the time is up: no alert) | | |
| H4 | Put the setting back to your normal value | | |

## I. Backup and restore with contacts

| # | Check | Result | Notes |
|---|---|---|---|
| I1 | Make an encrypted backup (saved to a place you choose on Android, with a passphrase). Uninstall, reinstall, restore: messages, settings **and contacts** all come back | | |
| I2 | Restart the app after the restore: the contacts are still there, and contacts you removed earlier stay removed | | |
| I3 | Install this build over the previous release: contacts and history kept | | |
| I4 | Android's own cloud backup is off: Settings > System > Backup shows nothing for this app (the in-app encrypted backup is separate and still works) | | |

## J. Optional gear

| # | Check | Result | Notes |
|---|---|---|---|
| J1 | A check-in sent by another app as a channel datagram (family check-in, "I'm safe" or "Need help") shows as a post in its channel; if the same check-in also arrives as text, it shows once. Read only: nothing is sent back | | |
| J2 | Share with TAK on: with a TAK app on the same network, the radio and nodes heard in the last day appear on its map; the screen reports points sent | | |
| J3 | Radio firmware update through a GDFU proxy to a **spare** nRF52840 repeater in its bootloader. Only with a board you can afford to lose. This has only run against a simulated proxy | | |

## K. Two radios on one phone (see TWO_RADIO_CHECK.md for the full list)

| # | Check | Result | Notes |
|---|---|---|---|
| K1 | With two radios added, DM radio 2 from phone B, then switch to radio 1 and tap the notification: it opens the chat on radio 2 | | |
| K2 | Reply from the notification while a different radio is active: the reply goes out from the radio the message arrived on | | |
| K3 | Remove radio 2 and add another: the new slot does not get a stale reply meant for the removed radio | | |

## Result

- Supported combinations (only those that passed):
- Known failures:
- Decision: ready to recommend / not yet
