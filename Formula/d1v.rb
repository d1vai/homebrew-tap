class D1v < Formula
  desc "Command-line interface for d1v.ai"
  homepage "https://www.d1v.ai"
  version "0.1.51"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.51/d1v-aarch64-apple-darwin.tar.gz"
      sha256 "be1297fc1e33b0d890676f3218a2ad4d80a88e63c9457c00792a4f937a545cce"
    else
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.51/d1v-x86_64-apple-darwin.tar.gz"
      sha256 "5ce075a0163efd50f95df473849ecf1ac707f3be273be1b54bf462575ea1d20a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.51/d1v-aarch64-unknown-linux-musl.tar.gz"
      sha256 "975dae8ea9834bc12b2e8d12189f096e08e757728f2e7df085993f67b458a005"
    else
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.51/d1v-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d0d18722b79789f6f4094322a2e08f0860db39c2ecb10b2d5657ba43ce373353"
    end
  end

  def install
    bin.install "d1v"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/d1v --version")
  end
end
