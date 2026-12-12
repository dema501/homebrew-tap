class StrataCli < Formula
  desc "Terminal CLI for the Strata local AI inference engine"
  homepage "https://github.com/Niko1221/Strata"
  url "https://github.com/Niko1221/Strata/releases/download/v0.2.30/strata-control-0.1.77-macos-arm64.tar.gz"
  version "0.1.77"
  sha256 "0bc5d71cad5a5a1ec324878bb16538413d9d5725e549c46a070baafdb90f7566"

  livecheck do
    url "https://github.com/Niko1221/Strata/releases/latest/download/install-manifest.txt"
    regex(/^macos-arm64\s+(\S+)/i)
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    libexec.install Dir["*"]
    chmod 0755, libexec/"bin/strata"
    bin.install_symlink libexec/"bin/strata"
  end

  def caveats
    <<~EOS
      `strata` shares model and install directories with Strata.app (~/.local/share/strata).
      Use `brew upgrade strata-cli` to upgrade the CLI rather than `strata update`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/strata --version")
  end
end
