# Release Shrinking (Beacon 1.0.5) Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Ship Beacon 1.0.5 with code and resource shrinking (R8) on in the release build, so Play gets a mapping file and the download is smaller, with no change to what Beacon does.

**Architecture:** Only the release build type changes: `isMinifyEnabled`, `isShrinkResources` and the standard optimised rules, plus a new `app/proguard-rules.pro` holding Beacon's own keep rules (one, for the widget's tap handler). Everything is checked on the release build itself, because unit tests run on the unshrunk debug build.

**Tech Stack:** AGP 9.5.1 (built-in Kotlin), R8, Jetpack Compose, Glance 1.2.0, DataStore; `apkanalyzer` from the SDK's cmdline-tools; the `beacon-api36` emulator (Android 16).

**Spec:** [`docs/specs/2026-12-02-release-shrinking-design.md`](../specs/2026-12-02-release-shrinking-design.md)

## Global Constraints

- minSdk 29, compileSdk 37, targetSdk 36 stay as they are (`CLAUDE.md`).
- No change to what Beacon does, says or shows (spec section 2, non-goal).
- Version 1.0.5, `versionCode` 6 (spec section 4.5).
- Every rule in `app/proguard-rules.pro` has a comment saying why it is there (spec section 4.2).
- The upload key's properties stay in `~/.gradle/gradle.properties`; never print the key's passwords.
- Work on `feature/release-1-0-5-shrinking`; never commit to `main`. Push with gh's login, as `CLAUDE.md` shows.
- Docs with every change: `README.md`, `CHANGELOG.md` `[Unreleased]`, affected specs and records (`CLAUDE.md`).
- Results read "Tested on <device>, Android <version>" or "Not tested"; "should work" counts as not tested.
- Nothing goes to Play until 1.0.4 is live in production, and each Play step (internal, closed, production) needs the owner's yes in chat; release notes go to the owner before they are typed.

## Review Focus

1. **The widget tap in the shrunk build:** a tap must still pause and resume alerts (Glance creates `TogglePauseAction` by name). Pinned in Task 1 (dex check) and Task 3 (check 3).
2. **Settings saved by 1.0.4 must survive the update to 1.0.5:** settings are stored by enum `name` strings (`SettingsRepository.kt`), and a shrunk build must read them back. Pinned in Task 3 (check 10).
3. **The message listener after an update:** an SMS must still flash with the screen off once 1.0.5 replaces 1.0.4. Pinned in Task 3 (check 4, run after the update).
4. **Resource shrinking removing something only XML or the system uses:** the launcher icon, the widget's preview and layout, the splash. Pinned in Task 3 (checks 1 and 3).
5. **The Autostart row on a Xiaomi:** the hidden-method read must still work in the shrunk build. The emulator only shows "not a Xiaomi"; pinned in Task 5 (real phone), if the owner's phone is a Xiaomi.

---

### Task 1: Shrinking on, with the widget's keep rule

**Files:**
- Modify: `app/build.gradle.kts` (release build type, lines 71-80)
- Create: `app/proguard-rules.pro`
- Record (scratch, not committed): the 1.0.4 sizes

**Interfaces:**
- Produces: `app/build/outputs/apk/release/app-release.apk` and `app/build/outputs/mapping/release/{mapping.txt,usage.txt}` from `./gradlew :app:assembleRelease`, used by Tasks 2 to 4.

- [ ] **Step 1: Record the 1.0.4 baseline before changing anything.** The AAB in `app/build/outputs/bundle/release/app-release.aab` is 1.0.4's (8,848,923 bytes, 15 November). Copy it to the scratchpad, then build `./gradlew :app:assembleRelease` on the unchanged code and note `app-release.apk`'s size.

- [ ] **Step 2: Turn shrinking on without any Beacon rule (the failing check).** In the release build type set `isMinifyEnabled = true`, `isShrinkResources = true` and `proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")`, with `app/proguard-rules.pro` containing only its header comment. Build `./gradlew :app:assembleRelease`.

