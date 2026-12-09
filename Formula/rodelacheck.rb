# Template: packaging/homebrew/render.sh fills 0.1.1 and the SHA256 placeholders.
# The committed .rb is a 0.1.0 sample; the release workflow renders the real formula.
class Rodelacheck < Formula
  desc "Post-quantum readiness scanner for Git repositories and Linux supply chains"
  homepage "https://github.com/rodela-ai/rodelacheck"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.1.1/rodelacheck_0.1.1_darwin_arm64.tar.gz"
      sha256 "e2764465540c5b4f8e8a8932338350b7564a49f49e6dbdc5770e28a7913b903d"
    else
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.1.1/rodelacheck_0.1.1_darwin_amd64.tar.gz"
      sha256 "64cf78ad9368b18052e4d9f22f361529aed3d18c3532306b4a6c4cbafc7a9c23"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.1.1/rodelacheck_0.1.1_linux_arm64.tar.gz"
      sha256 "1442df1d2b8e535f145ceaee7cd50255ffaae7d5383f3e0fc18ebb3be28b3e62"
    else
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.1.1/rodelacheck_0.1.1_linux_amd64.tar.gz"
      sha256 "c7043977d172457d24363646d15b3085789042145d240c86fc24e37c97c8f4e3"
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
