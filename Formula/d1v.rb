class D1v < Formula
  desc "Command-line interface for d1v.ai"
  homepage "https://www.d1v.ai"
  version "0.1.48"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.48/d1v-aarch64-apple-darwin.tar.gz"
      sha256 "f56d4cea9f772e7b9c05d3d28c0726e7ffdabe0f0c466edd1b4e295687c5f22f"
    else
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.48/d1v-x86_64-apple-darwin.tar.gz"
      sha256 "0be585431fc644f19470cebcc47a13a543e2db910b3054c70a3fc2e6809e45f4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.48/d1v-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "48415ad6c6263b37aac67886e0d6bd543ed5af44ef04cb6fadb53467e866732e"
    else
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.48/d1v-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ee6e2d6cda5215bec1f12477da2683ad24e55280ac12aa8157f81bfbce0ce693"
    end
  end

  def install
    bin.install "d1v"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/d1v --version")
  end
end
