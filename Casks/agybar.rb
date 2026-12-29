cask "agybar" do
  version "0.2.0"
  sha256 "89bb28f00f9f0ff26a5b19f525426fa56c5a1a54490078f4d76c1df361f16056"

  url "https://github.com/taicaile/agybar/releases/download/v#{version}/AgyBar_#{version}_aarch64.app.tar.gz"
  name "AgyBar"
  desc "Menu bar account switcher for Gemini CLI and Antigravity CLI/IDE"
  homepage "https://github.com/taicaile/agybar"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64

  app "AgyBar.app"

  zap trash: [
    "~/Library/Application Support/com.agybar.desktop",
    "~/Library/Caches/com.agybar.desktop",
    "~/Library/Preferences/com.agybar.desktop.plist",
    "~/Library/Saved Application State/com.agybar.desktop.savedState",
    "~/Library/WebKit/com.agybar.desktop",
  ]
end
