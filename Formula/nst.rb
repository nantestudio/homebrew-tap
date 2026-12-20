class Nst < Formula
  desc "Nante Studio CLI - unified secrets, links, ads, and app store management"
  homepage "https://github.com/nantestudio/lamancha"
  url "https://github.com/nantestudio/homebrew-tap/releases/download/nst-v5.27.1/nst-v5.27.1-macos-universal.tar.gz", using: :nounzip
  sha256 "a374fef93b702d9a93c81b1f13b871f8eb3a9d62f2016facf8887f4a0e136660"
  version "5.27.1"
  license "MIT"

  def install
    system "tar", "xzf", "nst-v5.27.1-macos-universal.tar.gz"
    bin.install "nst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nst --version")
  end
end
