# Beacon's own shrinking (R8) rules for the release build.
#
# The release build shrinks and obfuscates with Android's standard
# optimised rules (proguard-android-optimize.txt) plus the rules each
# library ships. This file holds only what those rules miss: code that is
# reached by name, which R8 can't see being used. Every rule says why it
# is here; add a rule only when a release-build check shows it is needed.

# The widget's tap handler. Glance's actionRunCallback<TogglePauseAction>()
# stores the class name and later creates the handler by reflection with
# its no-argument constructor. Glance 1.2.0's own rule keeps the class
# (-keep public class * extends ActionCallback) but names no constructor,
# and R8's default full mode then removes it: a release build without this
# rule listed TogglePauseAction.<init>() in usage.txt, so a widget tap
# would do nothing.
-keep class dev.beacon.widget.TogglePauseAction { <init>(); }

# The widget's class name. Glance saves it on the phone, next to the
# widget's receiver, and BeaconWidget().updateAll() finds the placed
# widgets by that saved name. Without this rule R8 merged BeaconWidget
# into a class named "o2", so after an update from 1.0.4 (which saved
# "dev.beacon.widget.BeaconWidget") the widget would only redraw once
# Android sent it an update and Glance saved the new name. Where that
# broadcast doesn't arrive (HyperOS can hold back an app without
# Autostart), the widget would keep showing ON while alerts are paused.
# R8 may pick a new name in every release, so the name stays fixed.
-keepnames class dev.beacon.widget.BeaconWidget

# WorkManager's database. Glance 1.2.0 brings in WorkManager 2.7.1 and
# Room 2.2.5, and Room creates the database (WorkDatabase_Impl) by class
# name with its no-argument constructor. Their rules keep the class but
# not that constructor, so R8 removed it: the first 1.0.5 build crashed at
# start-up with "Failed to create an instance of
# androidx.work.impl.WorkDatabase" (emulator, 2 December 2026).
-keep class * extends androidx.room.RoomDatabase { <init>(); }

# WorkManager's input mergers. WorkManager stores the merger's class name
# with each job (OverwritingInputMerger by default) and creates it by that
# name before a job runs, for example when Glance redraws the widget. The
# same build listed their no-argument constructors as removed in
# usage.txt, so those jobs would fail.
-keep class * extends androidx.work.InputMerger { <init>(); }
