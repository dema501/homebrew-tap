class StrataCli < Formula
  desc "Terminal CLI for the Strata local AI inference engine"
  homepage "https://github.com/Niko1221/Strata"
  url "https://github.com/Niko1221/Strata/releases/download/v0.2.33/strata-control-0.1.83-macos-arm64.tar.gz"
  version "0.1.83"
  sha256 "9c8065fa7898e93f2c0db27705289df34389619729bc0ba71f282a8dac5b34dc"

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
