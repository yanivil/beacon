# Release shrinking design: Beacon 1.0.5

| | |
|---|---|
| Status | Approved by the owner in chat, 2 December 2026 ("Approve design"). Built and checked on the emulator the same day, with three more rules than this design named (WorkManager's database and input mergers, and the widget's class name; [record](../checks/2026-12-release-shrinking.md)). 1.0.4 went live on 8 December 2026, and Play then flagged its obfuscation at 0% ("DEX code optimization is below our threshold", fix by February 2027), which this change fixes. On 9 December, with the owner's yes, 1.0.5 went to internal testing (Play no longer warned about a deobfuscation file) and to production review, 100% in all countries. The owner chose to skip the by-hand phone check and rely on the emulator checks and users' feedback, so a real phone is "Not tested" ([record](../checks/2026-11-play-release.md)). 1.0.5 went live at 100% the same day, and Play's obfuscation issue now shows only for 1.0.4. |
| Plan | [`docs/plans/2026-12-02-release-shrinking.md`](../plans/2026-12-02-release-shrinking.md) |
| Date | 2 December 2026 |
| Builds on | The Play release ([`2026-11-11-play-release-design.md`](2026-11-11-play-release-design.md)); 1.0.4 (versionCode 5) is in Google's production review |

A small change, so this is the short design: what the owner and Claude
covered in chat, written down.

## 1. Why

Every bundle uploaded so far drew the same two Play warnings. The owner
asked whether they can be fixed (1 December 2026).

- **"There is no deobfuscation file associated with this App Bundle."**
  Shrinking (R8) has been off since 1.0.0, so there is no mapping file.
  Turning shrinking on makes the Android build put the mapping file into
  the bundle, and the warning goes. It also makes the download smaller
  (the 1.0.4 bundle is 8.8 MB), which helps on older, fuller phones.
- **"This App Bundle contains native code, and you've not uploaded debug
  symbols."** The only native code is two small libraries inside Google's
  AndroidX packages, `libandroidx.graphics.path.so` (Compose) and
  `libdatastore_shared_counter.so` (DataStore), both shipped already
  stripped. There are no symbols to upload. The owner accepted leaving
  this warning.

The owner chose to do it in 1.0.5, uploaded only once 1.0.4 is live on
Google Play (2 December 2026: "Please do it after 1.0.4 is live", then
"you can start with the plan now").

## 2. Goals, non-goals, anti-goals

- **Goal:** the 1.0.5 release bundle is shrunk, carries its mapping file,
  and Play shows no deobfuscation warning for it.
- **Goal:** the download gets smaller; the size before and after is
  recorded.
- **Non-goal:** the native debug symbols warning (section 1).
- **Non-goal:** any change to what Beacon does, says or shows.
- **Anti-goal:** anything that works in the debug build but breaks only
  in the shrunk release build: the widget tap, the Autostart row, alerts,
  the camera light, the settings. Shrinking changes only the release
  build, and unit tests run on the debug build, so the checks in
  section 5 run on the release build itself.

## 3. Approaches

| Approach | Trade-off | Chosen |
|---|---|---|
| **Code and resource shrinking on, Android's standard optimised rules, plus Beacon's own rules file for what Google's rules miss** | The smallest download and the warning gone; needs a full check of the release build | **Yes** |
| Code shrinking only, resources not shrunk | Saves less and protects nothing extra | No |
| Leave shrinking off | No risk, but the warning stays and the download stays at 8.8 MB | No (the owner asked to fix it) |

## 4. Design

1. `app/build.gradle.kts`, release build type: `isMinifyEnabled = true`,
   `isShrinkResources = true`, and
   `proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")`.
   The comment that said shrinking stays off because of the Autostart
   reflection is replaced with why it is now on.
2. A new `app/proguard-rules.pro`, with a comment on each rule saying why
   it is there:
   - Keep `dev.beacon.widget.TogglePauseAction` and its no-argument
     constructor. Glance creates the widget's tap handler by its class
     name (`actionRunCallback<TogglePauseAction>()`). Glance 1.2.0's own
     rule is only `-keep public class * extends ActionCallback`, and R8's
     default full mode doesn't keep a constructor that rule doesn't name,
     so the tap could do nothing in the shrunk build.
3. No rule is needed for the Autostart read: `Autostart.kt` calls
   `checkOpNoThrow` on Android's own `AppOpsManager` by reflection, and R8
   never renames Android's classes, only Beacon's. A failed read already
   returns null, shown as "unknown", never a crash.
4. Nothing else in Beacon is created by name: `MainViewModel` uses an
   explicit factory, and the manifest's activities, services and receivers
   are kept by the build's own rules.
5. Version 1.0.5, `versionCode` 6. Its release notes go to the owner for
   approval before they are typed into Play.

## 5. Checks

- **The bundle:** it contains the mapping file
  (`BUNDLE-METADATA/com.android.tools.build.obfuscation/proguard.map`), and
  the mapping shows `dev.beacon.widget.TogglePauseAction` kept under its
  own name with its constructor.
- **The size:** the 1.0.4 and 1.0.5 bundles side by side, and the APK a
  phone would download (from `bundletool`, if it is available, otherwise
  the release APK).
- **The release build on the emulator** (`beacon-api36`, Android 16):
  1.0.0's five release checks in
  [`2026-11-play-release.md`](../checks/2026-11-play-release.md) (opens on
  Home, test alert, widget tap pause and back on, an SMS flashes with the
  screen off, no decision log), plus the Visual alerts switch, the
  widget's "Turn OFF until I tap again" choice, the version line reading
  "Beacon version 1.0.5", and the Autostart row ("not a Xiaomi" on the
  emulator).
- **On a real phone,** after the emulator and before the closed test: the
  owner names the phone. The Redmi 15C 5G used so far is no longer
  available (owner, 2 December 2026), so the report names the new phone.
  If it is a Xiaomi, it also checks the Autostart row against the phone's
  own setting.
- **Play:** each step (internal testing, the closed test, production)
  only with the owner's yes, once 1.0.4 is live; the record notes whether
  the deobfuscation warning is gone.

## 6. Left to the builder

- Any other keep rule a release-build check shows is needed: add it to
  `proguard-rules.pro` with its reason, and say so in the PR draft.
- The exact size figures and how they are measured.
