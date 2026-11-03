class CreateCdkApp < Formula
  desc "Create a new CDK project scaffold"
  homepage "https://github.com/dreamorosi/create-cdk-app-cli"
  version "0.7.2"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/dreamorosi/create-cdk-app-cli/releases/download/v0.7.2/create-cdk-app-aarch64-apple-darwin.tar.xz"
    sha256 "87f738395af00b94a61faf979d7627fac2646d0cec6f1023ab86e9376a4c2c52"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dreamorosi/create-cdk-app-cli/releases/download/v0.7.2/create-cdk-app-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d5daa08ecc95d6b509f1d695782521c99d2a199e1d94344d47ef42290d26065b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dreamorosi/create-cdk-app-cli/releases/download/v0.7.2/create-cdk-app-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "559b5e11a77266d4f5f799adcec8ce722a741427db8a5f44c96eb3d586fb6bef"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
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
      bin.install "create-cdk-app"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "create-cdk-app"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "create-cdk-app"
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
