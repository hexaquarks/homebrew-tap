class Texo < Formula
  desc "A terminal workspace for LaTeX resumes with PDF preview and AI assistance"
  homepage "https://github.com/hexaquarks/texo"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hexaquarks/texo/releases/download/v0.5.0/texo-aarch64-apple-darwin.tar.gz"
      sha256 "4bcd1cea6322886fe23a59a6b2efb1e2b34aadac8f3b47751f99b70f4348a7cb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hexaquarks/texo/releases/download/v0.5.0/texo-x86_64-apple-darwin.tar.gz"
      sha256 "f245fcca1c2c7b6ff0c963691d0ea1d7b2e886b70e3f47bc1994b17690c03121"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hexaquarks/texo/releases/download/v0.5.0/texo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b08b9d6e82858dfe4ced7874d9ffd9201934d6d9a61deafa2cf4f31fcda30c4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hexaquarks/texo/releases/download/v0.5.0/texo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eb07ee81021f98af3734dbd64bcc28c010d50b10680456f83839a81f5f5b761d"
    end
  end
  license "MIT"
  depends_on "poppler"
  depends_on "tectonic"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "texo"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "texo"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "texo"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "texo"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
