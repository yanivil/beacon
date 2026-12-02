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
