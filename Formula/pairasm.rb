class Pairasm < Formula
  desc "Merge overlapping paired-end sequencing reads"
  homepage "https://github.com/nrminor/pairassembler"
  version "0.1.4"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/nrminor/pairassembler/releases/download/v0.1.4/pairasm-aarch64-apple-darwin.tar.gz"
    sha256 "0cdb50a45de53ca9e2789ef9bcb8528aa7ab90cf2f167c30d0c691db2e7a47f9"
  end

  on_linux do
    on_arm do
      url "https://github.com/nrminor/pairassembler/releases/download/v0.1.4/pairasm-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aa08a386ddd8a241f731a92c92f154f7ccaf65bb6a116567e4747c4b2689b56a"
    end

    on_intel do
      url "https://github.com/nrminor/pairassembler/releases/download/v0.1.4/pairasm-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b0b629a3564f7d404b672cd6d32f45e8a9be22b8ef3e97e709872c55c67eebf"
    end
  end

  def install
    bin.install "pairasm"
  end

  test do
    assert_equal "pairasm #{version}", shell_output("#{bin}/pairasm --version").strip
  end
end
