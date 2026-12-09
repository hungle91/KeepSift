#!/usr/bin/env bash
# Runs the instrumented tests on the one connected device or emulator (docs/INSTRUMENTED_TEST.md).
# Revoking a permission kills the app, so the host sets each access state before its run.
set -euo pipefail

# Git Bash on Windows would rewrite the device paths; gradlew breaks if this is set for it too.
adb() { MSYS_NO_PATHCONV=1 command adb "$@"; }

cd "$(dirname "$0")/.."
[ -x android/gradlew ] || flutter build apk --debug
(cd android && ./gradlew -q :app:installDebug :app:installDebugAndroidTest)

pkg=com.xocami.keepsift
sdk=$(adb shell getprop ro.build.version.sdk | tr -d '\r')
if [ "$sdk" -ge 33 ]; then
  full="android.permission.READ_MEDIA_IMAGES android.permission.READ_MEDIA_VIDEO"
  photo_op=READ_MEDIA_IMAGES
else
  full=android.permission.READ_EXTERNAL_STORAGE
  photo_op=READ_EXTERNAL_STORAGE
fi
# A test that crashed while photo access was off would leave it off; a reinstall keeps the mode.
adb shell appops set --uid "$pkg" "$photo_op" allow
selected=android.permission.READ_MEDIA_VISUAL_USER_SELECTED

# am instrument exits 0 even when a test fails or the app crashes.
instrument() {
  local out
  out=$(adb shell am instrument -w "$@" "$pkg.test/androidx.test.runner.AndroidJUnitRunner" | tr -d '\r')
  echo "$out"
  grep -q '^OK (' <<< "$out"
}

echo "== API $sdk: full access (no-access and limited tests skip themselves)"
instrument

echo "== API $sdk: media location granted"
adb shell pm grant "$pkg" android.permission.ACCESS_MEDIA_LOCATION
instrument -e location granted -e class "$pkg.core.CompressLocationTest"
adb shell pm revoke "$pkg" android.permission.ACCESS_MEDIA_LOCATION

echo "== API $sdk: no photo access"
for p in $full; do adb shell pm revoke "$pkg" "$p"; done
[ "$sdk" -ge 34 ] && adb shell pm revoke "$pkg" "$selected"
instrument -e access denied -e class "$pkg.core.NoAccessTest"

if [ "$sdk" -ge 34 ]; then
  echo "== API $sdk: limited access, nothing selected"
  adb shell pm grant "$pkg" "$selected"
  instrument -e access limited -e class "$pkg.core.LimitedAccessTest"
fi
