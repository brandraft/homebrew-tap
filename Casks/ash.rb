cask "ash" do
  version "0.2.1"
  sha256 "793301a25587c28cbdb1d438223a1b7b97fec58d819b6461ede1516e517af48d"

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
