class Nst < Formula
  desc "Nante Studio CLI - unified secrets, links, ads, and app store management"
  homepage "https://github.com/nantestudio/lamancha"
  url "https://github.com/nantestudio/homebrew-tap/releases/download/nst-v6.9.0/nst-v6.9.0-macos-universal.tar.gz", using: :nounzip
  sha256 "e0c6f5bf14f87a2bf556af33d7fb55c4f6ceacf5f8fefb71ab62e25de934f93e"
  version "6.9.0"
  license "MIT"

  def install
    system "tar", "xzf", "nst-v6.9.0-macos-universal.tar.gz"
    bin.install "nst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nst --version")
  end
end
