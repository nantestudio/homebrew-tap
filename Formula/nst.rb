class Nst < Formula
  desc "Nante Studio CLI - unified secrets, links, ads, and app store management"
  homepage "https://github.com/nantestudio/lamancha"
  url "https://github.com/nantestudio/homebrew-tap/releases/download/nst-v5.19.0/nst-v5.19.0-macos-universal.tar.gz", using: :nounzip
  sha256 "c2ea0bf8486516c67d2ddb7883d9d590e3241320e3f1f31bbe69f47ad21067e6"
  version "5.19.0"
  license "MIT"

  def install
    system "tar", "xzf", "nst-v5.19.0-macos-universal.tar.gz"
    bin.install "nst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nst --version")
  end
end
