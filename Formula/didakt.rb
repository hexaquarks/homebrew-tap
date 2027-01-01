class Didakt < Formula
  desc "Terminal workspace for discovering, reading and organizing research papers"
  homepage "https://github.com/hexaquarks/didakt"
  version "0.5.1"
  license "MIT"

  depends_on "mupdf-tools"

  on_macos do
    on_arm do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.5.1/didakt-aarch64-apple-darwin.tar.gz"
      sha256 "20160c41200e1dedd2da2b46d97ee8c3e1098efe871597da08772111de772622"
    end

    on_intel do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.5.1/didakt-x86_64-apple-darwin.tar.gz"
      sha256 "b340738606015dc4dd3e296a8041eb4821e67d01ed9258bebc7439db8f51db54"
    end
  end

  on_linux do
    depends_on "dbus"

    on_arm do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.5.1/didakt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d95c9f03d4f593c0d29ee0032a3796c7547fec8031db86f7680064b9b3fd73b"
    end

    on_intel do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.5.1/didakt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cc5c98da9841109e13ad210c5495777948c0a02d033022a2c677cac78d149d05"
    end
  end

  def install
    bin.install "didakt"
  end
end
