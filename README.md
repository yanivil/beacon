# Beacon

Beacon makes incoming messages visible. When a text or a chat message
arrives, the whole screen blinks a colour and the camera light flashes, so
people who can't hear the notification sound still notice it.

It is designed for deaf and hard-of-hearing seniors: large bold text, WCAG AAA
contrast, big touch targets and plain wording.

## Status

- [x] **Step 0:** project rules (`CLAUDE.md`), README, CHANGELOG
- [x] **Step 1:** feasibility tests on a real phone: notification detection,
      camera light blinking, full-screen blink over other apps and the lock
      screen, alerts with the screen off and battery optimisation on, and a
      60-minute camera-light run at Fast (overheating warnings, battery
      drop). Each result is reported as tested on a named phone and Android
      version, or as not tested. Done on a Redmi 15C 5G with Android 16,
      and approved on 8 November 2026. Results:
      [`docs/feasibility.md`](docs/feasibility.md).
- [ ] **Step 2 (in progress):** Home, Alert settings, Test alert overlay and
      home-screen widget, built to match the design, plus the alert engine
      behind them. The spec is approved:
      [`docs/specs/2026-11-08-step2-design.md`](docs/specs/2026-11-08-step2-design.md).
      It is built in three PRs: screens, then the alert engine, then the
      widget, followed by PR 4 for what PR 2's reviews left over.
      - [x] **PR 0:** the spec and the plan for PR 1
        ([`docs/plans/2026-11-08-step2-pr1-screens.md`](docs/plans/2026-11-08-step2-pr1-screens.md)),
        merged as yanivil/beacon#5 on 9 November 2026.
      - [x] **PR 1:** the screens and the test alert, merged as
        yanivil/beacon#6 on 9 November 2026. Emulator checks:
        [`docs/checks/2026-11-step2-pr1.md`](docs/checks/2026-11-step2-pr1.md).
        Five of the six defects they found are fixed and re-checked on the
        emulator; the sixth needs TalkBack on the phone. It first ran on
        the test phone on 11 November 2026 (see the phone checks below).
      - [x] **PR 2:** the alert engine, merged as yanivil/beacon#7 on
        9 November 2026. Plan:
        [`docs/plans/2026-11-09-step2-pr2-alert-engine.md`](docs/plans/2026-11-09-step2-pr2-alert-engine.md).
        Emulator checks:
        [`docs/checks/2026-11-step2-pr2.md`](docs/checks/2026-11-step2-pr2.md).
        They found two defects, both fixed and re-checked on the emulator:
        an alert that started while the screen was off ended at once, and
        Android's one-time "Viewing full screen" panel covered the first
        alert. It first ran on the test phone on 11 November 2026 (see the
        phone checks below).
      - [x] **PR 3:** the widget and the timed pause, merged as
        yanivil/beacon#8 on 9 November 2026. Plan:
        [`docs/plans/2026-11-09-step2-pr3-widget.md`](docs/plans/2026-11-09-step2-pr3-widget.md).
        Emulator checks:
        [`docs/checks/2026-11-step2-pr3.md`](docs/checks/2026-11-step2-pr3.md).
        They found three defects, all fixed and re-checked on the
        emulator: after only a font-size change the widget stayed clipped
        until Glance drew it afresh, the launcher let it shrink to 3 × 2,
        and at 3 × 2 "PAUSED" broke and the resume time was cut off.
        It first ran on the test phone on 11 November 2026 (see the phone
        checks below).
      - [x] **App icon:** Beacon's own launcher icon, a black bolt on the
        design's yellow, merged as yanivil/beacon#9 on 9 November 2026.
        Emulator checks:
        [`docs/checks/2026-11-app-icon.md`](docs/checks/2026-11-app-icon.md).
      - [x] **PR 4:** PR 2's last two carry-overs, merged as
        yanivil/beacon#10 on 9 November 2026. Plan:
        [`docs/plans/2026-11-09-step2-pr4-carryovers.md`](docs/plans/2026-11-09-step2-pr4-carryovers.md).
        Emulator checks:
        [`docs/checks/2026-11-step2-pr4.md`](docs/checks/2026-11-step2-pr4.md).
        It first ran on the test phone on 11 November 2026 (see the phone
        checks below).
      - [x] **Lint clean-up:** lint's ten warnings about Beacon's own code
        and resources, merged as yanivil/beacon#11 on 10 November 2026.
        Checks:
        [`docs/checks/2026-11-lint-cleanup.md`](docs/checks/2026-11-lint-cleanup.md).
      - [x] **Dependency versions:** Gradle 9.9.1 and Kotlin 2.4.21, merged
        as yanivil/beacon#12 on 11 November 2026. Checks:
        [`docs/checks/2026-11-dependency-versions.md`](docs/checks/2026-11-dependency-versions.md).
      - [x] **compileSdk 37:** the owner's raise of compileSdk, and Compose
        1.12, Lifecycle 2.11 and Core KTX 1.19, merged as yanivil/beacon#13
        on 11 November 2026. Checks:
        [`docs/checks/2026-11-compile-sdk-37.md`](docs/checks/2026-11-compile-sdk-37.md).
      - [x] **Phone checks:** Step 2's app on the test phone for the first
        time, on 11 November 2026, merged as yanivil/beacon#14 on
        11 November 2026:
        [`docs/checks/2026-11-phone-checks.md`](docs/checks/2026-11-phone-checks.md).
        They found five defects (P1 to P5), and the owner made two
        decisions to build. Each fix comes in a PR of its own.
      - [x] **Right-to-left text (P1):** English lines read correctly on a
        phone set to Hebrew, merged as yanivil/beacon#15 on 11 November
        2026. Checks:
        [`docs/checks/2026-11-rtl-text-direction.md`](docs/checks/2026-11-rtl-text-direction.md).
      - [x] **The owner's own WhatsApp reply (P3):** a reply typed into a
        WhatsApp notification no longer flashes, merged as
        yanivil/beacon#16 on 11 November 2026. Checks:
        [`docs/checks/2026-11-own-whatsapp-reply.md`](docs/checks/2026-11-own-whatsapp-reply.md).
      - [x] **The Xiaomi battery step (P2):** names the row as HyperOS
        does, "Power", merged as yanivil/beacon#17 on 11 November 2026.
        Checks:
        [`docs/checks/2026-11-xiaomi-battery-step.md`](docs/checks/2026-11-xiaomi-battery-step.md).
      - [x] **The widget's text size (P4):** the owner's smaller state word
        and padding, so the resume time shows at 4 × 2, merged as
        yanivil/beacon#18 on 11 November 2026. Checks:
        [`docs/checks/2026-11-widget-text-size.md`](docs/checks/2026-11-widget-text-size.md).
      - [x] **Flash only when the phone isn't in use:** the owner's
        decision, merged as yanivil/beacon#19 on 11 November 2026. Checks:
        [`docs/checks/2026-11-flash-when-not-in-use.md`](docs/checks/2026-11-flash-when-not-in-use.md).
      - [x] **Background autostart on Xiaomi (P5):** a fourth setup row,
        merged as yanivil/beacon#20 on 11 November 2026. Checks:
        [`docs/checks/2026-11-xiaomi-autostart.md`](docs/checks/2026-11-xiaomi-autostart.md).
      - [x] **Home's wording for the in-use rule:** the ON card says Beacon
        flashes "when a message arrives and you aren’t using the phone",
        merged as yanivil/beacon#21 on 11 November 2026. The test phone now
        runs `main`'s build at `d3675d8`, and shows that line.
      - [x] **Alerts on battery:** the owner's cable-out check on the test
        phone, on 11 November 2026. Checks:
        [`docs/checks/2026-11-alerts-on-battery.md`](docs/checks/2026-11-alerts-on-battery.md).
      - [x] **The widget's pause on battery:** the owner's second cable-out
        check, that evening. Alerts came back on time after a 1-hour pause,
        and the widget came back to ON when an alert lit the screen; the
        widget's own alarm never fired. A message during a second pause,
        with the phone locked, didn't flash. Checks:
        [`docs/checks/2026-11-pause-on-battery.md`](docs/checks/2026-11-pause-on-battery.md).
