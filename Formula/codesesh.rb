class Codesesh < Formula
  desc "Browse local AI coding sessions"
  homepage "https://codesesh.xingkaixin.me"
  version "1.6.2"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/xingkaixin/codesesh/releases/download/v1.6.2/codesesh-1.6.2-aarch64-apple-darwin.tar.gz"
    sha256 "f34c356719d6ee70224c343c5fd2eda2d7c9f3625bbd7472d15c22e8e79cc9bd"
  end

  on_intel do
    url "https://github.com/xingkaixin/codesesh/releases/download/v1.6.2/codesesh-1.6.2-x86_64-apple-darwin.tar.gz"
    sha256 "be772a4a3fdcace35186057bf09c4a263aaa76fd77382fff3542398e268e4422"
  end

  def install
    bin.install "codesesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codesesh --version")
    assert_match "Usage:", shell_output("#{bin}/codesesh --help")
  end
end
