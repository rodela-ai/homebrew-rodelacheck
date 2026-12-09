# Template: packaging/homebrew/render.sh fills 0.2.0 and the SHA256 placeholders.
# The tap repository holds the rendered formula; this template is the source.
class Rodelacheck < Formula
  desc "Algorithm-centric post-quantum readiness scanner for source, configuration and Git repositories"
  homepage "https://github.com/rodela-ai/rodelacheck"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.2.0/rodelacheck_0.2.0_darwin_arm64.tar.gz"
      sha256 "7c7b3e133235cadd035f5548af95ea71154bd248cfbc21edaf83bc2d1f256a8a"
    else
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.2.0/rodelacheck_0.2.0_darwin_amd64.tar.gz"
      sha256 "f8906b682359ceae668ecaf72987886352a47d98986e322488664556f03f1621"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.2.0/rodelacheck_0.2.0_linux_arm64.tar.gz"
      sha256 "9d941a26828310a75c50929c8b6994c0c9106b772331f78e9178e40e8e27b9b9"
    else
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.2.0/rodelacheck_0.2.0_linux_amd64.tar.gz"
      sha256 "577d2b2e9e2cb3530f25e8b295e450f9b57097832fdae049ddc1ef462cf57380"
    end
  end

  depends_on "git"

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "rodelacheck"
  end

  test do
    assert_match "rodelacheck", shell_output("#{bin}/rodelacheck version")
  end
end
