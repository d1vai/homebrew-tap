class D1v < Formula
  desc "Command-line interface for d1v.ai"
  homepage "https://www.d1v.ai"
  version "0.1.56"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.56/d1v-aarch64-apple-darwin.tar.gz"
      sha256 "f79ee820896bf9185987dd1ac706f6396c9f0ca340755f1aea291c4ad594d75c"
    else
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.56/d1v-x86_64-apple-darwin.tar.gz"
      sha256 "f290fe7117326e18fffc5a3d187493ad63203185f692291bc79196f3a79e28f9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.56/d1v-aarch64-unknown-linux-musl.tar.gz"
      sha256 "54fb3e2c77493aad36fbfacdcfd3f54acdc7b30957bae9da6092bf60b1be5efa"
    else
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.56/d1v-x86_64-unknown-linux-musl.tar.gz"
      sha256 "607ea3eddac84c616348c35530e3b2ec1a185c2007d17d7de9117f521ae964f6"
    end
  end

  def install
    bin.install "d1v"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/d1v --version")
  end
end
