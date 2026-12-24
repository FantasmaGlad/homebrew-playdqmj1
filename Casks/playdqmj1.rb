cask "playdqmj1" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.3"
  sha256 arm:   "da4d7c51b9a6dd1e7c3d9e90c88367fda76d49bac11b7fdb10e3cdc3c993ba07",
         intel: "02b67321bf97a0569d8ba46059d82ac425d855e57d21da0236c3db82141ec1f1"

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
