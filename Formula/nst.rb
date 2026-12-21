class Nst < Formula
  desc "Nante Studio CLI - unified secrets, links, ads, and app store management"
  homepage "https://github.com/nantestudio/lamancha"
  url "https://github.com/nantestudio/homebrew-tap/releases/download/nst-v5.29.0/nst-v5.29.0-macos-universal.tar.gz", using: :nounzip
  sha256 "1dbcc37c87e75a2840a905ac7b848f1b1ccd22b5df8c48a7436ead8bd8f174d2"
  version "5.29.0"
  license "MIT"

  def install
    system "tar", "xzf", "nst-v5.29.0-macos-universal.tar.gz"
    bin.install "nst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nst --version")
  end
end
