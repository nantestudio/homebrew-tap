class Nst < Formula
  desc "Nante Studio CLI - unified secrets, links, ads, and app store management"
  homepage "https://github.com/nantestudio/lamancha"
  url "https://github.com/nantestudio/homebrew-tap/releases/download/nst-v5.22.0/nst-v5.22.0-macos-universal.tar.gz", using: :nounzip
  sha256 "ae0489bb85f4fb5b17639f6f7a16886d882069649cd7548dbc2eb04b026e62e8"
  version "5.22.0"
  license "MIT"

  def install
    system "tar", "xzf", "nst-v5.22.0-macos-universal.tar.gz"
    bin.install "nst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nst --version")
  end
end
