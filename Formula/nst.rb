class Nst < Formula
  desc "Nante Studio CLI - unified secrets, links, ads, and app store management"
  homepage "https://github.com/nantestudio/lamancha"
  url "https://github.com/nantestudio/homebrew-tap/releases/download/nst-v5.21.4/nst-v5.21.4-macos-universal.tar.gz", using: :nounzip
  sha256 "97441f94332dc2579ff403fc7343b4eea4e8301c2a70d996b529f1978b6f02f5"
  version "5.21.4"
  license "MIT"

  def install
    system "tar", "xzf", "nst-v5.21.4-macos-universal.tar.gz"
    bin.install "nst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nst --version")
  end
end