- [ ] **Step 3: Check the tap handler's constructor.**

Run: `~/Library/Android/sdk/cmdline-tools/latest/bin/apkanalyzer dex packages --defined-only app/build/outputs/apk/release/app-release.apk | grep TogglePauseAction`
Expected (the risk is real): `dev.beacon.widget.TogglePauseAction` appears without a `<init>()` method line, or `grep -n "TogglePauseAction" app/build/outputs/mapping/release/usage.txt` lists `<init>()` as removed.
If the constructor is still there, the rule is still added (spec section 4.2): record `Ruling: Glance's rule kept the constructor in this build; the explicit rule stays as protection against a later R8 or Glance change`.

- [ ] **Step 4: Add the keep rule** to `app/proguard-rules.pro`:

```
-keep class dev.beacon.widget.TogglePauseAction { <init>(); }
```

with a comment above it naming why (Glance's `actionRunCallback` creates it by class name; Glance 1.2.0's own rule names no constructor; R8 full mode drops it). Replace the release block's old comment (shrinking off because of the Autostart reflection) with why shrinking is on and why Autostart needs no rule (it reflects on Android's own `AppOpsManager`, which R8 never renames).

- [ ] **Step 5: Rebuild and check again.**

Run: `./gradlew :app:assembleRelease` and the Step 3 `apkanalyzer` command.
Expected: `TogglePauseAction` listed with its `<init>()`; `grep -c "TogglePauseAction" app/build/outputs/mapping/release/usage.txt` prints `0`.

- [ ] **Step 6: Commit** `app/build.gradle.kts` and `app/proguard-rules.pro` ("Release build: shrinking on, keep the widget's tap handler").

### Task 2: Version 1.0.5, bundle and size

**Files:**
- Modify: `app/build.gradle.kts` (`versionCode = 6`, `versionName = "1.0.5"`)

**Interfaces:**
- Consumes: Task 1's release build setup.
- Produces: `app/build/outputs/bundle/release/app-release.aab` (1.0.5, versionCode 6) for Task 5, and the size figures for Task 4's record.

- [ ] **Step 1: Set the version** to `versionCode = 6`, `versionName = "1.0.5"`.

- [ ] **Step 2: Run the unit tests and lint.**

Run: `./gradlew :app:testDebugUnitTest :app:lintDebug`
Expected: BUILD SUCCESSFUL; the version line tests (`AlertSettingsScreenTest.versionLineIsLastAndShowsTheBuiltVersion` and its neighbours) pass with "1.0.5".

- [ ] **Step 3: Build the bundle and check its mapping file.**

Run: `./gradlew :app:bundleRelease && unzip -l app/build/outputs/bundle/release/app-release.aab | grep -E "proguard.map|obfuscation"`
Expected: a line for `BUNDLE-METADATA/com.android.tools.build.obfuscation/proguard.map`.

- [ ] **Step 4: Measure.** Note the 1.0.5 AAB and `app-release.apk` sizes next to Task 1 Step 1's 1.0.4 figures. (No `bundletool` on this Mac, so the APK stands in for the download; say so in the record.)

- [ ] **Step 5: Commit** `app/build.gradle.kts` ("Version 1.0.5 (versionCode 6)").

### Task 3: The shrunk release build on the emulator

**Files:**
- Create: `docs/checks/2026-12-release-shrinking.md`

**Interfaces:**
- Consumes: the 1.0.4 baseline APK (Task 1 Step 1) and the 1.0.5 `app-release.apk` (Task 2).

- [ ] **Step 1: Start `beacon-api36`, uninstall any debug build** (its key differs), and install the 1.0.4 baseline release APK.

- [ ] **Step 2: Set non-default settings on 1.0.4** through the app's own screens: a colour other than yellow, Fast speed, 5 minutes, the widget choice "Turn OFF until I tap again". Note them.

