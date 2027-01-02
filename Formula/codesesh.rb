class Codesesh < Formula
  desc "Browse local AI coding sessions"
  homepage "https://codesesh.xingkaixin.me"
  version "1.6.4"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/xingkaixin/codesesh/releases/download/v1.6.4/codesesh-1.6.4-aarch64-apple-darwin.tar.gz"
    sha256 "18d605df17d80d0b008d3e3a3bb2a3d584b95ae20c365fa17a65b3d73e8c0072"
  end

  on_intel do
    url "https://github.com/xingkaixin/codesesh/releases/download/v1.6.4/codesesh-1.6.4-x86_64-apple-darwin.tar.gz"
    sha256 "a223014df9b82029f4c821647eafea25310cc8294c255f49199199552d97ab24"
  end

  def install
    bin.install "codesesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codesesh --version")
    assert_match "Usage:", shell_output("#{bin}/codesesh --help")
  end
end
