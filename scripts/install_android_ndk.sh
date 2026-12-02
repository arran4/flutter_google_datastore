#!/usr/bin/env bash
set -euo pipefail

# Match android/app/build.gradle.kts, which uses flutter.ndkVersion.
flutter_root="${FLUTTER_ROOT:-$(dirname "$(dirname "$(readlink -f "$(command -v flutter)")")")}"
sdk_root="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-}}"
: "${sdk_root:?Android SDK root not configured}"
extension="$flutter_root/packages/flutter_tools/gradle/src/main/kotlin/FlutterExtension.kt"
ndk_version="$(sed -nE 's/^[[:space:]]*val ndkVersion: String = "([0-9]+\.[0-9]+\.[0-9]+)"[[:space:]]*$/\1/p' "$extension")"
if [[ ! "$ndk_version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "Cannot determine Flutter's required Android NDK version" >&2
  exit 1
fi
sdkmanager="$sdk_root/cmdline-tools/latest/bin/sdkmanager"
ndk_dir="$sdk_root/ndk/$ndk_version"
installed() {
  [[ -f "$ndk_dir/source.properties" && -x "$ndk_dir/ndk-build" ]] &&
    grep -Eq "^Pkg\\.Revision[[:space:]]*=[[:space:]]*${ndk_version//./\\.}[[:space:]]*$" "$ndk_dir/source.properties"
}
if installed; then
  echo "Android NDK $ndk_version is already installed"
  exit 0
fi
log="$(mktemp)"
trap 'rm -f "$log"' EXIT
for attempt in 1 2 3; do
  # Only remove the exact requested incomplete installation, never other NDKs.
  if [[ -e "$ndk_dir" ]] && ! installed; then
    rm -rf -- "$ndk_dir"
  fi
  if "$sdkmanager" --sdk_root="$sdk_root" "ndk;$ndk_version" 2>&1 | tee "$log" && installed; then
    exit 0
  fi
  if (( attempt == 3 )) || ! grep -Eiq 'Error on ZipFile unknown archive|not a ZIP archive|unexpected end of (file|stream)|Too Many Requests|HTTP[^0-9]* (429|502|503|504)|Connection reset|timed out|Read timed out' "$log"; then
    echo "Android NDK $ndk_version installation failed (attempt $attempt/3)" >&2
    exit 1
  fi
  delay=$((30 * attempt))
  echo "::warning::Transient Android NDK installation failure (attempt $attempt/3); retrying in ${delay}s."
  sleep "$delay"
done
