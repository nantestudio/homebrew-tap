class Nst < Formula
  desc "Nante Studio CLI - unified secrets, links, ads, and app store management"
  homepage "https://github.com/nantestudio/lamancha"
  url "https://github.com/nantestudio/homebrew-tap/releases/download/nst-v5.15.0/nst-v5.15.0-macos-universal.tar.gz", using: :nounzip
  sha256 "59fb47a5dcfce8a878ae0cf4ed304dbe895f73905f6b0f12167e381eb00e94c2"
  version "5.15.0"
  license "MIT"

  def install
    system "tar", "xzf", "nst-v5.15.0-macos-universal.tar.gz"
    bin.install "nst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nst --version")
  end
end
