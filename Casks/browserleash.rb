cask "browserleash" do
  version "0.1.3"
  sha256 "47f25c39d36561be56fddcb0176d5eefd5e969d396f7e419599cd4a9f3981a75"

  url "https://github.com/taicaile/browserleash/releases/download/v#{version}/BrowserLeash-#{version}-arm64.dmg"
  name "BrowserLeash"
  desc "Permission Firewall for AI in Chrome"
  homepage "https://browserleash.taicaile.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "BrowserLeash.app"

  zap trash: [
    "~/Library/Caches/io.github.taicaile.browserleash",
    "~/Library/Preferences/io.github.taicaile.browserleash.plist",
    "~/Library/WebKit/io.github.taicaile.browserleash",
  ]
end
