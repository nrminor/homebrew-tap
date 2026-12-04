class Nuclease < Formula
  desc "Streaming FASTQ preprocessor"
  homepage "https://github.com/nrminor/nuclease"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nrminor/nuclease/releases/download/v0.8.0/nuclease-aarch64-apple-darwin.tar.gz"
      sha256 "943878446c0ebd96094ad36f1655b82e0ac85b13c447313a6f35850934826ade"
    end

    on_intel do
      url "https://github.com/nrminor/nuclease/releases/download/v0.8.0/nuclease-x86_64-apple-darwin.tar.gz"
      sha256 "f908094a50acabb782674856ed411befce6db8f9531579a7c59436c92e43a9fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nrminor/nuclease/releases/download/v0.8.0/nuclease-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "74c9f714d9acbc4d5e26a2c0b5ef804970f254f1c5593f5e1f9996b6a2f8ed74"
    end

    on_intel do
      url "https://github.com/nrminor/nuclease/releases/download/v0.8.0/nuclease-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ddad9d148bf231f5cfd9a65f2bee9a1936ad5762675e3435a7062ba7d0cb8696"
    end
  end

  def install
    bin.install "nuclease"
  end

  def caveats
    "The x86-64 build requires a CPU with AVX2 support." if Hardware::CPU.intel?
  end

  test do
    assert_equal "nuclease #{version}", shell_output("#{bin}/nuclease --version").strip
  end
end
