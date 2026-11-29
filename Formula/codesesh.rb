class Codesesh < Formula
  desc "Browse local AI coding sessions"
  homepage "https://codesesh.xingkaixin.me"
  version "1.5.3"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/xingkaixin/codesesh/releases/download/v1.5.3/codesesh-1.5.3-aarch64-apple-darwin.tar.gz"
    sha256 "1b58b871660f9bb1f5151d4d3d2f483e9e258bed3f507e227fe53fc7fa791c25"
  end

  on_intel do
    url "https://github.com/xingkaixin/codesesh/releases/download/v1.5.3/codesesh-1.5.3-x86_64-apple-darwin.tar.gz"
    sha256 "21edfb307bc89337bfe11c853cb0929b662477b92a1642e133d27147f4cc6d59"
  end

  def install
    bin.install "codesesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codesesh --version")
    assert_match "Usage:", shell_output("#{bin}/codesesh --help")
  end
end
