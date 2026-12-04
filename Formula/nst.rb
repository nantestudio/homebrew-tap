class Nst < Formula
  desc "Nante Studio CLI - unified secrets, links, ads, and app store management"
  homepage "https://github.com/nantestudio/lamancha"
  url "https://github.com/nantestudio/homebrew-tap/releases/download/nst-v5.14.2/nst-v5.14.2-macos-universal.tar.gz", using: :nounzip
  sha256 "447a4e2e7550695d3e8273f08356b2ded4ec288cd15eacc7eeeda04946f52d19"
  version "5.14.2"
  license "MIT"

  def install
    system "tar", "xzf", "nst-v5.14.2-macos-universal.tar.gz"
    bin.install "nst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nst --version")
  end
end
