cask "playdqmj1" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.4"
  sha256 arm:   "9778d0e2f1e23e75881dbb7579629ae54b91ccbc6a44f43aadf70bcf00e90c2a",
         intel: "4d2b46a3856755f48f04adcf9acedf9ef26871705467088e9e51c66d12bda4a2"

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
