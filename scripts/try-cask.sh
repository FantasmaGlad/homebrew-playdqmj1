#!/usr/bin/env bash
set -euo pipefail

readonly TAP=fantasmaglad/playdqmj1
readonly CASK=$TAP/playdqmj1
readonly OLDER=0.0.1
root=$(dirname "$(realpath "$0")")/..
version=$("$root/scripts/version.sh")
app=/Applications/PlayDQMJ1.app
command=$(brew --prefix)/bin/playdqmj1
settings="$HOME/Library/Application Support/wiki.dqmj1.PlayDQMJ1"
export HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_ANALYTICS=1

fail() {
  echo "ERROR: $CASK $version: $1" >&2
  exit 1
}

allow_launch() {
  if xattr -p com.apple.quarantine "$app" > /dev/null 2>&1; then
    xattr -d -r com.apple.quarantine "$app"
  fi
}

check_installed() {
  local shown
  [ "$(brew list --cask --versions playdqmj1)" = "playdqmj1 $1" ] || fail "Homebrew lists $(brew list --cask --versions playdqmj1)"
  [ "$(plutil -extract CFBundleShortVersionString raw -o - "$app/Contents/Info.plist")" = "$version" ] || fail "$app has another version"
  shown=$("$command" --version) || fail "the command fails"
  [[ "$shown" = "playdqmj1 $version+"* ]] || fail "the command prints $shown"
  echo "$1 installed: $shown"
}

check_removed() {
  local path
  for path in "$app" "$command" "$settings" "$(brew --caskroom)/playdqmj1"; do
    [[ ! -e "$path" && ! -L "$path" ]] || fail "the removal leaves $path"
  done
}

check_removed
brew tap-new --no-git "$TAP" > /dev/null
trap 'brew untap --force "$TAP" > /dev/null' EXIT
tapped=$(brew --repository "$TAP")/Casks/playdqmj1.rb
mkdir -p "$(dirname "$tapped")"
sed -e "s/^  version \".*\"$/  version \"$OLDER\"/" -e "s|/download/v#{version}/|/download/v$version/|" "$root/Casks/playdqmj1.rb" > "$tapped"
brew install --cask "$CASK"
xattr -p com.apple.quarantine "$app" > /dev/null || fail "the cask removes the quarantine"
allow_launch
check_installed "$OLDER"

cp "$root/Casks/playdqmj1.rb" "$tapped"
brew style --cask "$CASK"
brew audit --cask --online --except=livecheck_version "$CASK"
brew upgrade --cask "$CASK"
allow_launch
check_installed "$version"

mkdir -p "$settings"
brew uninstall --cask --zap "$CASK"
check_removed
echo "$CASK $version: installed, updated and removed"
