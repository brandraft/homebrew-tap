cask "ash" do
  version "0.3.0"
  sha256 "45eeaab0fcae6eddbaebc4e6cb0588e0ba0995384ea8aded7f7eef2ae044716f"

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
