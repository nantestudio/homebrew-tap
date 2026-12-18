class Nst < Formula
  desc "Nante Studio CLI - unified secrets, links, ads, and app store management"
  homepage "https://github.com/nantestudio/lamancha"
  url "https://github.com/nantestudio/homebrew-tap/releases/download/nst-v5.26.1/nst-v5.26.1-macos-universal.tar.gz", using: :nounzip
  sha256 "6ec12ce6738adc9e1af2262bfc1954ec397f0a1fe11e8e60e81a81ad85dae15d"
  version "5.26.1"
  license "MIT"

  def install
    system "tar", "xzf", "nst-v5.26.1-macos-universal.tar.gz"
    bin.install "nst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nst --version")
  end
end
