class Nst < Formula
  desc "Nante Studio CLI - unified secrets, links, ads, and app store management"
  homepage "https://github.com/nantestudio/lamancha"
  url "https://github.com/nantestudio/homebrew-tap/releases/download/nst-v6.0.1/nst-v6.0.1-macos-universal.tar.gz", using: :nounzip
  sha256 "947088014d7a848e949ac1298c4f7010ea2e00df1865635a0a40e3a2caea5fd3"
  version "6.0.1"
  license "MIT"

  def install
    system "tar", "xzf", "nst-v6.0.1-macos-universal.tar.gz"
    bin.install "nst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nst --version")
  end
end
