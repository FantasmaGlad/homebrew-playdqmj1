#!/usr/bin/env bash
set -euo pipefail

scripts=$(dirname "$(realpath "$0")")
work=$(mktemp -d)
trap 'rm -rf "${work:?}"' EXIT
failures=0

check() {
  local name=$1
  shift
  if "$@"; then
    echo "OK $name"
  else
    echo "ERROR $name: $output"
    failures=$((failures + 1))
  fi
}

run() {
  output=$("$scripts/write-cask.sh" "$1" "$work" 2>&1) && status=0 || status=$?
}

refused() {
  [ "$status" = 1 ] && [[ "$output" == *"$1"* ]]
}

holds() {
  [ "$status" = 0 ] && grep -qxF -- "$1" <<< "$output"
}

echo arm > "$work/playdqmj1-macos-aarch64.dmg"
echo intel > "$work/playdqmj1-macos-x86_64.dmg"
run v1.20.3
check "the version" holds '  version "1.20.3"'
check "the checksum for ARM64" holds "  sha256 arm:   \"$(echo arm | sha256sum | cut -d ' ' -f 1)\","
check "the checksum for x86_64" holds "         intel: \"$(echo intel | sha256sum | cut -d ' ' -f 1)\""
check "the names of the architectures" holds '  arch arm: "aarch64", intel: "x86_64"'
check "the address of the image" holds \
  '  url "https://github.com/FantasmaGlad/playdqmj1-client/releases/download/v#{version}/playdqmj1-macos-#{arch}.dmg"'
check "the application" holds '  app "PlayDQMJ1.app"'
check "the command" holds '  binary "#{appdir}/PlayDQMJ1.app/Contents/MacOS/playdqmj1"'
check "the oldest macOS" holds '  depends_on macos: :sonoma'
check "the settings that zap removes" holds '  zap trash: "~/Library/Application Support/wiki.dqmj1.PlayDQMJ1"'
check "the versions are followed by the robot alone" holds '    skip "This tap follows the published releases by itself"'
check "the quarantine stays" test -z "$(grep -iE 'xattr|quarantine|postflight|preflight' <<< "$output")"
for tag in 1.2.3 v1.2 'v1.2.3"' v1.2.3-rc.1; do
  run "$tag"
  check "the tag $tag is refused" refused "not a tag vX.Y.Z"
done
: > "$work/playdqmj1-macos-x86_64.dmg"
run v1.2.3
check "an empty image is refused" refused "playdqmj1-macos-x86_64.dmg is absent or empty"
rm "$work/playdqmj1-macos-aarch64.dmg"
run v1.2.3
check "an absent image is refused" refused "playdqmj1-macos-aarch64.dmg is absent or empty"
[ "$failures" -eq 0 ]
