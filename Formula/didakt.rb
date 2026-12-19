class Didakt < Formula
  desc "Terminal workspace for discovering, reading and organizing research papers"
  homepage "https://github.com/hexaquarks/didakt"
  version "0.2.0"
  license "MIT"

  depends_on "mupdf-tools"

  on_macos do
    on_arm do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.2.0/didakt-aarch64-apple-darwin.tar.gz"
      sha256 "71700158143b47fa1643a1bdb3da3039efbc3e64eabb9b27f39ab6b28647d8eb"
    end

    on_intel do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.2.0/didakt-x86_64-apple-darwin.tar.gz"
      sha256 "f689ec541ca16278fce048884662e3d19612212bcb402cb3ab372fe5d31a9a89"
    end
  end

  on_linux do
    depends_on "dbus"

    on_arm do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.2.0/didakt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e13fe794995032b766c744b55839649a5934de46930d25da5016c9425f98999a"
    end

    on_intel do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.2.0/didakt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "33ad7019e057f5817d7ad15cc974ad2f38281fea9a48e4d04b727db34ac4cd75"
    end
  end

  def install
    bin.install "didakt"
  end
end
