class Codesesh < Formula
  desc "Browse local AI coding sessions"
  homepage "https://codesesh.xingkaixin.me"
  version "1.6.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/xingkaixin/codesesh/releases/download/v1.6.0/codesesh-1.6.0-aarch64-apple-darwin.tar.gz"
    sha256 "7055d2246163b4c8f7ac424d9ff128b389588d857f85643cb1f87ce755c2a0a0"
  end

  on_intel do
    url "https://github.com/xingkaixin/codesesh/releases/download/v1.6.0/codesesh-1.6.0-x86_64-apple-darwin.tar.gz"
    sha256 "937ff1a71d0210b12322360f783bf10a994b49a442b6146e313b571ec6408070"
  end

  def install
    bin.install "codesesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codesesh --version")
    assert_match "Usage:", shell_output("#{bin}/codesesh --help")
  end
end