- [x] **Google Play:** Beacon is live since 8 December 2026:
      https://play.google.com/store/apps/details?id=dev.beacon. Internal testing is done. Beacon
      1.0.1 was installed from Play on the test phone and flashed for a
      message with the phone locked (12 November 2026). Google approved
      the store listing and Play forms the same day. Since 14 November,
      1.0.2 is on Play's internal testing track for a few testers, and
      Google approved a store listing update (new feature graphic, widget
      screenshot and spelling) the same morning. 1.0.2 from Play passed its
      checks on the test phone. The closed test, with the owner's first 4
      testers, went to Google's review that afternoon and was approved ten
      minutes later. At least 12 testers stayed opted in from 16 to
      30 November, and that day the owner applied for production
      access. Google granted it on 1 December, and that evening
      1.0.4 went to Google's review as the production release, in
      all countries; Google published it on 8 December. 1.0.5
      replaced it for all users on 9 December:
      [`docs/store/release-checklist.md`](docs/store/release-checklist.md).
      The spec is approved (11 November 2026):
      [`docs/specs/2026-11-11-play-release-design.md`](docs/specs/2026-11-11-play-release-design.md).
      Plan: [`docs/plans/2026-11-11-play-release.md`](docs/plans/2026-11-11-play-release.md).
      Version 1.0.1 adds a Privacy section to Alert settings, with a
      button that opens the privacy policy in the browser, as Play's User
      Data policy asks before Google's review.
      Version 1.0.3 (on internal testing since 14 November) adds a "Visual alerts" ON/OFF
      switch to Alert settings and a choice of what the widget's tap does;
      see "Version 1.0.3" below. Google approved it for the closed test on
      14 November at 18:26.
      Version 1.0.4 (on internal testing since 15 November at 11:48, and
      on the closed test since Google approved it at 12:05) ends
      Alert settings with a line naming Beacon's version; see "Version
      1.0.4" below.

The app lives in [`app/`](app): one Gradle module, package `dev.beacon`,
Kotlin and Jetpack Compose. [`spikes/feasibility/`](spikes/feasibility)
holds the throwaway test app used in Step 1. It stays a separate project and
is not part of Beacon.

## What PR 1 delivers

- **Project setup:** the `app` module with exact library versions, minSdk
  29, compileSdk and targetSdk 36 (compileSdk is 37 since the compileSdk 37
  PR), no internet permission and Android backup
  off.
- **Settings:** the settings model and its defaults, saved on the phone with
  DataStore.
- **Theme:** Beacon's colours, type sizes and the bundled Atkinson
  Hyperlegible Next font, with a unit test that checks every text colour
  pair at 7:1 or more.
- **Blink clock and camera light:** one clock for the screen and the light,
  only at 30, 60 or 90 blinks a minute.
- **Home:** the Visual alerts card (ON or PAUSED), the app switches and the
  "How alerts look" summary.
- **Alert settings:** how long to flash (with Custom), blink speed and the
  screen flash colour, one for all apps or one per app.
- **Test alert:** the 3-second overlay that blinks the chosen colour, with a
  countdown and a Stop button.
- **Checks:** 120 unit tests, and emulator checks at the default and largest
  font sizes, in landscape, right-to-left and with TalkBack. Five of the six
  defects those checks found are fixed: system bar contrast, a squeezed
  icon, a right-to-left wrap and two TalkBack readings.

Not in PR 1: noticing messages, the real alert screen and the "Finish setup"
card (PR 2), and the widget (PR 3).

## What PR 2 delivers

- **Noticing messages:** a notification listener that reads only a
  notification's structure (its app, key, kind and times), never a title,
  a name or message text.
- **The message rules:** Beacon flashes for a new SMS, WhatsApp or Telegram
  message, and not for ongoing notifications such as WhatsApp's backup,
  group summaries, repeated updates of the same message, the person's own
  replies, paused alerts or an app switched OFF. A message waits for the
  saved settings, so it is never judged with the defaults.
- **Real alerts:** the alert controller now runs them. A real message
  replaces a running test, and a message during an alert never starts a
  second one. It keeps the phone's processor awake with a wake lock that
  always has a timeout, stops the camera light when the phone gets too hot,
  and releases the wake lock only after the light is off.
- **The alert screen:** "New message" and the app's name over the blinking
  colour, with a big Stop button that TalkBack focuses first. It opens over
  other apps and the lock screen, also when the screen is off. The system
  bars stay visible on black strips while it flashes, so their icons stay
  readable. It never shows who sent the message or what it says.
- **Endings:** Stop, Back, Home, the power button, the timer, or opening
  Beacon (the way to end a light-only alert).
- **The "Finish setup" card:** on Home while notification access, "Display
  over other apps" or the battery exemption is missing. Each row says ON or
  OFF and has an "Open settings" button for its page.
- **Checks:** 222 unit tests, and emulator checks of the setup card, real
  SMS alerts, every ending, the false-alert cases, the largest font,
  TalkBack and the keyboard. They found two defects, both fixed and
  re-checked: an alert that started with the screen off ended at once, and
  hiding the system bars brought up Android's "Viewing full screen" panel.

