# Release shrinking: Beacon 1.0.5 on the emulator

The checks for [`2026-12-02-release-shrinking-design.md`](../specs/2026-12-02-release-shrinking-design.md),
section 5: the shrunk release build itself, because unit tests run on the
unshrunk debug build. Plan: [`2026-12-02-release-shrinking.md`](../plans/2026-12-02-release-shrinking.md).

| | |
|---|---|
| Emulator | `beacon-api36` (`emulator-5554`), Android 16, font scale 1.0 |
| Builds | 1.0.4 (versionCode 5): `./gradlew :app:assembleRelease` on `dea36f1`, shrinking off. 1.0.5 (versionCode 6): the same command on this branch, shrinking on, signed with the upload key |
| Date | 2 December 2026, about 10:30 to 10:47 |

## What shrinking needed

| Finding | How it showed | Rule in `app/proguard-rules.pro` |
|---|---|---|
| The widget's tap handler lost its constructor | Shrinking on, no Beacon rule: `usage.txt` listed `dev.beacon.widget.TogglePauseAction: public void <init>()` as removed, and the dex had the class without `<init>()`. Glance creates it by name, so a widget tap would have done nothing. | `-keep class dev.beacon.widget.TogglePauseAction { <init>(); }` |
| WorkManager's database lost its constructor | The first 1.0.5 build, installed over 1.0.4, crashed at start-up: "Unable to get provider androidx.startup.InitializationProvider … Failed to create an instance of androidx.work.impl.WorkDatabase". `usage.txt` listed `WorkDatabase_Impl.<init>()` as removed. Glance 1.2.0 brings in WorkManager 2.7.1 and Room 2.2.5, and Room creates the database by name. | `-keep class * extends androidx.room.RoomDatabase { <init>(); }` |
| WorkManager's input mergers lost their constructors | The same build's `usage.txt` listed `OverwritingInputMerger.<init>()` and `ArrayCreatingInputMerger.<init>()` as removed. WorkManager creates the merger by name before a job runs, such as Glance's widget redraw. | `-keep class * extends androidx.work.InputMerger { <init>(); }` |
| The widget's class lost its name | Found by the final review of the branch: `mapping.txt` showed `dev.beacon.widget.BeaconWidget` merged into a class named `o2`. Glance saves the widget class's name on the phone, and `BeaconWidget().updateAll()` finds the placed widgets by it, so after an update from 1.0.4 (which saved `dev.beacon.widget.BeaconWidget`) the widget redraws only once Android sends it an update and Glance saves the new name. On the emulator that broadcast came at once ("Trying to notify widget update for package dev.beacon"), so the widget still followed the Visual alerts switch; where it doesn't arrive, as HyperOS can do for an app without Autostart, the widget would keep showing ON while alerts are paused. R8 can pick a new name in any release. | `-keepnames class dev.beacon.widget.BeaconWidget` |

With the four rules, `apkanalyzer dex packages` lists `<init>()` for
`TogglePauseAction`, `WorkDatabase_Impl`, `OverwritingInputMerger` and
`ArrayCreatingInputMerger`, and `usage.txt` no longer lists those
constructors (it still lists members nothing uses, such as Compose's
`$stable` markers). `mapping.txt` maps
`dev.beacon.widget.BeaconWidget -> dev.beacon.widget.BeaconWidget`.
`SystemForegroundService`'s constructor is still removed; the release
manifest doesn't declare that service, so nothing starts it.

The Autostart read needs no rule: `Autostart.kt` reflects on Android's own
`AppOpsManager`, which R8 never renames. Only a Xiaomi phone exercises it.

## The bundle and the size

| | 1.0.4, shrinking off | 1.0.5, shrinking on |
|---|---|---|
| Release bundle (`.aab`) | 8,848,923 bytes | 4,063,588 bytes (it includes the mapping file) |
| Release APK (all screen sizes and processors in one) | 23,932,868 bytes | 3,118,681 bytes |

The 1.0.5 bundle contains
`BUNDLE-METADATA/com.android.tools.build.obfuscation/proguard.map`, the
mapping file Play asked for. There is no `bundletool` on this Mac, so the
APK stands in for the download; Play's per-phone download is smaller than
either.

## The checks

1.0.4 was installed first and set away from its defaults in Alert settings:
5 min, Fast, Blue, "Same color for all apps", the widget's "Turn OFF until I
tap again", Visual alerts ON. Then 1.0.5 was installed over it with
`adb install -r`, as an update. The first 1.0.5 build crashed (above); the
build with all three rules was then installed over the same data, which
the crashed start-up hadn't touched.

