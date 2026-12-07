cask "ash" do
  version "0.4.2"
  sha256 "8fa81fa88333e1590c585bff329db7661790edb43adf5b3f9deb285814bb57a4"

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
