class Nst < Formula
  desc "Nante Studio CLI - unified secrets, links, ads, and app store management"
  homepage "https://github.com/nantestudio/lamancha"
  url "https://github.com/nantestudio/homebrew-tap/releases/download/nst-v5.26.0/nst-v5.26.0-macos-universal.tar.gz", using: :nounzip
  sha256 "fa4b578b5c2043257fea7e0117b2f793665b7ba81a3571e46339c69ae26ac198"
  version "5.26.0"
  license "MIT"

  def install
    system "tar", "xzf", "nst-v5.26.0-macos-universal.tar.gz"
    bin.install "nst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nst --version")
  end
end
