# Template: packaging/homebrew/render.sh fills 0.3.2 and the SHA256 placeholders.
# The tap repository holds the rendered formula; this template is the source.
class Rodelacheck < Formula
  desc "Algorithm-centric post-quantum readiness scanner for source, configuration and Git repositories"
  homepage "https://github.com/rodela-ai/rodelacheck"
  version "0.3.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.3.2/rodelacheck_0.3.2_darwin_arm64.tar.gz"
      sha256 "d914edf7e316def42fa47184024ea3c88074c6f37dd93f93b49820040118e38c"
    else
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.3.2/rodelacheck_0.3.2_darwin_amd64.tar.gz"
      sha256 "a59610d4b6cef4afea34704589c030f0e3c399d3fee4f716426b8d5085717d54"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.3.2/rodelacheck_0.3.2_linux_arm64.tar.gz"
      sha256 "fd2ad69817e4cb5d3355140c5be280911895d8ad6ce58ce852bc064271ea41ca"
    else
      url "https://github.com/rodela-ai/rodelacheck/releases/download/v0.3.2/rodelacheck_0.3.2_linux_amd64.tar.gz"
      sha256 "adbed2322266e903ceb73c8593982275a46dd022daa6e6429525230849aec493"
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
