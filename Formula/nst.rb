class Nst < Formula
  desc "Nante Studio CLI - unified secrets, links, ads, and app store management"
  homepage "https://github.com/nantestudio/lamancha"
  url "https://github.com/nantestudio/homebrew-tap/releases/download/nst-v5.21.0/nst-v5.21.0-macos-universal.tar.gz", using: :nounzip
  sha256 "fb74b5972c8747cd5dee6d809737c7b79ce3c05a452927050d3e9a48c9310b8b"
  version "5.21.0"
  license "MIT"

  def install
    system "tar", "xzf", "nst-v5.21.0-macos-universal.tar.gz"
    bin.install "nst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nst --version")
  end
end
