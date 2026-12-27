class Didakt < Formula
  desc "Terminal workspace for discovering, reading and organizing research papers"
  homepage "https://github.com/hexaquarks/didakt"
  version "0.3.0"
  license "MIT"

  depends_on "mupdf-tools"

  on_macos do
    on_arm do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.3.0/didakt-aarch64-apple-darwin.tar.gz"
      sha256 "d6dd825184aaa74963a0f2797971563648215f9569a39e11e65478d06b9b8f43"
    end

    on_intel do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.3.0/didakt-x86_64-apple-darwin.tar.gz"
      sha256 "5fd45d326ee12bbd4eb9b802cb6af7c43f9119402a22108fae730435fe35e7c4"
    end
  end

  on_linux do
    depends_on "dbus"

    on_arm do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.3.0/didakt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eb588fd529a868da3e9ceaf7642013cad83b68031bc363c2245074e42cf8eff1"
    end

    on_intel do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.3.0/didakt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "27b58cfed5c02a09edb906dff7642d57f2d17f2ca15262e055c89cbb0aa1b301"
    end
  end

  def install
    bin.install "didakt"
  end
end