Not in PR 2: the widget, the timed pause and its Home line (PR 3).

## What PR 3 delivers

- **The home-screen widget:** "Beacon" in the widget picker, 4 × 2 cells
  by default. It shows ON on yellow or PAUSED on black, in the system font,
  and the whole widget is one tap target with one spoken label. One tap
  pauses alerts for 1 hour (from 1.0.3, or turns them OFF until the next
  tap, if chosen in Alert settings); a tap while paused turns them ON. Each line is
  measured as the launcher will draw it. When the widget is small or the
  font is large, the tap hint goes first, then the title, then the icon,
  then the resume time, which TalkBack still reads; the state word always
  stays. After a font-size change the widget is fitted again.
- **Following the phone's settings:** the widget follows a change of the
  12- or 24-hour setting, the time zone or the language by itself.
- **The timed pause:** Home's PAUSED card says "Back ON by itself at HH:MM."
  in the phone's 12- or 24-hour format, and Home turns ON at that time by
  itself.
- **Keeping it current:** every pause change goes through one coordinator,
  which saves it, sets or cancels a resume alarm and, when the pause
  changed, redraws the widget. A change that has started finishes even if
  Beacon is closed at once. The alarm is inexact with a 10-minute window,
  so Beacon needs no exact-alarm permission. A pause that has ended is
  also cleaned up when Beacon comes to the front, when the screen turns
  on, and after a time, time-zone or language change. Alerts never wait
  for any of this: they check the clock.
- **No new permissions:** the ones Glance's background library would add
  are removed, so Beacon still asks only for "Display over other apps" and
  the wake lock, and still has no internet permission.
- **PR 2's carry-overs:** rotating no longer ends a light-only alert while
  Beacon is in front, a real alert replaces a test without a moment of
  Idle in between, and the blink works out its regions only when the size
  or the bars change.
- **Checks:** 305 unit tests, lint with no errors, and emulator checks of
  the widget picker, the tap and pause path, auto-resume with the
  emulator's clock moved forward, the widget at font 1.0 and 2.0 at three
  sizes, TalkBack and the rotation carry-over. They found three defects, all fixed and re-checked:
  the widget stayed clipped after only a font-size change, it could be
  shrunk to 3 × 2, and at 3 × 2 its PAUSED state didn't fit.

Not in PR 3: every check on the test phone.

## What PR 4 delivers

- **A refused camera light reaches the alert:** when the light refuses
  mid-alert (for example another app takes the camera), the blinker leaves
  it off and tells the alert controller. The controller marks the light
  off and stops checking the heat for it, and the screen keeps blinking.
  A late report from an alert that has already ended or been replaced
  changes nothing. During a test, the overlay's camera line then says
  "Off while another app uses the camera"; before, it kept saying
  "Flashing too".
- **Battery steps for other phones:** the "Battery: No restrictions" row
  names the labels the phone's own Android version shows on the way from
  App info to "Unrestricted". On Android 14 and later: "Tap App battery
  usage. Tap the words Allow background usage, not its switch. If the next
  page’s switch is off, turn it on. Then tap Unrestricted." The row's
  switch would make Beacon "Restricted", so the steps steer away from it,
  and they also work when background use is already off. Android 14 and 15
  share that wording and Android 10 to 13 have their own, all taken from
  Android's Settings source and not tested. An Android 13 or 14 phone that
  never got its later update may show one label that differs. Xiaomi's
  steps don't change.
- **Checks:** 324 unit tests (11 new), lint with no errors, and emulator
  checks of the battery path on Android 16: the new steps followed word
  for word from "Optimized" and from "Restricted", each ending with the
  Battery row ON, and the row at font 2.0:
  [`docs/checks/2026-11-step2-pr4.md`](docs/checks/2026-11-step2-pr4.md).
  The choice of steps is a plain function tested in plain JUnit, so the
  tests need no extra Android versions. The refusal can't be made on the
  emulator, so it has unit tests only.

Not in PR 4: every check on the test phone, and the older Android
versions' battery steps on a screen.

## The launcher icon

Beacon's icon is the design's bolt in near-black `#0B0B0D` on the design's
yellow `#FFD60A`, 13.93:1: the widget's ON card, as an icon. The design has
no icon of its own; the owner chose this one from three ideas on
9 November 2026.

- **Adaptive:** `ic_launcher` and `ic_launcher_round` in
  `app/src/main/res/mipmap-anydpi/`, with vector background, foreground and
  monochrome layers. Each launcher cuts it to its own shape, and Android 13
  and later can show it as a themed icon.
- **Size:** the bolt is 44 dp tall and stays inside the 66 dp safe zone,
  which no launcher mask clips.
- **Widget picker:** the widget has no preview image of its own, so the
  picker shows this icon too.
- **Checks:** `LauncherIconTest` (8 unit tests, 313 in all) ties the
  colours to the theme tokens, the path to the design's bolt and the bolt
  to the safe zone. Lint loses its `MissingApplicationIcon` warning. On the
  emulator the icon shows on the launcher, on App info and in the widget
  picker, and as a themed icon:
  [`docs/checks/2026-11-app-icon.md`](docs/checks/2026-11-app-icon.md).
  It hasn't run on the test phone yet.

## The lint clean-up

Lint had 0 errors and 20 warnings after PR 4. Ten were about Beacon's own
code and resources, and this clean-up deals with all ten. What a person sees
and hears in English doesn't change.

- **Speed line:** "30 blinks a minute" is now a plural, so a translation
  can change its words with the number.
- **Spoken On and Off:** the setup row's own "On" and "Off" strings had the
  same names as Compose's private ones. That replaced Compose's English
  words, which TalkBack reads for every switch, with the same words, so
  nothing sounded different. But any later change to the setup row's words
  would have changed every switch too. They now have names of their own
  (`setup_state_on`, `setup_state_off`). On a phone set to another
  language, the setup row now says "On" and "Off" in English, like the
  rest of Beacon, where it used to borrow Compose's translation. The app
  switches keep Compose's translations.
- **Code order:** four shared composables take `modifier` as their first
  optional parameter, as Compose's guidelines ask.
- **Kept on purpose, with the reason beside each:**
  - The widget's target cell size, which only Android 12 and later read.
  - Backup: there are no separate rules for Android 10 and 11, because
    `allowBackup="false"` already turns backup off there.
  - `compileSdk` and `targetSdk` stay at 36, as `CLAUDE.md` says, so
    lint's two reminders that 37 exists are silenced on those two lines.
