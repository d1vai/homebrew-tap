class D1v < Formula
  desc "Command-line interface for d1v.ai"
  homepage "https://www.d1v.ai"
  version "0.1.55"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.55/d1v-aarch64-apple-darwin.tar.gz"
      sha256 "154fc1ee4bcad8f81205ff391bd27ee0f4eab1185eba5622b37453b9d1af655c"
    else
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.55/d1v-x86_64-apple-darwin.tar.gz"
      sha256 "e85aa165e3686f2b56991b9bd913855f92215b076ed809485f422d52a5347075"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.55/d1v-aarch64-unknown-linux-musl.tar.gz"
      sha256 "71ea4aa1c7094fec3272a9532330df34c3bc4048b108856f38b37e6bf5555259"
    else
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.55/d1v-x86_64-unknown-linux-musl.tar.gz"
      sha256 "38614757c96cc1f960468e1284474b0421fec0a9de1d9f8718f57e26766bc1d9"
    end
  end

  def install
    bin.install "d1v"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/d1v --version")
  end
end
