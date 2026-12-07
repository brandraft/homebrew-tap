cask "ash" do
  version "0.5.0"
  sha256 "d8e595b9ee995b1321affb4dc16c3a2c808bc194b28542cf1026046fd3312f3e"

  url "https://github.com/brandraft/ash/releases/download/v#{version}/Ash.dmg"
  name "Ash"
  desc "Native launcher for macOS"
  homepage "https://github.com/brandraft/ash"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Ash.app"

  uninstall quit: "dev.brandraft.ash"

  zap trash: [
    "~/Library/Application Support/Ash",
    "~/Library/Caches/Ash",
    "~/Library/Preferences/dev.brandraft.ash.plist",
  ]
end
