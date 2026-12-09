# Template: packaging/homebrew/render.sh fills 0.3.1 and the SHA256 placeholders.
# The tap repository holds the rendered formula; this template is the source.
class Rodelacheck < Formula
  desc "Algorithm-centric post-quantum readiness scanner for source, configuration and Git repositories"
  homepage "https://github.com/rodela-ai/rodelacheck"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.3.1/rodelacheck_0.3.1_darwin_arm64.tar.gz"
      sha256 "c5b9032c0943c543d8c63cede90a1d5327d4106c0a1a6048f64afe142a03cf99"
    else
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.3.1/rodelacheck_0.3.1_darwin_amd64.tar.gz"
      sha256 "f7815e6c228ed12236194a94d005145027648e201302ee941ee79589d750e85a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.3.1/rodelacheck_0.3.1_linux_arm64.tar.gz"
      sha256 "f1c13b14047ad3d6106278efc9c947a7f653b61de1090b7ec66c7015f971cd88"
    else
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.3.1/rodelacheck_0.3.1_linux_amd64.tar.gz"
      sha256 "eaed2c99a31f8a8f520394b23f3205a1a8827ad64695e43e6248498d2f1c1993"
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