- **Left for the owner at the time:** 8 warnings about newer versions of
  Gradle, the Compose BOM and test libraries, Lifecycle, Core KTX and the
  Kotlin Compose plugin. The owner asked for them to be bumped; see the
  next section.

## The dependency versions

The owner asked for lint's 8 newer-version warnings to be dealt with on
11 November 2026. Two are bumped, and six can't be yet:

- **Gradle:** the wrapper goes from 9.8.2 to 9.9.1. Lint asked for 9.9.0,
  then found 9.9.1 once the build was on 9.9.0.
- **Kotlin:** 2.2.10 to 2.4.21, through the Compose compiler plugin. AGP's
  built-in Kotlin moves up to the same version, so the compiler and the
  plugin still match. The only library the app ships that changes is
  `kotlin-stdlib`.
- **Not bumped then:** Compose 1.12 (BOM 2026.09.00 and the UI test
  libraries), Lifecycle 2.11 and Core KTX 1.19 need compileSdk 37, and
  `CLAUDE.md` fixed compileSdk at 36. The build stops on 13 of their
  libraries if they are bumped. Only compileSdk had to change for them;
  targetSdk could stay at 36. The owner then raised compileSdk to 37; see
  the next section.
- **One test line:** Kotlin 2.4.21 warned about a bare `Unit` that did
  nothing at the end of a test, so it is removed.
- **Checks:** all 327 unit tests pass, with no compiler warnings. Lint
  reports 0 errors and 6 warnings. The APK's manifest and resources match
  `main`'s. On the emulator, Home, Alert settings and the test alert run
  as before:
  [`docs/checks/2026-11-dependency-versions.md`](docs/checks/2026-11-dependency-versions.md).
  It ran on the test phone in the phone checks below.

## compileSdk 37

On 11 November 2026 the owner raised compileSdk from 36 to 37 in
`CLAUDE.md`, so the held Compose, Lifecycle and Core KTX versions could be
bumped. targetSdk stays at 36, so Android treats Beacon as before.

- **What compileSdk 37 means:** the code is compiled against Android 17's
  APIs (SDK platform `android-37.0`). It doesn't change how Android 10 to
  16 run Beacon: that is targetSdk's job.
- **Bumped:** Compose BOM 2026.06.01 to 2026.09.00 (Compose 1.11.4 to
  1.12.1), the Compose UI test libraries to 1.12.1, Lifecycle 2.10.0 to
  2.11.0, and Core KTX 1.18.0 to 1.19.1.
- **Dropped from the app:** Compose UI 1.12 no longer needs
  `androidx.transition`, so it and six old support libraries it brought in
  leave the APK. Nothing new comes in.
- **No code changes:** Beacon's code builds as it is. One comment now says
  that material-ripple 1.12 still has no `ripple()`.
- **Checks:** all 327 unit tests pass, with no compiler warnings, and lint
  reports no issues. Its reminder that targetSdk 37 exists stays silenced on
  that one line, as before. On the emulator, every screen that can be put
  in the same place on both builds is pixel-identical to `main`'s, at font
  size 1.0 and 2.0. The test alert runs as before:
  [`docs/checks/2026-11-compile-sdk-37.md`](docs/checks/2026-11-compile-sdk-37.md).
  It ran on the test phone in the phone checks below.

## The phone checks

On 11 November 2026 Step 2's app ran on the test phone (Redmi 15C 5G,
Android 16, HyperOS 3) for the first time, with the owner at the phone:
[`docs/checks/2026-11-phone-checks.md`](docs/checks/2026-11-phone-checks.md).
Nothing in the code changed; each defect is fixed in a PR of its own.

- **What works:** installing, the icon, every screen at the owner's text
  size (1.45) in portrait and landscape, contrast measured from the screen,
  the camera light's timing, the three setup permissions, SMS and WhatsApp
  alerts with the phone unlocked or asleep and locked (plugged in), the
  1-minute end, Stop, ignoring WhatsApp's backup and group summaries,
  reconnecting the listener when Beacon is opened, the widget's pause and
  ON, and TalkBack (by the owner's report).
- **Defects:**
  - P1: with the phone in Hebrew, English lines are laid out right to left
    ("minute 1", full stops at the start). Fixed in the right-to-left text
    PR, below.
  - P2: the Xiaomi battery step says "Battery saver", but HyperOS in Hebrew
    names the row "חשמל" (Power). Fixed in the Xiaomi battery step PR,
    below.
  - P3: replying from a WhatsApp notification makes Beacon flash. Fixed in
    the own-reply PR, below.
  - P4: at the owner's text size the widget hides the resume time. Fixed
    with the owner's widget sizes, below.
  - P5: after a restart (HyperOS Autostart off), Beacon hears nothing until
    it's opened. Fixed with a Background autostart row, below.
- **The owner's decisions:** a real alert flashes only when the screen is
  off or locked, and does nothing while the phone is in use; the widget
  uses a smaller state word (40 and 48 sp) and 12 dp of padding.
- **Still not tested on the phone:** the resume alarm on its own (on
  battery too), a restart during a pause, the largest text size, the heat
  stop, and "Until I stop it". Alerts on battery and in Doze, and the
  widget's pause on battery, ran later the same day (see Alerts on battery,
  below); the resume alarm didn't fire there either.

## Right-to-left text

The phone checks' defect P1: on a phone set to Hebrew, Beacon's English
lines were laid out right to left, so "1 minute" read "minute 1" and full
stops moved to the start of the line.

- **The fix:** every text in the app is now drawn by one function,
  `BeaconText`. It takes each text's direction from its own words, so
  English reads left to right and a future Hebrew translation right to
  left, and it keeps the text at the start edge of the mirrored layout, on
  the right in Hebrew, where it sat before.
- **A guard:** a test fails if any file draws text another way.
- **Checks:** 333 unit tests pass (6 new), with no compiler warnings, and
  lint reports no issues. On the emulator, with Beacon set to Hebrew,
  `main`'s build shows "minute 1" and the fixed one "1 minute"; in English
  the screens are pixel-identical to `main`'s:
  [`docs/checks/2026-11-rtl-text-direction.md`](docs/checks/2026-11-rtl-text-direction.md).
  Not yet run on the test phone.

## The owner's own WhatsApp reply

The phone checks' defect P3: replying to a WhatsApp message from inside its
notification made Beacon flash for the owner's own reply.

- **Why:** Beacon took a message as the owner's only if it had no sender,
  or its sender's key was the owner's. WhatsApp sets no keys, and marks the
  reply with a sender named as the owner.
- **The fix:** for WhatsApp, when neither the sender nor the owner has a
  key, Beacon compares their names. The names are compared in memory only;
  Beacon keeps only the yes/no answer and logs nothing. Keys still decide
  when either side has one, and blank names never match. Other apps keep
  the old rule, because a wrong match would silently drop a real alert.
