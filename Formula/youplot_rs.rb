class YouplotRs < Formula
  desc "Terminal plotting tool using Unicode characters"
  homepage "https://github.com/nrminor/youplot-rs"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nrminor/youplot-rs/releases/download/v0.1.0/uplot-aarch64-apple-darwin.tar.gz"
      sha256 "fef4af9f467facbbe1baf1c83dfbae50a15e03c7e7474761cfc8cc6fd032c687"
    else
      url "https://github.com/nrminor/youplot-rs/releases/download/v0.1.0/uplot-x86_64-apple-darwin.tar.gz"
      sha256 "44eec357e2e73cfbec07bc761792f0cca19ca8b6034364f37bf9d19abc3f8bea"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nrminor/youplot-rs/releases/download/v0.1.0/uplot-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "36c76c083fb87c180341d0acbf5e46940f3777fa7e8fbe25f198de53ddb36c7d"
    else
      url "https://github.com/nrminor/youplot-rs/releases/download/v0.1.0/uplot-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "de4a697c64cd4a25cadb35414740b8a2e2d941dd0e12f6a965d7d85061c6bc7e"
    end
  end

  head "https://github.com/nrminor/youplot-rs.git", branch: "main"

  depends_on "rust" => :build if build.head?

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args(path: "youplot-cli")
    else
      bin.install "uplot"
    end
  end

  test do
    assert_match "uplot", shell_output("#{bin}/uplot --help")
  end
end
