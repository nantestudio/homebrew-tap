class Nst < Formula
  desc "Nante Studio CLI - unified secrets, links, ads, and app store management"
  homepage "https://github.com/nantestudio/lamancha"
  url "https://github.com/nantestudio/homebrew-tap/releases/download/nst-v5.25.0/nst-v5.25.0-macos-universal.tar.gz", using: :nounzip
  sha256 "ffd8592da0b8e347056d7d4631e8f841ba8a85af1d25d50bfe17c80e8c2c5c67"
  version "5.25.0"
  license "MIT"

  def install
    system "tar", "xzf", "nst-v5.25.0-macos-universal.tar.gz"
    bin.install "nst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nst --version")
  end
end
