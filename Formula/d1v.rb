class D1v < Formula
  desc "Command-line interface for d1v.ai"
  homepage "https://www.d1v.ai"
  version "0.1.50"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.50/d1v-aarch64-apple-darwin.tar.gz"
      sha256 "f4982a1fbfcb6c59cdd33455f2a9fb3747f6bf811a4cb499351134a9279e3cd9"
    else
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.50/d1v-x86_64-apple-darwin.tar.gz"
      sha256 "a1ecb90cde35386aa4a386bef3a019aa0e46bd1918ad4f5b4171c5491bd0f6bd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.50/d1v-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d60cd555d7cfa76f19921b8a53d1ef8ff01386848e9b6dbe6d408ab4b987e80"
    else
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.50/d1v-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2591180a341e3630e114cf9e57e262cb739480721cacaf9fe8e40f913b7832d2"
    end
  end

  def install
    bin.install "d1v"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/d1v --version")
  end
end