- **Checks:** 341 unit tests pass (8 new), with no compiler warnings, and
  lint reports no issues:
  [`docs/checks/2026-11-own-whatsapp-reply.md`](docs/checks/2026-11-own-whatsapp-reply.md).
  Not yet run on the test phone, the only place with WhatsApp.

## The Xiaomi battery step

The phone checks' defect P2: on Xiaomi phones the "Battery: No
restrictions" row said "Tap Battery saver", but the row to tap on App info
isn't called that.

- **Evidence:** HyperOS's own Security app, copied off the test phone,
  names the App info row "Power" ("חשמל" in Hebrew, which the phone
  showed), and also carries an older title for it, "Battery". "Battery
  saver" is the next page's heading, and "No restrictions" its option.
- **The fix:** "Tap Power (or Battery), then No restrictions."
- **Checks:** 342 unit tests pass (1 new), and lint reports no issues:
  [`docs/checks/2026-11-xiaomi-battery-step.md`](docs/checks/2026-11-xiaomi-battery-step.md).
  Not yet seen on the test phone.

## The widget's text size

The phone checks' defect P4: at the owner's text size, the 4 × 2 widget
showed only "PAUSED", because the resume time didn't fit under it.

- **The owner's choice:** "PAUSED" at 40 sp and "ON" at 48 sp (the design's
  52 and 64), with 12 dp of padding instead of 16. The owner picked this
  from a preview on the test phone; the spec lists it as a difference from
  the design.
- **Tests:** the fit is tested with the line heights the test phone itself
  measured, and four tests that pinned the old sizes are updated. 344 unit
  tests pass (2 new), with no compiler warnings, and lint reports no issues:
  [`docs/checks/2026-11-widget-text-size.md`](docs/checks/2026-11-widget-text-size.md).
  The preview with the same values ran on the test phone; this build
  hasn't yet.

## Flash only when the phone isn't in use

The owner's decision after the phone checks: while the phone is unlocked
and in use, a flashing yellow screen disrupts, and the message app's own
banner already shows the message.

- **The rule:** a real alert flashes only when the screen is off, or on but
  showing the lock screen. While the phone is in use Beacon does nothing,
  and that message stays handled, so it doesn't flash later. The test
  alert is not affected. `CLAUDE.md`'s scope records the decision.
- **Home says so:** the ON card's line ends "…when a message arrives and
  you aren’t using the phone." (a follow-up the owner asked for).
- **Checks:** 356 unit tests pass (12 new), with no compiler warnings, and
  lint reports no issues. On the emulator an SMS gave `IN_USE` with the
  screen on and unlocked, and an alert with the screen off and with the
  lock screen showing:
  [`docs/checks/2026-11-flash-when-not-in-use.md`](docs/checks/2026-11-flash-when-not-in-use.md).
  Not yet run on the test phone.

## Background autostart on Xiaomi phones

The phone checks' defect P5: with HyperOS's Autostart off, the phone
doesn't connect Beacon's listener after a restart, so Beacon hears nothing
until someone opens it.

- **The fix:** on Xiaomi phones the Finish setup card has a fourth row,
  "Background autostart", whose button opens HyperOS's own list, where the
  person turns on Beacon's switch. Beacon reads the setting through a hidden
  Android method.
- **A known limit:** if a phone blocks that method, the row shows its steps
  without ON/OFF, and only while another setup row is missing, so once the
  other three are on, nothing prompts for Autostart there.
- **On the test phone:** the row showed OFF, its button opened the right
  page, and after the owner turned the switch on the card went away. In one
  restart with Autostart on, Android connected Beacon's listener by itself
  once the phone was first unlocked, and an SMS flashed without anyone
  opening Beacon.
- **Checks:** 373 unit tests pass (17 new), with no compiler warnings, and
  lint reports no issues:
  [`docs/checks/2026-11-xiaomi-autostart.md`](docs/checks/2026-11-xiaomi-autostart.md).

## Alerts on battery

Two cable-out checks the owner ran alone on the test phone, on 11 November
2026, with `main`'s build at `d3675d8` and Beacon's default settings. The
owner reported only that each worked; everything else was read afterwards
from the phone's own records. Nothing in the code changed.

### First check: messages after hours asleep

- **What ran:** the phone lay off the cable, with its screen off, for more
  than three hours, mostly in Doze's deep idle (the phone's deepest sleep).
  Then a WhatsApp message and a message to the SMS app each flashed the
  screen and the camera light, 2 to 3 seconds after the message reached
  their app. The WhatsApp alert flashed once a second and ended by itself
  after 1 minute.
- **Battery:** the level stayed at 100%. The alerts' own cost is too small
  for its 1% steps.
- **The colours:** right, by the owner's report.
- **Checks:**
  [`docs/checks/2026-11-alerts-on-battery.md`](docs/checks/2026-11-alerts-on-battery.md).

### Second check: the widget's pause

- **What ran:** that evening, one tap on the widget paused alerts for
  1 hour. The phone lay locked on battery, mostly in deep idle, and no
  message came during the hour.
- **Alerts came back on time:** the first message after the hour flashed.
  Beacon is built to check the pause's end time on each message, so it
  didn't need anything else to switch alerts back on.
- **The widget came back to ON:** Beacon also sets an alarm to switch the
  widget back at the end of a pause, but that alarm never got its turn.
  When the alert lit up the screen, Beacon switched the widget back to ON
  itself, within a second, and cancelled the alarm.
- **A message during a pause:** later that evening the owner paused
  alerts again and locked the phone. A WhatsApp message then didn't flash,
  and Beacon's log gives the pause as the reason. The camera light stayed
  off. The screen did light up, but only to show WhatsApp's own
  notification on the lock screen, as the phone did for this message. An earlier message, sent with the phone
  unlocked, didn't flash either, but because the phone was in use.
- **Seen once:** the first alert's light came on about 4 seconds after the
  message reached WhatsApp. The likely cause is the phone going to sleep
  just as Beacon asked to keep it awake.
- **Checks:**
  [`docs/checks/2026-11-pause-on-battery.md`](docs/checks/2026-11-pause-on-battery.md).

### Still not tested

- The widget showing PAUSED during a pause (the phone checks saw PAUSED
  after a tap).
- The widget's alarm firing while the phone sleeps, and the widget coming
  back to ON when no message wakes the screen.
- A plain SMS from the phone network: the messages to the SMS app may have
  been RCS chat messages.

## Google Play

