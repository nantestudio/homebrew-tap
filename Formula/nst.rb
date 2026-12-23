class Nst < Formula
  desc "Nante Studio CLI - unified secrets, links, ads, and app store management"
  homepage "https://github.com/nantestudio/lamancha"
  url "https://github.com/nantestudio/homebrew-tap/releases/download/nst-v6.0.0/nst-v6.0.0-macos-universal.tar.gz", using: :nounzip
  sha256 "6b7525d4a8eb84c7f3947758d495085772816695adad8cc037efa036b6ba0dde"
  version "6.0.0"
  license "MIT"

  def install
    system "tar", "xzf", "nst-v6.0.0-macos-universal.tar.gz"
    bin.install "nst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nst --version")
  end
end
