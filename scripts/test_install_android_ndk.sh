#!/usr/bin/env bash
set -euo pipefail
script="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/install_android_ndk.sh"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
export FLUTTER_ROOT="$tmp/flutter" ANDROID_HOME="$tmp/sdk" ANDROID_SDK_ROOT="$tmp/sdk"
export MOCK_STATE="$tmp/calls" MOCK_SLEEP="$tmp/delays"
version=28.2.13676358
ndk="$ANDROID_HOME/ndk/$version"
extension="$FLUTTER_ROOT/packages/flutter_tools/gradle/src/main/kotlin/FlutterExtension.kt"
mkdir -p "$(dirname "$extension")" "$ANDROID_HOME/cmdline-tools/latest/bin" "$tmp/bin" "$ANDROID_HOME/ndk/other"
printf '    val ndkVersion: String = "%s"\n' "$version" > "$extension"
cat > "$tmp/bin/sleep" <<'MOCK'
#!/usr/bin/env bash
printf '%s\n' "$1" >> "$MOCK_SLEEP"
MOCK
cat > "$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager" <<'MOCK'
#!/usr/bin/env bash
set -eu
[[ "$1" == "--sdk_root=$ANDROID_HOME" && "$2" == 'ndk;28.2.13676358' ]]
ndk="$ANDROID_HOME/ndk/28.2.13676358"
[[ ! -e "$ndk" ]]
echo call >> "$MOCK_STATE"
mkdir -p "$ndk"
case "$MOCK_MODE" in
  retry) if [[ $(wc -l < "$MOCK_STATE") == 1 ]]; then echo 'Error on ZipFile unknown archive'; exit 1; fi ;;
  persistent) echo 'Error on ZipFile unknown archive'; exit 1 ;;
  permanent) echo 'License not accepted'; exit 1 ;;
  incomplete) exit 0 ;;
esac
printf 'Pkg.Revision = 28.2.13676358\n' > "$ndk/source.properties"
touch "$ndk/ndk-build"
chmod +x "$ndk/ndk-build"
MOCK
chmod +x "$tmp/bin/sleep" "$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager"
export PATH="$tmp/bin:$PATH"
export MOCK_MODE=retry
bash "$script"
[[ $(wc -l < "$MOCK_STATE") == 2 && $(cat "$MOCK_SLEEP") == 30 ]]
# An installed SDK is reused without calling sdkmanager.
bash "$script"
[[ $(wc -l < "$MOCK_STATE") == 2 ]]
for mode in persistent permanent incomplete; do
  rm -rf "$ndk"
  : > "$MOCK_STATE"; : > "$MOCK_SLEEP"
  export MOCK_MODE="$mode"
  if bash "$script"; then echo "Unexpected success: $mode" >&2; exit 1; fi
  if [[ "$mode" == persistent ]]; then
    [[ $(wc -l < "$MOCK_STATE") == 3 && $(cat "$MOCK_SLEEP") == $'30\n60' ]]
  else
    [[ $(wc -l < "$MOCK_STATE") == 1 && ! -s "$MOCK_SLEEP" ]]
  fi
  [[ -d "$ANDROID_HOME/ndk/other" ]]
done
echo 'Android NDK installer regression tests passed.'
