cask "playdqmj1" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.1"
  sha256 arm:   "fb32bae722eea1c2b2831c8fe9cbb6b8662758cd0492383db5cfd5c7a3f5808f",
         intel: "62bfc8b7bc0b1f1a6c4975098a196382f26d361650625a39fe38fd93ca2bc590"

  url "https://github.com/FantasmaGlad/playdqmj1-client/releases/download/v#{version}/playdqmj1-macos-#{arch}.dmg"
  name "PlayDQMJ1"
  desc "Client for Dragon Quest Monsters: Joker"
  homepage "https://play.dqmj1.wiki/"

  livecheck do
    skip "This tap follows the published releases by itself"
  end

  depends_on macos: :sonoma

  app "PlayDQMJ1.app"
  binary "#{appdir}/PlayDQMJ1.app/Contents/MacOS/playdqmj1"

  zap trash: "~/Library/Application Support/wiki.dqmj1.PlayDQMJ1"

  caveats <<~EOS
    PlayDQMJ1 needs macOS 14.2 or later.

    It carries no Apple signature, so macOS refuses the first launch of each version.
    To allow it, open PlayDQMJ1 once and close the message, then choose Open Anyway
    in System Settings, Privacy & Security.
  EOS
end