- [ ] **Step 3: Install the 1.0.5 release APK over it** (`adb install -r`; same upload key).

- [ ] **Step 4: Run the checks, each recorded as "Tested on emulator beacon-api36, Android 16" or "Not tested":**
  1. It opens on Home; the launcher icon and splash show.
  2. The test alert runs and ends by itself after 3 seconds.
  3. The widget can be placed (its preview shows) and a tap does what the saved choice says; set "Pause for 1 hour", then a tap pauses with a resume alarm (`adb shell dumpsys alarm | grep dev.beacon`) and a second tap turns alerts ON.
  4. With setup finished and the screen off, `adb emu sms send 5551234 "Shrink check"` wakes the screen to the alert.
  5. `logcat -s Beacon:D` shows no decision log lines.
  6. The Visual alerts switch turns alerts OFF and ON, and Home follows.
  7. The widget's "Turn OFF until I tap again" choice: a tap shows PAUSED with no time.
  8. Alert settings ends with "Beacon version 1.0.5".
  9. Home's Autostart row is absent or reads as not a Xiaomi, as on 1.0.4.
  10. The settings from Step 2 are still set after the update.

Expected: all ten pass. A failure is a missing keep rule until shown otherwise: use superpowers:systematic-debugging, add the rule with its reason to `proguard-rules.pro`, rebuild and rerun all ten.

- [ ] **Step 5: Write `docs/checks/2026-12-release-shrinking.md`** in the style of `2026-11-play-release.md`: build, install, the ten results, the bundle's mapping file, and the sizes. Commit it.

### Task 4: Docs and the PR

**Files:**
- Modify: `README.md`, `CHANGELOG.md`, `docs/store/release-checklist.md` (section 4: shrinking is on; keep rules go in `proguard-rules.pro`), `docs/store/play-console-answers.md` (proposed release notes for 1.0.5, marked as awaiting the owner), `docs/specs/2026-12-02-release-shrinking-design.md` (status line)

- [ ] **Step 1: Update the docs.** README: a short "Version 1.0.5" section (shrinking on, the sizes, Play not yet). CHANGELOG `[Unreleased]`: Changed (release build shrunk, version 1.0.5) and Added (the rules file, the check record). Proposed release notes, plain and short, for the owner to approve, saying the download is smaller and nothing else changes.

- [ ] **Step 2: Run the whole build once more.**

Run: `./gradlew :app:testDebugUnitTest :app:lintDebug :app:bundleRelease`
Expected: BUILD SUCCESSFUL.

- [ ] **Step 3: Commit, push and open the PR** with the full PR draft (Title, Context/Why, Summary of Changes, Test Steps, Doc Impact) naming any ruling from Task 1 Step 3 or extra keep rule from Task 3. Merge it (merges to `main` are authorised); nothing goes to Play.

### Task 5: Phone and Play (only after 1.0.4 is live, each step with the owner's yes)

- [ ] **Step 1: Confirm 1.0.4 is live** (Publishing overview shows nothing in review, Production shows 5 (1.0.4) available).
- [ ] **Step 2: The real phone.** Ask the owner which phone; confirm with `adb shell getprop ro.product.model` and `ro.build.version.release`. Install the 1.0.5 release APK (the Play copy of 1.0.4 uses Play's signing key, so uninstall it first, or test 1.0.5 from internal testing in Step 3 instead). Rerun Task 3's checks 1 to 4, 6 and 8, plus the camera light during check 4; if it is a Xiaomi, check the Autostart row against the phone's own setting. Record as "Tested on <model>, Android <version>".
- [ ] **Step 3: Play, each with the owner's yes:** upload the 1.0.5 AAB to internal testing with the approved notes; then the closed test; then production. At the upload, record whether Play still shows the deobfuscation warning (expected: gone; the native-symbols warning stays).
- [ ] **Step 4: Record** each step in `docs/checks/2026-11-play-release.md` (or the new record) and `docs/store/release-checklist.md`, with a PR as usual.
