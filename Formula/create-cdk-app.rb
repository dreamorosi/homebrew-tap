class CreateCdkApp < Formula
  desc "Create a new CDK project scaffold"
  homepage "https://github.com/dreamorosi/create-cdk-app-cli"
  version "0.7.1"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/dreamorosi/create-cdk-app-cli/releases/download/v0.7.1/create-cdk-app-aarch64-apple-darwin.tar.xz"
    sha256 "761b07439e7a9d276c18612fbfdc1aa52033d69e214469bb046877f7957c897d"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dreamorosi/create-cdk-app-cli/releases/download/v0.7.1/create-cdk-app-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f5c3d553dd594e5e0a0f36399165997cf20fcb77feb6d0dd5f8c9376c66ffdc3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dreamorosi/create-cdk-app-cli/releases/download/v0.7.1/create-cdk-app-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a9942106b56ba630c4deb3fdb642e4b17dca40bb3ecdeb55d17bdd9697bdf49f"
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
    bin.install "create-cdk-app" if OS.mac? && Hardware::CPU.arm?
    bin.install "create-cdk-app" if OS.linux? && Hardware::CPU.arm?
    bin.install "create-cdk-app" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
