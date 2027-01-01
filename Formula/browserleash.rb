class Browserleash < Formula
  desc "Permission Firewall for AI in Chrome"
  homepage "https://browserleash.taicaile.com"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/taicaile/browserleash/releases/download/v#{version}/browserleash_#{version}_darwin_arm64.tar.gz"
      sha256 "976b69c395c9ba6fbb186b396d01fed0f465a7d72edf3f8e35e770d6ee8dd3c0"
    end

    on_intel do
      url "https://github.com/taicaile/browserleash/releases/download/v#{version}/browserleash_#{version}_darwin_amd64.tar.gz"
      sha256 "dea846ecbecc092d9654d19ce603fafa1423df1bf8e0d6fc903891876f26a820"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/taicaile/browserleash/releases/download/v#{version}/browserleash_#{version}_linux_arm64.tar.gz"
      sha256 "f5117a8f0013876482fa605933906732f49472863f09cf801a3c9a79ed1d0fd3"
    end

    on_intel do
      url "https://github.com/taicaile/browserleash/releases/download/v#{version}/browserleash_#{version}_linux_amd64.tar.gz"
      sha256 "097c409b3fc83d136bd891a721114b16ba9f0faab9a75e39d7d74926cdd42999"
    end
  end

  def install
    bin.install "browserleash"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/browserleash version")
  end
end
