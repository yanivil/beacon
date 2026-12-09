# Google Play: the steps after internal testing

Beacon 1.0.0 starts on Play's internal testing track
([spec](../specs/2026-11-11-play-release-design.md), section 10). Because
the developer account is a new personal account, Google lets it publish to
everyone only after a closed test. These are the steps from there, in
order. Each one is done on a `feature/` or `fix/` branch with a PR, like
any other change, and recorded in `docs/checks/`.

## 1. Closed test: at least 12 testers for 14 days in a row

Before the closed test, which Google reviews:

- **Done in 1.0.1 (versionCode 2), 12 November 2026: a privacy policy
  link inside the app.** Play's User Data policy asks for the policy both
  in Play Console and within the app itself. The owner approved the design
  and chose to add it before submitting for Google's review. A "Privacy"
  section at the end of Alert settings has a "Read the privacy policy"
  button (64 dp, full width, its text in `strings.xml`) that opens
  `https://github.com/yanivil/beacon/blob/main/PRIVACY.md` with a browsable
  `ACTION_VIEW`, so Beacon needs no internet permission. (Found by the
  final review of the Play release branch, I1.)
- **Done, 12 November 2026: a contact that needs no GitHub account** in
  `PRIVACY.md`: the public contact email from the store listing.
- **Done, 14 November 2026, with the owner's yes:** Google approved the
  first review on 12 November. 1.0.2 (versionCode 3) is on internal
  testing, and the store listing update went to Google's review: the
  feature graphic (`feature-1024x500.jpg`, "See when messages arrive"),
  screenshot 5 (`05-widget.jpg`, on a black background) and the full
  description from [`listing.md`](listing.md) ("color", US spelling).
  Record: [`2026-11-play-release.md`](../checks/2026-11-play-release.md).
- **Done, 14 November 2026:** 1.0.2 from Play on the test phone. The
  Privacy button opened the policy in Chrome, named by Beacon, and a
  message flashed with the phone locked (record checks 16 to 19).
- **Done, 14 November 2026:** Google approved the listing update at
  10:34, so the store shows the new feature graphic, screenshot 5 and the
  full description.
- **Started, 14 November 2026, with the owner's yes:** the closed test,
  with the owner's first 4 testers, sent to Google's review at 17:13 so
  the review runs while the owner finds more. **Google approved it at
  17:23.** By about 18:00 the "Beacon testers" list had 11 people; at
  18:07 none had opted in yet. The 14 days count only while at least 12
  are opted in. Record: [`2026-11-play-release.md`](../checks/2026-11-play-release.md).
- **Done, 14 November 2026, with the owner's yes: 1.0.3 (versionCode 4)
  on internal testing at 18:06**, the Visual alerts switch and the widget
  choice testers asked for, checked on the emulator
  ([record](../checks/2026-11-alerts-off-until-on.md)). **Sent to the
  closed test at 18:10**, with the owner's yes; Google reviews it, and an
  update doesn't restart the testers' 14 days. **The new full description**
  from [`listing.md`](listing.md) followed at 18:19, with the owner's yes;
  Play restarted the review so both are reviewed together (the owner chose
  that). **Google approved both at 18:26.** On 15 November the owner saw
  1.0.3 from Play on the test phone, the list had 15 addresses and 2
  testers had opted in.
- **Done, 15 November 2026, with the owner's yes: 1.0.4 (versionCode 5)
  on internal testing at 11:48**, which ends Alert settings with a line
  naming Beacon's version (notes in
  [`play-console-answers.md`](play-console-answers.md) section 5). **Sent
  to the closed test at 11:51**, with the owner's yes, and **Google
  approved it at 12:05**; a new version doesn't restart the testers'
  14 days. At 12:26, 4 testers had opted in.
- **Done, 15 November 2026, at the owner's request:** internal testing
  now uses its own list, "Beacon internal testers" (two addresses), and
  "Beacon testers" is on the closed test only. Play still showed 4
  opted in at 15:31.
- **Done, 16 November 2026: at least 12 testers opted in.** The owner
  added 5 more addresses on 15 November (20 on the list). Play showed 5
  opted in at 17:34, 10 at 22:00, 11 at 23:17 and still 11 at 08:35 on
  16 November; by 10:00 it marked the 12-tester requirement as done.
  The 14 days are running, so they end on 30 November at the earliest.
  Play showed no day count that day. Keep at least 12 opted in until
  then.
- **17 November 2026: Play shows the day count.** At 22:56 the
  dashboard said "12 testers have currently been opted in for
  1 day". The owner added 3 more addresses on 16 November (23 on the
  list). Play doesn't say whether more than 12 are opted in, so the
  newest testers should opt in too, to keep a margin above 12.
- **20 November 2026: 4 days counted.** At 19:07 the dashboard said
  "12 testers have currently been opted in for 4 days
  continuously". The owner added 2 more addresses that day (25 on
  the list). On track for 30 November at the earliest.
- **Done, 30 November 2026: the 14 days.** At 14:36 the dashboard
  showed all three requirements done, including "Run your closed
  test with at least 12 testers, for at least 14 days", and "Apply
  for production" was active.