**Beacon is live on Google Play since 8 December 2026:**
https://play.google.com/store/apps/details?id=dev.beacon. The production release is 1.0.5 (versionCode 6),
live for all users since 9 December 2026; the first was 1.0.4
(versionCode 5), from 8 December. Both are in all 177 countries and
regions plus "Rest of World"
([record](docs/checks/2026-11-play-release.md)).

Before that, Beacon went through Google Play's internal testing track, for a few testers:
1.0.0 (versionCode 1) since 12 November 2026 at 09:49, 1.0.1
(versionCode 2, the in-app privacy link) since 10:22 the same day,
1.0.2 (versionCode 3, the privacy link's fixes) since 14 November at 09:23,
1.0.3 (versionCode 4, the Visual alerts switch and the widget choice)
since 18:06 the same day, and 1.0.4 (versionCode 5, the version line in
Alert settings) since 15 November at 11:48 ([spec](docs/specs/2026-11-11-play-release-design.md),
[plan](docs/plans/2026-11-11-play-release.md)). The store listing and the
Play forms went to Google's review at about 10:27 on 12 November, and
Google approved them the same day, so testers see the name "Beacon:
Visual Message Alerts".

- **Release build:** signed with the upload key from outside the
  repository (see "Release builds for Google Play" under Building). On the
  emulator it opened on its setup card, ran the test alert, paused from its
  widget, and flashed for an SMS with the screen off:
  [`docs/checks/2026-11-play-release.md`](docs/checks/2026-11-play-release.md).
- **Store texts:** [`docs/store/listing.md`](docs/store/listing.md), with
  each claim's source. They name SMS and WhatsApp only, since Telegram
  hasn't been tested on a phone.
- **Privacy policy:** [`PRIVACY.md`](PRIVACY.md): Beacon collects and
  shares nothing and has no internet access. It also explains Google
  Play's "automatic protection", which the owner kept on: Google adds an
  installer check to the copy Play delivers. From 1.0.1 (versionCode 2),
  the Privacy section at the end of Alert settings opens it in the
  browser, as Play's User Data policy asks. On the emulator the button
  handed the address to Chrome:
  [`docs/checks/2026-11-play-release.md`](docs/checks/2026-11-play-release.md).
- **From Play on the test phone:** 1.0.1 installed by the Play Store, with
  no internet permission; automatic protection added only Play's licence
  check (`com.android.vending.CHECK_LICENSE`). With the phone locked, an
  SMS woke the screen to the alert and flashed the camera light until
  Stop, and the Privacy button opened the policy in Chrome (same record).
- **1.0.2 and the listing update (14 November 2026):** 1.0.2
  (versionCode 3), with the privacy link's review fixes, went to internal
  testing with the owner's yes. The store's feature graphic ("See when
  messages arrive"), the widget screenshot (on a black background) and
  the US spelling "color" in the full description, from
  [`docs/store/`](docs/store), went to Google's review the same morning,
  and Google approved them at 10:34.
  On the test phone, 1.0.2 from Play kept its setup, its Privacy button
  opened the policy in Chrome, and a message flashed with the phone locked
  ([record](docs/checks/2026-11-play-release.md), checks 16 to 19).
- **Closed test (started 14 November 2026):** the owner said yes to
  setting it up with the first 4 testers, so Google's review of it runs
  while more are found. It uses Play's "Closed testing - Alpha" track,
  the "Beacon testers" list, all countries and 1.0.2. It went to Google's
  review at 17:13 and was approved at 17:23, and has offered 1.0.3 since
  18:26. On 15 November the list had 15 addresses and the owner sent the
  join link; Play showed 2 testers opted in that morning and 4 at
  12:26, still 4 at 15:31. That afternoon, at the owner's request,
  internal testing got its own list, "Beacon internal testers", with two
  addresses, so "Beacon testers" is on the closed test only (Google says
  someone who joins the internal test can't be on the closed test). That
  evening the list grew to 20 addresses, to 23 on 16 November and to
  25 on 20 November. By 10:00 on 16 November at least 12 testers had
  opted in, and the 14 days in a row were done on 30 November. That
  day, at 14:45, the owner applied for production access, and Google
  granted it on 1 December. At 19:21 that day, with the owner's yes,
  1.0.4 went to Google's review as the production release, in all
  countries as a full rollout:
  [`docs/store/release-checklist.md`](docs/store/release-checklist.md).

## Version 1.0.3: turn alerts OFF until turned back ON

Testers asked for a way to turn alerts off with no time limit, from the
widget and from the settings. The owner chose the design on 14 November
2026 ([Step 2 spec](docs/specs/2026-11-08-step2-design.md), sections 5, 8,
10 and 11, and conflict 20):

- **A "Visual alerts" switch at the top of Alert settings.** It shows ON
  or OFF in words and is one Switch for TalkBack. OFF is the same pause as
  Home's "Pause all alerts", with "You will NOT see any flashes until you
  turn alerts back on."; ON turns alerts back on, and also ends the
  widget's 1-hour pause early. Home, the widget and the switch all draw
  the one saved pause.
- **A "Widget" choice in Alert settings:** what one widget tap does while
  alerts are ON, "Pause for 1 hour" (the default, so nothing changes for
  anyone who doesn't choose) or "Turn OFF until I tap again". With the
  second, the widget says "Tap to turn OFF", and a tap shows PAUSED with
  no time, since nothing turns alerts back on by itself. The widget keeps
  its one big button.
- **Checked on the emulator** (Android 16): 1.0.3 installed over 1.0.2
  kept the 1-hour choice, the switch and the widget turned alerts off and
  on and stayed in step, no resume alarm was set for the widget's OFF, the
  layout fit at the largest font, and TalkBack read the switch, the
  options and the widget:
  [`docs/checks/2026-11-alerts-off-until-on.md`](docs/checks/2026-11-alerts-off-until-on.md).
  Once, right after a font change and quick test swipes over the switch,
  alerts were found OFF; three replays didn't repeat it (same record,
  "Seen once"). Not yet checked on the test phone, and no message was sent
  while alerts were OFF.
- **On Google Play:** 1.0.3 (versionCode 4) has been on internal testing
  since 14 November 2026 at 18:06, with the owner's yes
  ([record](docs/checks/2026-11-play-release.md)). With the owner's yes it
  went to the closed test's review at 18:10, and at 18:19 the store text
  that mentions the new choice ([`docs/store/listing.md`](docs/store/listing.md))
  joined it in one review. Google approved both at 18:26, so the closed
  test offers 1.0.3 and the store shows the new text. On 15 November the
  owner saw version 1.0.3 from Play on the test phone and turned alerts
  off with the Visual alerts switch.

## Version 1.0.4: the version in Alert settings

The owner couldn't tell from the app which version a phone had, and asked
for it on 15 November 2026 ([Step 2 spec](docs/specs/2026-11-08-step2-design.md),
section 8, item 7):

- **The last line of Alert settings,** under Privacy: "Beacon version
  1.0.4", in 20 sp body text and the secondary colour already checked for
  7:1. TalkBack reads it as plain text.
- **From the build:** the number is `BuildConfig.VERSION_NAME`, the
  `versionName` in `app/build.gradle.kts`, so it changes with each release
  and is never typed by hand.
- **Checked on the emulator** (beacon-api36, Android 16, 15 November
  2026): the signed 1.0.4 release build installed over 1.0.3 and kept its
  settings; the end of Alert settings showed "Beacon version 1.0.4" under
  "Opens in your web browser.", and at font scale 2.0 it was whole on one
  line. Not tested: TalkBack reading it on the emulator (the unit tests
  check it is plain text), and the test phone (Hebrew, right to left).
- **Version:** 1.0.4 (versionCode 5), on Google Play's internal testing
  since 15 November 2026 at 11:48, with the owner's yes
  ([record](docs/checks/2026-11-play-release.md)). With the owner's yes it
  went to the closed test's review at 11:51, and Google approved it at
  12:05, so the closed test offers 1.0.4.

## Version 1.0.5: a smaller download

Google Play warned on every bundle that it had no deobfuscation file,
because shrinking (R8) was off. The owner asked to fix it, after 1.0.4 is
live ([spec](docs/specs/2026-12-02-release-shrinking-design.md),
[plan](docs/plans/2026-12-02-release-shrinking.md)):

- **Shrinking is on in the release build:** code and resource shrinking
  with Android's optimised rules. The bundle now carries the mapping file
  Play asked for. Nothing in what Beacon does, says or shows changes.
- **Four rules** in [`app/proguard-rules.pro`](app/proguard-rules.pro),
  each found by a release-build check or the branch's final review: the
  widget's tap handler, which Glance creates by name; the widget's class
  name, which Glance saves on the phone; and WorkManager's database and
  input mergers, which Glance's WorkManager 2.7.1 and Room 2.2.5 create
  by name. Without the database rule, the first shrunk build crashed at
  start-up.
- **Smaller:** the release bundle went from 8.8 MB to 4.1 MB (with the
  mapping file), and the release APK from 23.9 MB to 3.1 MB.
- **Checked on the emulator** (beacon-api36, Android 16, 2 December 2026):
  installed over 1.0.4 with its settings kept, then opening, the test
  alert, the widget's two tap choices, an SMS flashing with the screen
  off, the Visual alerts switch, the version line, and no decision log;
  and an update from 1.0.4 with its widget placed and setup done, after
  which the widget still followed the switch and taps and an SMS still
  flashed ([record](docs/checks/2026-12-release-shrinking.md)). Not tested: a
  real phone (the Redmi 15C 5G is no longer available) and the copy from
  Play.
- **Version:** 1.0.5 (versionCode 6). On Google Play's internal testing
  since 9 December 2026 at 11:59, where Play no longer warned about a
  deobfuscation file. Sent to Google's review for production at 12:06,
  for all users at once, with the owner's yes, and **live at 100% the
  same day**. Play had flagged 1.0.4's obfuscation at 0% (fix by
  February 2027); it shows that issue for 1.0.4 only, not for 1.0.5.
  Not checked on a real phone, the owner's choice. Its release
  notes, approved by the owner on 2 December 2026: "Beacon is now a
  smaller download. Nothing else changes."
- **Play's two suggestions for 1.0.5,** about edge-to-edge display,
  have no deadline. Both point at the AndroidX Activity library's own
  code behind `enableEdgeToEdge()`, which Beacon's two screens call;
  Beacon's code doesn't use the deprecated calls Play names. No action
  ([record](docs/checks/2026-11-play-release.md)).

## What Step 1 found

On the test phone, Beacon works if the person grants three things:

- **Notification access**, to notice SMS and WhatsApp messages (heard about
  0.3 s after they arrive).
- **Display over other apps**, so the blink screen can open over other apps
  and the lock screen. Without it, only the camera light flashes.
- **Battery saver: "No restrictions"** for Beacon (HyperOS). Without it,
  HyperOS freezes Beacon while the phone sleeps, and alerts wait until the
  phone is charged.

The camera light needs no permission, and Beacon needs no SMS, call log or
phone permissions. Telegram was not tested, and calls are out of scope.
Details, sources and the owner's decisions are in
[`docs/feasibility.md`](docs/feasibility.md).

## Planned features

From the design:

- **Flash for these apps:** Texts (SMS), WhatsApp messages and Telegram
  messages, each switched ON or OFF. Beacon flashes only when a message is
  received, never for backups or other app activity, and only when the
  screen is off or the lock screen is showing (owner, 11 November 2026).
  Telegram wasn't tested in Step 1. The design also shows Phone Calls and
  WhatsApp video calls; those are out of scope.
- **How long to flash:** 1 min, 5 min, Custom (1 to 60 minutes in fixed
  steps) or Until I stop it. The default is 1 min.
- **Blink speed:** Slow (30), Medium (60) or Fast (90) blinks a minute.
- **Screen flash colour:** Red, Yellow, Blue, Green or White, either one
  colour for all apps or a different colour for each app.
- **Test alert:** a 3-second preview of the alert.
- **Home-screen widget:** shows ON or PAUSED; one tap pauses alerts for 1 hour.

Added in the Step 2 spec:

- **Finish setup:** a card on Home, shown only while notification access,
  "Display over other apps" or the battery setting "No restrictions" is
  missing, or, on Xiaomi phones, Background autostart is off. Each row
  shows ON or OFF, except an Autostart that Beacon can't read, and opens
  the right settings page.
- **Alert screen:** "New message" and the app's name over the blinking
  colour, with a big Stop button. It never shows who sent the message or
  what it says.
- **No internet:** Beacon has no internet permission, and settings never
  leave the phone.

Added for Google Play (1.0.1):

- **Privacy:** a section at the end of Alert settings, with the line
  "Beacon keeps your settings on this phone and sends nothing anywhere."
  and a "Read the privacy policy" button that opens
  [`PRIVACY.md`](PRIVACY.md) in the phone's web browser. The browser loads
  the page, so Beacon still needs no internet permission. From 1.0.2 the
  button names the browser when Beacon can tell which app it is (the
  default browser, or the only one), so the GitHub app can't take the
  page; otherwise Android chooses, as before. On the button, TalkBack says
  "Double-tap to open in your web browser".

## Tech stack

- Kotlin, Jetpack Compose (app UI), Jetpack Glance (home-screen widget)
- **minSdk 29 (Android 10)**; compileSdk 37; targetSdk 36
- Built with Gradle 9.9.1, AGP 9.5.1 and Kotlin 2.4.21, with Compose 1.12,
  Lifecycle 2.11 and Core KTX 1.19.

Per Google's October 2026 distribution data, minSdk 29 covers about 94% of
active Android phones, and every supported phone follows the same rules for
showing a full-screen alert from the background (restricted since
Android 10). The trade-off is that Android 8 and 9 phones (about 5%) can't
install Beacon.

## Building

You need JDK 21 and the Android SDK with platform 37 (`android-37.0`) and
build-tools 36. The Step 1 test app still uses platform 36.
[Android Studio](https://developer.android.com/studio) includes both, but
isn't required: the command-line tools are enough. Set `ANDROID_HOME` to the
SDK folder. Gradle comes with each project's wrapper.

From the repo root, build the app:

```bash
./gradlew :app:assembleDebug
```

Run the unit tests:

```bash
./gradlew :app:testDebugUnitTest
```

Check the code with lint. The report goes to `app/build/reports/`. It
should say "No issues found":

```bash
./gradlew :app:lintDebug
```

Install it on one device or emulator, named by its serial (see
`adb devices`):

```bash
ANDROID_SERIAL=<serial> ./gradlew :app:installDebug
```

### Release builds for Google Play

A release build is signed with the Play upload key, which never lives in
this repository. Its keystore is `~/.android-keys/beacon-upload.jks`, and
four Gradle properties in `~/.gradle/gradle.properties` point to it:
`BEACON_UPLOAD_STORE_FILE`, `BEACON_UPLOAD_STORE_PASSWORD`,
`BEACON_UPLOAD_KEY_ALIAS` and `BEACON_UPLOAD_KEY_PASSWORD`. Both files are
readable only by their owner. Keep a backup of both, for example in a
password manager: if the key is lost, Google can reset the upload key, but
that takes a request and a wait.

Build the bundle for Play (it goes to
`app/build/outputs/bundle/release/app-release.aab`):

```bash
./gradlew :app:bundleRelease
```

Without the four properties, a release build stops at once and names the
missing ones. Debug builds and the unit tests don't need them. On a fresh
clone without the key, this includes `./gradlew build` and
`./gradlew assemble`, which build the release too: use the debug commands
above instead (`:app:assembleDebug`, `:app:testDebugUnitTest`,
`:app:lintDebug`). Since 1.0.5 release builds are shrunk (R8), so a
release build needs its own checks on a device or the emulator, because
the unit tests run on the unshrunk debug build. Beacon's keep rules, each
with its reason, are in [`app/proguard-rules.pro`](app/proguard-rules.pro),
and the checks are in
[`docs/checks/2026-12-release-shrinking.md`](docs/checks/2026-12-release-shrinking.md).
Up to 1.0.4 shrinking was off
([`docs/specs/2026-11-11-play-release-design.md`](docs/specs/2026-11-11-play-release-design.md),
section 4).

Build the Step 1 test app:

```bash
cd spikes/feasibility && ./gradlew assembleDebug
```

Install it on a phone with USB debugging on:

```bash
adb install -r spikes/feasibility/build/outputs/apk/debug/beacon-feasibility-spike-debug.apk
```

How to run each test is in [`docs/feasibility.md`](docs/feasibility.md).

## Safety and accessibility rules

The full rules are in [`CLAUDE.md`](CLAUDE.md). In short:

- Every text colour pair is at least 7:1 contrast; body text at least 20sp;
  headers at least 28sp and bold; touch targets at least 64dp.
- Every switch says ON or OFF in words; no sliders, hamburger menus or
  icon-only buttons; a flat 2-tab bottom bar; usable at the largest font size.
- Every control works with TalkBack: correct roles, state read aloud and a
  spoken label for every icon.
- All text lives in `strings.xml` and layouts use start/end, so a Hebrew
  (right-to-left) version stays possible.
- Blink speed is limited to the presets 30, 60 and 90 blinks a minute, never
  more than 3 flashes a second (WCAG 2.3.1).

## Security

The repository is public since 11 November 2026. Report a security or
privacy problem privately through the Security tab's "Report a
vulnerability", as [`SECURITY.md`](SECURITY.md) explains; it also lists
what Beacon reads and keeps. GitHub's secret scanning and push
protection, Dependabot, and a ruleset that keeps `main` behind pull
requests are on. Before going public, the whole history and the pull
requests were checked for secrets and private data, and none was found.
A few personal details stay on purpose, such as the owner's name on merge
commits and the test phone's model. The record lists the check and each
setting:
[`docs/checks/2026-11-public-repo-audit.md`](docs/checks/2026-11-public-repo-audit.md).

## License

Beacon is licensed under the [PolyForm Strict License 1.0.0](LICENSE.md),
copyright 2026 Bernhard Software. Anyone may use it for a non-commercial
purpose: personal use, or a charity, school, public research, health or
safety organisation, or government body. Nobody may change it, copy it or
share it, and nobody may use it commercially, without asking Bernhard
Software first. The licence's "No Liability" clause says that, as far as
the law allows, the software comes as is, without any warranty, and the
licensor isn't liable for damages from using it. The bundled Atkinson
Hyperlegible Next font keeps its own licence, the SIL Open Font License
1.1.

## Disclaimer

Beacon is an aid, not a safety device. It can miss a message or flash late,
for example if a permission is turned off, if the phone's battery settings
hold it back, or if a message app changes how it notifies. Don't rely on it
alone where a missed message could cause harm. Beacon flashes the screen
and the camera light, at most 1.5 times a second; anyone with photosensitive
epilepsy should check with a doctor before using it.

## Contributing

- Work on a `feature/<desc>` or `fix/<desc>` branch, never on `main`.
- Never commit signing keys, passwords, tokens or credential files;
  [`.gitignore`](.gitignore) blocks the usual ones.
- GitHub access uses the owner's `gh` login on this Mac (since
  30 November 2026); see the Git rules in [`CLAUDE.md`](CLAUDE.md).
- Every change comes with a PR draft (Title, Context/Why, Summary of Changes,
  Test Steps, Doc Impact), an updated README, and an entry under
  `[Unreleased]` in [`CHANGELOG.md`](CHANGELOG.md).

## Design

The design reference is an HTML prototype:
https://claude.ai/code/artifact/57db235d-b0b1-4b3d-af5c-bdee1677e1f2
It is titled "Visual Alerts"; the app's name is Beacon.
