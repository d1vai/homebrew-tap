class D1v < Formula
  desc "Command-line interface for d1v.ai"
  homepage "https://www.d1v.ai"
  version "0.1.52"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.52/d1v-aarch64-apple-darwin.tar.gz"
      sha256 "6588ddfa86e96a5c1b2bc6994048a4d38494da952842b462f2cbccc92c13b632"
    else
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.52/d1v-x86_64-apple-darwin.tar.gz"
      sha256 "ff6aaae733e76608ac973c87d283bcbc25bd186ce85b9dc2bd3cc50fca64ad97"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.52/d1v-aarch64-unknown-linux-musl.tar.gz"
      sha256 "db13b29a6f153826c4f6fc0cd38b8a4d1dfe4e1a7e8d0c7a4c4ed8136a3ce896"
    else
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.52/d1v-x86_64-unknown-linux-musl.tar.gz"
      sha256 "87d8227f1984c3cc01ede14bb992c0f3c933f6eb4db48fada9b1f79b90734115"
    end
  end

  def install
    bin.install "d1v"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/d1v --version")
  end
end
