class Refman < Formula
  desc "Manage reference datasets for bioinformatics projects"
  homepage "https://github.com/nrminor/refman"
  version "1.3.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nrminor/refman/releases/download/refman-1.3.5/refman--aarch64-apple-darwin.tar.gz"
      sha256 "130c3a0a98fe03fbe825a8994262c4e8ffef18b229eb49cb652cf1fe1f7b532f"
    end

    on_intel do
      url "https://github.com/nrminor/refman/releases/download/refman-1.3.5/refman--x86_64-apple-darwin.tar.gz"
      sha256 "111f51efbcc9ffc1f30282ae7ff8d0ea691da8b08f44ef66d9b96ec5aeac5527"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nrminor/refman/releases/download/refman-1.3.5/refman--aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6a14e67fc71674455cfa3741a4fe1180e519f628647f7310700b39de33810b38"
    end

    on_intel do
      url "https://github.com/nrminor/refman/releases/download/refman-1.3.5/refman--x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1befac289d7fbccab98586918743dc408472322d0d32735a0add7b07cc4f73a2"
    end
  end

  def install
    bin.install "refman"
  end

  test do
    # The 1.3.5 release archives still report the previous CLI version.
    assert_match "Usage: refman", shell_output("#{bin}/refman --help")
  end
end
