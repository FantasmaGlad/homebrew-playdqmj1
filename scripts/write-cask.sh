#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 2 ]; then
  echo "usage: write-cask.sh <tag> <directory of the disk images>" >&2
  exit 2
fi

tag=$1
directory=$2
# shellcheck source=.github/scripts/release-names.sh
source "$(dirname "$(realpath "$0")")/../.github/scripts/release-names.sh"

digest() {
  local image="$directory/playdqmj1-macos-$1.dmg"
  [ -s "$image" ] || fail "$image is absent or empty"
  sha256sum < "$image" | cut -d ' ' -f 1
}

check_names playdqmj1-macos-{aarch64,x86_64}.dmg
arm=$(digest aarch64)
intel=$(digest x86_64)
cat <<CASK
cask "playdqmj1" do
  arch arm: "aarch64", intel: "x86_64"

  version "${tag#v}"
  sha256 arm:   "$arm",
         intel: "$intel"

  url "https://github.com/FantasmaGlad/playdqmj1-client/releases/download/v#{version}/playdqmj1-macos-#{arch}.dmg"
  name "PlayDQMJ1"
  desc "Viewer for the models and music of Dragon Quest Monsters: Joker"
  homepage "https://play.dqmj1.wiki/"

  livecheck do
    skip "This tap follows the published releases by itself"
  end

  depends_on macos: :sonoma

  app "PlayDQMJ1.app"
  binary "#{appdir}/PlayDQMJ1.app/Contents/MacOS/playdqmj1"

  zap trash: "~/Library/Application Support/wiki.dqmj1.PlayDQMJ1"

  caveats <<~EOS
    No battle can be played yet.

    PlayDQMJ1 needs macOS 14.2 or later.

    It carries no Apple signature, so macOS refuses the first launch of each version.
    To allow it, open PlayDQMJ1 once and close the message, then choose Open Anyway
    in System Settings, Privacy & Security.
  EOS
end
CASK
