class Nst < Formula
  desc "Nante Studio CLI - unified secrets, links, ads, and app store management"
  homepage "https://github.com/nantestudio/lamancha"
  url "https://github.com/nantestudio/homebrew-tap/releases/download/nst-v5.27.0/nst-v5.27.0-macos-universal.tar.gz", using: :nounzip
  sha256 "f3128b2cc024d00e3dc08ec307f071b7788c52e5a4d60874c3c6f5124f3af2b6"
  version "5.27.0"
  license "MIT"

  def install
    system "tar", "xzf", "nst-v5.27.0-macos-universal.tar.gz"
    bin.install "nst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nst --version")
  end
end
