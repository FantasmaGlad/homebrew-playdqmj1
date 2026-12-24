cask "playdqmj1" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.2"
  sha256 arm:   "28fa2c140417955d417de9b3490bbc33f2be3b573f18e45a34f34aae2448b28f",
         intel: "0bd333b73d363a78ee34dd64c25c84e17c3a861dc2aa70bb0f174ed3ab9c9841"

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
