class Nvd < Formula
  desc "Metagenomic virus detection pipeline"
  homepage "https://github.com/dholab/nvd"
  url "https://github.com/dholab/nvd/archive/refs/tags/v2.5.0.tar.gz"
  sha256 "bf18357eef1c1271339d9de9d8722941ac147599e156da1a81ad345317ba7254"
  license "GPL-3.0-or-later"

  head "https://github.com/dholab/nvd.git", branch: "main"

  depends_on "pixi"

  def install
    libexec.install Dir["*"]
    cd libexec do
      system "pixi", "install", "--frozen"
    end

    (bin/"nvd").write <<~SH
      #!/bin/sh
      exec pixi run --frozen --manifest-path "#{libexec}" nvd "$@"
    SH
  end

  def caveats
    <<~EOS
      NVD2 has been installed. To complete setup, run:

        nvd setup

      This will configure database paths and container runtime settings.
      See https://github.com/dholab/nvd for reference database downloads.
    EOS
  end

  test do
    assert_match "NVD2", shell_output("#{bin}/nvd --help")
  end
end
