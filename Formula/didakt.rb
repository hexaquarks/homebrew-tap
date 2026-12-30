class Didakt < Formula
  desc "Terminal workspace for discovering, reading and organizing research papers"
  homepage "https://github.com/hexaquarks/didakt"
  version "0.5.0"
  license "MIT"

  depends_on "mupdf-tools"

  on_macos do
    on_arm do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.5.0/didakt-aarch64-apple-darwin.tar.gz"
      sha256 "639472e3cafdf0fde94b15577370a40ddaeb2b2159bd783d7be1d2764d4b9f82"
    end

    on_intel do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.5.0/didakt-x86_64-apple-darwin.tar.gz"
      sha256 "83e9bb0de0650ac9ff2471d1a6b38200f4d3e81af6557cd5039e1f99a64fa7b7"
    end
  end

  on_linux do
    depends_on "dbus"

    on_arm do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.5.0/didakt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "11e02405d39aa9a827b1f7e7889b743606ff95e3385ba35284ff255d4f717250"
    end

    on_intel do
      url "https://github.com/hexaquarks/didakt/releases/download/v0.5.0/didakt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "123cd8acca676d21d522207de392f20257a5d73704964874e3a22b8ba1b903b3"
    end
  end

  def install
    bin.install "didakt"
  end
end
