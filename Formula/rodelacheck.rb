# Template: packaging/homebrew/render.sh fills 0.1.0 and the SHA256 placeholders.
# The committed .rb is a 0.1.0 sample; the release workflow renders the real formula.
class Rodelacheck < Formula
  desc "Post-quantum readiness scanner for Git repositories and Linux supply chains"
  homepage "https://github.com/rodela-ai/rodelacheck"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.1.0/rodelacheck_0.1.0_darwin_arm64.tar.gz"
      sha256 "7788367d70ab3cf4feee582c29d0e33c0b70a5c95016b24cba1e356800adae72"
    else
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.1.0/rodelacheck_0.1.0_darwin_amd64.tar.gz"
      sha256 "90d7f0b0df3cccd0b2b07e6355137b6fbeeb6df643b354755988731f3991684a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.1.0/rodelacheck_0.1.0_linux_arm64.tar.gz"
      sha256 "9152e8b5e87dc886328bb5ca03b40984c09fe17938a3a349266da2ce54e77f6b"
    else
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.1.0/rodelacheck_0.1.0_linux_amd64.tar.gz"
      sha256 "14cd18e16f46d985ac770ed60c102952d2fe2af325858aab176b7a89fdac03d1"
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