| Check | Result |
|---|---|
| 1. It opens on Home; the launcher icon and splash show | Tested on emulator beacon-api36, Android 16. Home opened with "Finish setup" (setup not done on this install). The splash showed the black bolt on white; the widget list showed the yellow bolt icon. |
| 2. The test alert runs and ends by itself | Tested on emulator beacon-api36, Android 16. "Test alert" showed "This is how your alerts will look" with "1 second left", then went back to Alert settings by itself. |
| 3. The widget is placed and a tap pauses for 1 hour, then turns ON | Tested on emulator beacon-api36, Android 16. Added from the launcher's widget list ("Add Beacon widget"). With "Pause for 1 hour": a tap at about 10:44:29 showed PAUSED, "Back ON by itself at 11:44 AM", with a `RTC_WAKEUP` alarm for `dev.beacon/.widget.ResumeReceiver` at 11:44:29 (`window=+10m0s0ms`). A second tap: ON, "Tap to pause for 1 hour", and the alarm was cancelled ("Reason=alarm_cancelled"; no Beacon alarm pending). |
| 4. With setup finished and the screen off, an SMS flashes | Tested on emulator beacon-api36, Android 16. Setup finished over adb (notification access for `dev.beacon/dev.beacon.alert.BeaconListener`, display over other apps, the battery exemption). Screen asleep, `adb emu sms send 5551234 "Shrink check"`: the screen woke to `AlertActivity`, "New message", "Texts (SMS)", in blue (1.0.4's setting), with Stop. Stop went back to Beacon. |
| 5. No decision log | Tested on emulator beacon-api36, Android 16. `logcat -s Beacon:D` had no lines during check 4, and the crash log had no Beacon entry after the fix. |
| 6. The Visual alerts switch turns alerts OFF and ON, and Home follows | Tested on emulator beacon-api36, Android 16. OFF: "You will NOT see any flashes until you turn alerts back on.", and Home showed PAUSED with "Turn alerts back ON". ON: Home showed ON again. |
| 7. The widget's "Turn OFF until I tap again" | Tested on emulator beacon-api36, Android 16. The placed widget read "Tap to turn OFF" (1.0.4's saved choice). A tap: PAUSED, "Tap to turn ON now", no end time and no Beacon alarm. A second tap: ON. |
| 8. The version line | Tested on emulator beacon-api36, Android 16. Alert settings ends with "Beacon version 1.0.5". |
| 9. The Autostart row | Tested on emulator beacon-api36, Android 16. Home has no Autostart row, as on any phone that isn't a Xiaomi. |
| 10. 1.0.4's settings survive the update | Tested on emulator beacon-api36, Android 16. After the update Alert settings still had 5 min, Fast, Blue, "Same color for all apps", "Turn OFF until I tap again" and Visual alerts ON. |

## The update path with the widget

After the final review, with all four rules (2 December 2026, about
11:05 to 11:09). Tested on emulator beacon-api36, Android 16:

1. 1.0.4 installed fresh, setup finished over adb (notification access,
   display over other apps, the battery exemption), and the widget
   placed from the launcher: "Visual alerts are ON. Tap to pause for
   1 hour."
2. 1.0.5 installed over it with `adb install -r`. Notification access
   was still granted (`enabled_notification_listeners` still named
   Beacon).
3. The Visual alerts switch OFF: the widget read "Visual alerts are
   PAUSED. Tap to turn them back on now." Switch ON: "Visual alerts
   are ON. Tap to pause for 1 hour."
4. A widget tap: "Visual alerts are PAUSED until 12:08 PM". A second
   tap: ON again.
5. Screen asleep, `adb emu sms send 5551234 "Update check"`: the screen
   woke to `AlertActivity`, "New message", "Texts (SMS)". No decision
   log lines, no crash.

The same path with the build before the name rule also redrew the
widget on the emulator, because Android sent the widget its update
right after the app update; the rule removes the dependence on that
broadcast.

## Not tested

- **A real phone,** including the camera light and, on a Xiaomi, the
  Autostart row. The Redmi 15C 5G used so far is no longer available
  (owner, 2 December 2026). On 9 December the owner chose to release
  1.0.5 without this check, on the emulator checks and users'
  feedback. Plan Task 5.
- **The copy Play delivers,** on a phone. Play itself no longer warns
  about a deobfuscation file for 1.0.5 (internal testing, 9 December
  2026), and its obfuscation issue shows only for 1.0.4. 1.0.5 is live
  for all users since 9 December
  ([record](2026-11-play-release.md)).
