class Nst < Formula
  desc "Nante Studio CLI - unified secrets, links, ads, and app store management"
  homepage "https://github.com/nantestudio/lamancha"
  url "https://github.com/nantestudio/homebrew-tap/releases/download/nst-v6.8.0/nst-v6.8.0-macos-universal.tar.gz", using: :nounzip
  sha256 "4e2be863f958a595dc08e8465cd2e4d0ebb1329313ce6b07af3f1b682f149ee3"
  version "6.8.0"
  license "MIT"

  def install
    system "tar", "xzf", "nst-v6.8.0-macos-universal.tar.gz"
    bin.install "nst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nst --version")
  end
end
