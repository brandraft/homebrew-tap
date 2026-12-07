cask "ash" do
  version "0.4.1"
  sha256 "dff4f4fd1f78fa182d9bd5004d93f863c2af408592a5c3d8d2fcbedc07a2c106"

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
