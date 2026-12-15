class Didakt < Formula
  desc "Terminal workspace for reading, organizing and discussing arXiv papers"
  homepage "https://github.com/hexaquarks/didakt"
  version "0.1.0"
  license "MIT"

  depends_on "mupdf-tools"

  on_macos do
    on_arm do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.1.0/didakt-aarch64-apple-darwin.tar.gz"
      sha256 "9cd5177d5b9a089dffa11d938f5abbdf54cfe12c9e5549e3c8258c8abf23e314"
    end

    on_intel do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.1.0/didakt-x86_64-apple-darwin.tar.gz"
      sha256 "685ba8d69bdfa6e11fc6f9db85e53cc5468e6d6f7bb1eba719adf436c1f02243"
    end
  end

  on_linux do
    depends_on "dbus"

    on_arm do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.1.0/didakt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "81cc636025676195dd45e1a862df3073d56fd7e01eee3a1b2047c863f3a4b549"
    end

    on_intel do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.1.0/didakt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ebaa1be52c25bf0d93dc2e1903aa2ca7d878c3911067274ef450c4ee68ce1c63"
    end
  end

  def install
    bin.install "didakt"
  end
end
