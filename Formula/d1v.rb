class D1v < Formula
  desc "Command-line interface for d1v.ai"
  homepage "https://www.d1v.ai"
  version "0.1.53"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.53/d1v-aarch64-apple-darwin.tar.gz"
      sha256 "d902af203a1159bb77e26899fbbb2d6f0a5ca4be3c02c8ee69a0e281e96a9e66"
    else
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.53/d1v-x86_64-apple-darwin.tar.gz"
      sha256 "8f465c494ccc7905d6350af923a892d4c5dce2e5f12dc952f191153590770539"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.53/d1v-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ac1fdd10c755359cd16be7a9fee6707445201e783aaf7c17233d6ea89d452f94"
    else
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.53/d1v-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b746cc9037279c7a828fb9890e4d14969853be148f475195a1a95ecf947a21c0"
    end
  end

  def install
    bin.install "d1v"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/d1v --version")
  end
end
