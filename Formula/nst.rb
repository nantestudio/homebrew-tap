class Nst < Formula
  desc "Nante Studio CLI - unified secrets, links, ads, and app store management"
  homepage "https://github.com/nantestudio/lamancha"
  url "https://github.com/nantestudio/homebrew-tap/releases/download/nst-v5.21.3/nst-v5.21.3-macos-universal.tar.gz", using: :nounzip
  sha256 "827a84ecd30983a7bcf6c2ec9f25437243a806f84e922d43cf69019dd669102b"
  version "5.21.3"
  license "MIT"

  def install
    system "tar", "xzf", "nst-v5.21.3-macos-universal.tar.gz"
    bin.install "nst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nst --version")
  end
end
