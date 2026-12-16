class D1v < Formula
  desc "Command-line interface for d1v.ai"
  homepage "https://www.d1v.ai"
  version "0.1.54"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.54/d1v-aarch64-apple-darwin.tar.gz"
      sha256 "bb8f6f7c92456b919ac75fccfe176274fea690a1e584e303a1ef273898f9ac23"
    else
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.54/d1v-x86_64-apple-darwin.tar.gz"
      sha256 "7667b3d0b9d93a950f73f42e122716ec1a08fb743ecf3e6c209b3c1fcb1b5ea6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.54/d1v-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9b5bfc03a10026d427f8f7987dc4366a49546e925928b57e54f24fb153e5032e"
    else
      url "https://github.com/d1vai/d1v-cli/releases/download/v0.1.54/d1v-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a3507ed481cd995c36025edbe6559c73c00c740ddbae5cb607c5287cf2f53134"
    end
  end

  def install
    bin.install "d1v"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/d1v --version")
  end
end
