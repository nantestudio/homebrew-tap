class Nst < Formula
  desc "Nante Studio CLI - unified secrets, links, ads, and app store management"
  homepage "https://github.com/nantestudio/lamancha"
  url "https://github.com/nantestudio/homebrew-tap/releases/download/nst-v5.16.0/nst-v5.16.0-macos-universal.tar.gz", using: :nounzip
  sha256 "b7bd0dd509fbeb34c834f1f3ecdfa765d86f457a0bd03ddea0c641d0b1991134"
  version "5.16.0"
  license "MIT"

  def install
    system "tar", "xzf", "nst-v5.16.0-macos-universal.tar.gz"
    bin.install "nst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nst --version")
  end
end
