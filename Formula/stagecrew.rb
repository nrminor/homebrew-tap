class Stagecrew < Formula
  desc "Manage expiring files on shared HPC scratch storage"
  homepage "https://github.com/nrminor/stagecrew"
  version "0.4.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nrminor/stagecrew/releases/download/v0.4.3/stagecrew-aarch64-apple-darwin.tar.gz"
      sha256 "20fe06e6e68d4411130baca581a20e423cc1692d86b9d4705d2b5fa881d056b5"
    end

    on_intel do
      url "https://github.com/nrminor/stagecrew/releases/download/v0.4.3/stagecrew-x86_64-apple-darwin.tar.gz"
      sha256 "f731a4e25ae336a8027e31202f2b6ea2ddb9802782962dee76468c4534bb96c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nrminor/stagecrew/releases/download/v0.4.3/stagecrew-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7619318ec0d60fd29aaa4fa5119cce0754c5d02b330a400595e727170d91552e"
    end

    on_intel do
      url "https://github.com/nrminor/stagecrew/releases/download/v0.4.3/stagecrew-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9337b95f2cf65207590f1cea86b574c7dcb36af4ea26233dbb84e29549350d19"
    end
  end

  def install
    bin.install "stagecrew"
  end

  test do
    assert_equal "stagecrew #{version}", shell_output("#{bin}/stagecrew --version").strip
  end
end
