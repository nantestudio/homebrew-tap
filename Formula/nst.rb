class Nst < Formula
  desc "Nante Studio CLI - unified secrets, links, ads, and app store management"
  homepage "https://github.com/nantestudio/lamancha"
  url "https://github.com/nantestudio/homebrew-tap/releases/download/nst-v5.14.1/nst-v5.14.1-macos-universal.tar.gz", using: :nounzip
  sha256 "4da576d4b0c42815c0bc6cc595b220a6face7f04b293629d7bdb2b153bb91685"
  version "5.14.1"
  license "MIT"

  def install
    system "tar", "xzf", "nst-v5.14.1-macos-universal.tar.gz"
    bin.install "nst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nst --version")
  end
end
