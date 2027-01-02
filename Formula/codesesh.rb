class Codesesh < Formula
  desc "Browse local AI coding sessions"
  homepage "https://codesesh.xingkaixin.me"
  version "1.6.3"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/xingkaixin/codesesh/releases/download/v1.6.3/codesesh-1.6.3-aarch64-apple-darwin.tar.gz"
    sha256 "5ea8c986794dccc2b42de82839f3d0c05d5522028c391369d31d771ae523f7d8"
  end

  on_intel do
    url "https://github.com/xingkaixin/codesesh/releases/download/v1.6.3/codesesh-1.6.3-x86_64-apple-darwin.tar.gz"
    sha256 "99ce441b835093a4e16f11051584ec0793cbd7fca68888a71c10180561eef573"
  end

  def install
    bin.install "codesesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codesesh --version")
    assert_match "Usage:", shell_output("#{bin}/codesesh --help")
  end
end
