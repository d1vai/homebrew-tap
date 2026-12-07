class D1v < Formula
  desc "Command-line interface for d1v.ai"
  homepage "https://www.d1v.ai"
  version "0.1.47"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.47/d1v-aarch64-apple-darwin.tar.gz"
      sha256 "3a07ce128d4959f4acb3d5e4b76cad3070f9eb5b78c9a4cb4c1aea06154a5def"
    else
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.47/d1v-x86_64-apple-darwin.tar.gz"
      sha256 "199949a23da3383a35a62ae06de443bf6fe5aa972a93fa26c29b2c4f1d376cc2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.47/d1v-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f32bc42a356a1597d5c35994e8c839c139dc8b47ecf994c57f471fe2e9ed9752"
    else
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.47/d1v-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "98b03f3f55ead8d17f61a3cf8dc6e5a1f46fadf47aab8b1e894b67c936c37758"
    end
  end

  def install
    bin.install "d1v"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/d1v --version")
  end
end
