class Codesesh < Formula
  desc "Browse local AI coding sessions"
  homepage "https://codesesh.xingkaixin.me"
  version "1.5.5"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/xingkaixin/codesesh/releases/download/v1.5.5/codesesh-1.5.5-aarch64-apple-darwin.tar.gz"
    sha256 "7a29fd247cb69d7b95b024a507b2f493a2b445c108a77839d98e445add0c6234"
  end

  on_intel do
    url "https://github.com/xingkaixin/codesesh/releases/download/v1.5.5/codesesh-1.5.5-x86_64-apple-darwin.tar.gz"
    sha256 "66547a76588ba0c1ecd731f42fecd07e26937a651dbda712400fe71f19618b37"
  end

  def install
    bin.install "codesesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codesesh --version")
    assert_match "Usage:", shell_output("#{bin}/codesesh --help")
  end
end
