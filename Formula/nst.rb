class Nst < Formula
  desc "Nante Studio CLI - unified secrets, links, ads, and app store management"
  homepage "https://github.com/nantestudio/lamancha"
  url "https://github.com/nantestudio/homebrew-tap/releases/download/nst-v5.20.0/nst-v5.20.0-macos-universal.tar.gz", using: :nounzip
  sha256 "0c1b4de408e35bf4ba11f72d367de21379d04363a8d1a3afcfa6fa4d51b8c497"
  version "5.20.0"
  license "MIT"

  def install
    system "tar", "xzf", "nst-v5.20.0-macos-universal.tar.gz"
    bin.install "nst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nst --version")
  end
end
