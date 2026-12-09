# Template: packaging/homebrew/render.sh fills 0.3.3 and the SHA256 placeholders.
# The tap repository holds the rendered formula; this template is the source.
class Rodelacheck < Formula
  desc "Algorithm-centric post-quantum readiness scanner for source, configuration and Git repositories"
  homepage "https://github.com/rodela-ai/rodelacheck"
  version "0.3.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.3.3/rodelacheck_0.3.3_darwin_arm64.tar.gz"
      sha256 "cffe597db28f6edadb32d636d9ae18fdb475a4dd2a139cd2599c4696118b34f6"
    else
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.3.3/rodelacheck_0.3.3_darwin_amd64.tar.gz"
      sha256 "35f616e0897f92eb1ec68028646f7cf7e8f85e25a1ab7bc4d4a16132dce611d8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.3.3/rodelacheck_0.3.3_linux_arm64.tar.gz"
      sha256 "e51b84a5bceb7bc100b35c7b09bf001598aa09e83497af1437d2eb97c75bb7de"
    else
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.3.3/rodelacheck_0.3.3_linux_amd64.tar.gz"
      sha256 "cdfb22fbeccd2f94bef9d402b453f7395d62e3f0d2489fed3d6a27620425a254"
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
