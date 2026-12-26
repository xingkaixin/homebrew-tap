class Codesesh < Formula
  desc "Browse local AI coding sessions"
  homepage "https://codesesh.xingkaixin.me"
  version "1.6.1"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/xingkaixin/codesesh/releases/download/v1.6.1/codesesh-1.6.1-aarch64-apple-darwin.tar.gz"
    sha256 "ff812d14fe6f160950f79a361084ab62e78abc0305c171166ad6c18c39866285"
  end

  on_intel do
    url "https://github.com/xingkaixin/codesesh/releases/download/v1.6.1/codesesh-1.6.1-x86_64-apple-darwin.tar.gz"
    sha256 "a52dca5274ba8446dc4e3c720529e1443886704aebde4a73abcbe5324aa90b42"
  end

  def install
    bin.install "codesesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codesesh --version")
    assert_match "Usage:", shell_output("#{bin}/codesesh --help")
  end
end
