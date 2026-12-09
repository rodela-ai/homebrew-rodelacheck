# Template: packaging/homebrew/render.sh fills 0.3.0 and the SHA256 placeholders.
# The tap repository holds the rendered formula; this template is the source.
class Rodelacheck < Formula
  desc "Algorithm-centric post-quantum readiness scanner for source, configuration and Git repositories"
  homepage "https://github.com/rodela-ai/rodelacheck"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.3.0/rodelacheck_0.3.0_darwin_arm64.tar.gz"
      sha256 "9f3b5b6805c6b4f6938903407c5a91d9deb658778feb2f96b1becf91322c010b"
    else
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.3.0/rodelacheck_0.3.0_darwin_amd64.tar.gz"
      sha256 "cec618d68bdb285d8c37884b25881b99d3387ca6145b59e149dbd5428391cf3a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.3.0/rodelacheck_0.3.0_linux_arm64.tar.gz"
      sha256 "9347b2a96506b566d4daf76e018bf94d78de77f9bda809a367bc3065a0513da4"
    else
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.3.0/rodelacheck_0.3.0_linux_amd64.tar.gz"
      sha256 "973095ef295272c0ec619da989645c855651b03e9ebc5423dfad7d542a46010e"
    end
  end

  depends_on "git"

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "rodelacheck"
    doc.install "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_match "rodelacheck", shell_output("#{bin}/rodelacheck version")
  end
end
