class Litra < Formula
  desc "A small CLI for the Logitech Litra Glow"
  homepage "https://github.com/dreamorosi/litra-cli"
  version "0.1.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/dreamorosi/litra-cli/releases/download/v0.1.0/litra-aarch64-apple-darwin.tar.xz"
    sha256 "5ef480936d3c010404b352865cf44d4c49db6d2532550650cb4a5297af7bd796"
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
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
      bin.install "litra"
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