- In Play Console: Test and release → Testing → Closed testing. Play
  already has a track, "Closed testing - Alpha"; Beacon uses it
  (14 November 2026) rather than a second one.
- Add at least 12 testers, as an email list or a Google Group. They must
  opt in through the track's link and **stay opted in for 14 days in a
  row**. If the count drops below 12, the 14 days start again. Testers
  on the internal test don't count, and Google says someone who joins
  the internal test can't be on the closed test until they leave the
  internal one. So the internal track has its own list, and testers
  get only the closed test's links: they join on
  Android at `https://play.google.com/store/apps/details?id=dev.beacon`
  or on the web at `https://play.google.com/apps/testing/dev.beacon`, once
  Google has approved the track. New testers go into the "Beacon
  testers" list in Play Console, never into the repository.
- Promote the release that passed internal testing to the track, or upload
  a newer one with a higher `versionCode`.
- Closed testing is reviewed by Google before testers can install it.
- Ask the testers to use Beacon and to send feedback. Google's production
  application asks about the test, so keep notes: how many testers, what
  they reported, and what changed.
- **Record:** the start date, the tester count each few days, and the end
  date.

## 2. Apply for production access

- **Done, 30 November 2026, 14:45: applied.** Claude drafted the
  answers and the owner typed them in and sent the form. The answers
  are in [`play-console-answers.md`](play-console-answers.md),
  section 7. Google's decision is next; it usually takes 7 days or
  less and comes by email to the account owner. Keep the closed test
  running until then: Google can ask for more testing if fewer than
  12 testers stay opted in.
- **Done, 1 December 2026: Google granted production access.** The
  dashboard showed it at 19:18, a day after applying.
- When the dashboard shows the requirement as met, choose "Apply for
  production" on the Play Console dashboard and answer its questions about
  the test and the app.
- Google reviews the application, often within about a week.
- **Record:** the date applied, the answers given, and Google's decision.

## 3. The production release

- **Started, 1 December 2026, with the owner's yes: sent for review
  at 19:21.** Countries: all 177 and "Rest of World", the owner's
  choice. Release: 5 (1.0.4) from the app bundle library, with no
  release notes. Rollout: full; the form offered no rollout
  percentage for the first production release, so there was no
  staged start. Managed publishing is off, so Beacon goes live by
  itself once Google approves it. Then: the store link in
  `README.md`, a check of the store page and an install from it, and
  watching Android vitals. The answers are in
  [`play-console-answers.md`](play-console-answers.md), section 8.
- **Done, 8 December 2026: Beacon is live** in 178 countries and
  regions: https://play.google.com/store/apps/details?id=dev.beacon. Seen on 9 December, with 24 installs. The store
  link is in `README.md`. Play then flagged "DEX code optimization
  is below our threshold" (obfuscation 0%, fix by February 2027);
  1.0.5, with shrinking on, is the fix. Still to do: an install from
  the store page on a phone, and watching Android vitals.
- **Done, 9 December 2026, with the owner's yes: 1.0.5 (versionCode 6)**
  on internal testing at 11:59, where Play no longer warned about a
  deobfuscation file, and **sent to production review at 12:06**,
  100% in all countries (the owner chose that over a 20% start).
  Not checked on a real phone first, the owner's choice. Watch
  Android vitals and users' feedback once it is live.
- **Done, 9 December 2026: 1.0.5 is live** at 100%, replacing 1.0.4.
  Play's obfuscation issue now shows only for 1.0.4. For 1.0.5 Play
  lists two edge-to-edge suggestions with no deadline; both point at
  the AndroidX Activity library's own code, so no action was taken.
  Still to do: an install from the store page on a phone, and
  watching Android vitals and users' feedback.
- Countries: decide which ones (all, or a few to start).
- Release: promote the tested release to production, or upload a newer one.
  Use a staged rollout (for example 20% first) and watch Play Console's
  pre-launch report and Android vitals before going to 100%.
- Update `README.md`'s "Google Play" section with the store link.
- **Record:** the date, the countries, the rollout steps.

## 4. Every later version

1. Raise `versionCode` (and `versionName`) in `app/build.gradle.kts`.
2. Move `[Unreleased]` in `CHANGELOG.md` into a section for the new
   version, with its date.
3. Write short release notes in `docs/store/listing.md`.
4. Build with `./gradlew :app:bundleRelease`: the upload key's properties
   must be in `~/.gradle/gradle.properties` (see `README.md`, "Release
   builds for Google Play").
5. Test the release build (see
   [`docs/checks/2026-11-play-release.md`](../checks/2026-11-play-release.md)
   for the smoke test), upload it to a testing track first, then promote it.
   Since 1.0.5 the release build is shrunk (R8): run the checks in
   [`docs/checks/2026-12-release-shrinking.md`](../checks/2026-12-release-shrinking.md)
   on the release build itself, including an install over the previous
   version, and look in `app/build/outputs/mapping/release/usage.txt` for
   any class created by name whose constructor was removed. A new keep
   rule goes in `app/proguard-rules.pro` with its reason.
6. If the app ever gains a network feature, ads or analytics, update
   [`PRIVACY.md`](../../PRIVACY.md), the Data safety form and
   [`docs/store/play-console-answers.md`](play-console-answers.md) before
   that release.
