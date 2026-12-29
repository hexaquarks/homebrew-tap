class Didakt < Formula
  desc "Terminal workspace for discovering, reading and organizing research papers"
  homepage "https://github.com/hexaquarks/didakt"
  version "0.4.0"
  license "MIT"

  depends_on "mupdf-tools"

  on_macos do
    on_arm do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.4.0/didakt-aarch64-apple-darwin.tar.gz"
      sha256 "bcbf8abbc3f8686324a54b22f8c8e35c24b536583be4d8c2846e4c295fc03516"
    end

    on_intel do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.4.0/didakt-x86_64-apple-darwin.tar.gz"
      sha256 "52f0511e0587b45d1f7dfeb1bdab14bfe81b2651f59fa19d374a9223efa20935"
    end
  end

  on_linux do
    depends_on "dbus"

    on_arm do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.4.0/didakt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "774d794a152bc2bb36fa8b1e0e932fed26436186cbdf98210d56ad9e30aaba5b"
    end

    on_intel do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.4.0/didakt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "88cae8cd54e2aa33240540e7e582e6593b0f562530599729fcba511178488b15"
    end
  end

  def install
    bin.install "didakt"
  end
end
