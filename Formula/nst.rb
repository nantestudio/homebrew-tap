class Nst < Formula
  desc "Nante Studio CLI - unified secrets, links, ads, and app store management"
  homepage "https://github.com/nantestudio/lamancha"
  url "https://github.com/nantestudio/homebrew-tap/releases/download/nst-v5.28.0/nst-v5.28.0-macos-universal.tar.gz", using: :nounzip
  sha256 "537acb01b7b8e214025cd2bceffcb41e0a0b608667429ccb976656f58a254f82"
  version "5.28.0"
  license "MIT"

  def install
    system "tar", "xzf", "nst-v5.28.0-macos-universal.tar.gz"
    bin.install "nst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nst --version")
  end
end
